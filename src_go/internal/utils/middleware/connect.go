package middleware

import (
	"context"
	"log/slog"
	"runtime/debug"

	"connectrpc.com/connect/v2"
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	"gitee.com/cruvie/kk_kit/go/multi_lang/kk_id"
	kk_protobuf "github.com/cruvie/kk_etcd/src_go/gen/extensions"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/user/util_user"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/grpcctx"
	"google.golang.org/grpc/metadata"
)

// ConnectStage creates a Stage for each Connect request.
func ConnectStage() connect.ServerInterceptor {
	return func(next connect.ServerFunc) connect.ServerFunc {
		return func(ctx context.Context, spec connect.Spec, stream connect.ServerStream) error {
			traceID := kk_id.GenUUID7()
			if callInfo, ok := connect.CallInfoForServerContext(ctx); ok {
				if headerTraceID := callInfo.RequestHeader().Get("TraceId"); headerTraceID != "" {
					traceID = headerTraceID
				}
			}
			// Keep compatibility with Stage implementations that read TraceId from incoming gRPC metadata.
			ctx = metadata.NewIncomingContext(ctx, metadata.Pairs(kk_stage.TraceIdKey, traceID))
			newCtx, err := grpcctx.WithStage(ctx, spec.Procedure)
			if err != nil {
				return connect.NewError(connect.CodeUnavailable, err.Error())
			}
			return next(newCtx, spec, stream)
		}
	}
}

// ConnectEtcdClient creates the etcd client for the current request based on the method auth marker.
func ConnectEtcdClient() connect.ServerInterceptor {
	return func(next connect.ServerFunc) connect.ServerFunc {
		return func(ctx context.Context, spec connect.Spec, stream connect.ServerStream) error {
			stage := grpcctx.GetStage(ctx)
			interceptorTypes, err := grpcctx.GetInterceptorTypeListFromStage(stage)
			if err != nil {
				return connect.NewError(connect.CodeInternal, err.Error())
			}
			if !kk_protobuf.InterceptorType_INTERCEPTOR_TYPE_AUTH.IsIn(interceptorTypes...) {
				return next(ctx, spec, stream)
			}

			callInfo, ok := connect.CallInfoForServerContext(ctx)
			if !ok {
				return connect.NewError(connect.CodeUnauthenticated, "missing request metadata")
			}
			userName := callInfo.RequestHeader().Get("UserName")
			password := callInfo.RequestHeader().Get("Password")
			if userName == "" || password == "" {
				return connect.NewError(connect.CodeUnauthenticated, "missing user name or password")
			}

			client, err := etcdClient(userName, password)
			if err != nil {
				return connect.NewError(connect.CodeUnauthenticated, err.Error())
			}
			global_model.SetClient(stage, client)
			defer global_model.CloseClient(stage)

			user, err := util_user.GetUser(stage, userName)
			if err != nil {
				return connect.NewError(connect.CodeUnauthenticated, err.Error())
			}
			global_model.SetLoginUser(stage, user)
			return next(ctx, spec, stream)
		}
	}
}

// ConnectRecovery converts panics into Connect internal errors.
func ConnectRecovery() connect.ServerInterceptor {
	return func(next connect.ServerFunc) connect.ServerFunc {
		return func(ctx context.Context, spec connect.Spec, stream connect.ServerStream) (err error) {
			defer func() {
				if recovered := recover(); recovered != nil {
					slog.Error("connect panic", "panic", recovered, "stack", string(debug.Stack()))
					err = connect.NewError(connect.CodeInternal, "internal server error")
				}
			}()
			return next(ctx, spec, stream)
		}
	}
}

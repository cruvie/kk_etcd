package grpcctx

import (
	"context"
	"strings"

	"gitee.com/cruvie/kk_kit/go/kk_grpc"
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	kk_protobuf "github.com/cruvie/kk_etcd/src_go/gen/extensions"
	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
	"google.golang.org/protobuf/reflect/protoreflect"
	"google.golang.org/protobuf/reflect/protoregistry"
)

type stageContextKey struct{}

const interceptorTypeKey = "interceptorTypeKey"

// SetStage stores the Stage for the current request in the context.
func SetStage(ctx context.Context, stage *kk_stage.Stage) context.Context {
	return context.WithValue(ctx, stageContextKey{}, stage)
}

// GetStage returns the Stage for the current request from the context.
func GetStage(ctx context.Context) *kk_stage.Stage {
	stage, _ := ctx.Value(stageContextKey{}).(*kk_stage.Stage)
	return stage
}

// UnaryStage creates the request Stage and records the interceptor types declared on the RPC method.
func UnaryStage() grpc.UnaryServerInterceptor {
	return func(ctx context.Context, req any, info *grpc.UnaryServerInfo, handler grpc.UnaryHandler) (any, error) {
		ctx, err := WithStage(ctx, info.FullMethod)
		if err != nil {
			return nil, err
		}
		return handler(ctx, req)
	}
}

// WithStage creates a request Stage from the RPC method descriptor.
func WithStage(ctx context.Context, procedure string) (context.Context, error) {
	methodDesc := findMethodDescriptor(procedure)
	if methodDesc == nil {
		return nil, status.Error(codes.Unavailable, "kk_grpc method not found")
	}

	ctx = context.WithValue(ctx, kk_grpc.FullMethodKey, procedure)
	stage := kk_grpc.NewGrpcStage(ctx)
	interceptorTypes := kk_protobuf.MethodDescGetInterceptorTypeList(methodDesc)
	stage.Set(interceptorTypeKey, interceptorTypes)
	return SetStage(ctx, stage), nil
}

func findMethodDescriptor(fullMethod string) protoreflect.MethodDescriptor {
	name := strings.TrimPrefix(fullMethod, "/")
	name = strings.ReplaceAll(name, "/", ".")
	desc, err := protoregistry.GlobalFiles.FindDescriptorByName(protoreflect.FullName(name))
	if err != nil {
		return nil
	}
	methodDesc, _ := desc.(protoreflect.MethodDescriptor)
	return methodDesc
}

// GetInterceptorTypeListFromStage returns the interceptor type list stored in the request Stage.
func GetInterceptorTypeListFromStage(stage *kk_stage.Stage) ([]kk_protobuf.InterceptorType, error) {
	if stage == nil {
		return nil, status.Error(codes.NotFound, "kk_grpc stage not found")
	}
	value, exists := stage.Get(interceptorTypeKey)
	if !exists {
		return nil, status.Error(codes.NotFound, "kk_grpc interceptor type not found")
	}
	interceptorTypeList, ok := value.([]kk_protobuf.InterceptorType)
	if !ok {
		return nil, status.Error(codes.NotFound, "kk_grpc interceptor type invalid")
	}
	return interceptorTypeList, nil
}

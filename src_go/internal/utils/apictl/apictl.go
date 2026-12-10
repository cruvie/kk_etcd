package apictl

import (
	"context"
	"errors"
	"fmt"

	"connectrpc.com/connect/v2"
	"gitee.com/cruvie/kk_kit/go/kk_err"
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/grpcctx"
)

// Controller is the business handler interface shared by Connect and the SDK.
type Controller[inT, outT any] interface {
	SetInput(*inT)
	CheckPermission(*kk_stage.Stage) error
	CheckInput(*kk_stage.Stage) error
	Handler(*kk_stage.Stage) (outT, error)
}

// DefaultApi provides default permission and parameter checks for business handlers.
type DefaultApi[inT any] struct {
	In *inT
}

func NewDefaultApi[inT any]() *DefaultApi[inT] {
	return &DefaultApi[inT]{}
}

func (x *DefaultApi[inT]) SetInput(in *inT) {
	x.In = in
}

func (x *DefaultApi[inT]) CheckPermission(_ *kk_stage.Stage) error {
	return nil
}

func (x *DefaultApi[inT]) CheckInput(_ *kk_stage.Stage) error {
	return nil
}

// Handler executes the business processing chain for a Connect request.
func Handler[inT, outT any, ctlT Controller[inT, outT]](
	ctx context.Context,
	input *inT,
	newApiFunc func() ctlT,
) (outT, error) {
	stage := grpcctx.GetStage(ctx)
	if stage == nil {
		var zero outT
		return zero, connect.NewError(connect.CodeInternal, "request stage not found")
	}

	span := stage.StartTrace("Handler")
	defer span.End()

	ctl := newApiFunc()
	ctl.SetInput(input)

	if err := ctl.CheckPermission(stage); err != nil {
		var zero outT
		return zero, connectError(stage, connect.CodePermissionDenied, err)
	}
	if err := ctl.CheckInput(stage); err != nil {
		var zero outT
		return zero, connectError(stage, connect.CodeInvalidArgument, err)
	}

	output, err := ctl.Handler(stage)
	if err != nil {
		var zero outT
		return zero, connectError(stage, connect.CodeInternal, err)
	}
	return output, nil
}

func connectError(stage *kk_stage.Stage, code connect.Code, err error) error {
	stage.Log().Err(err).Error("API")

	message := "Internal Server Error"
	if bizErr, ok := errors.AsType[kk_err.IError](err); ok && bizErr.Code() == kk_err.BizErrCode {
		message = err.Error()
	}
	message = fmt.Sprintf("[%s] %s", stage.TraceId, message)
	return connect.NewError(code, message)
}

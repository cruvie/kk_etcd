package grpcctx_test

import (
	"testing"

	kk_protobuf "github.com/cruvie/kk_etcd/src_go/gen/extensions"
	"github.com/cruvie/kk_etcd/src_go/gen/services/kv"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/grpcctx"
)

func TestInterceptorTypesFromGeneratedDescriptor(t *testing.T) {
	service := kv.File_services_kv_service_proto.Services().Get(0)
	method := service.Methods().ByName("KVDel")
	if method == nil {
		t.Fatal("KVDel method not found")
	}

	interceptorTypes := kk_protobuf.MethodDescGetInterceptorTypeList(method)
	if !kk_protobuf.InterceptorType_INTERCEPTOR_TYPE_AUTH.IsIn(interceptorTypes...) {
		t.Fatalf("expected AUTH interceptor, got %v", interceptorTypes)
	}
}

func TestStageContextRoundTrip(t *testing.T) {
	ctx := grpcctx.SetStage(t.Context(), nil)
	if grpcctx.GetStage(ctx) != nil {
		t.Fatal("expected nil stage")
	}
}

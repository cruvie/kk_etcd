package extensions

import (
	"slices"

	"google.golang.org/protobuf/proto"
	"google.golang.org/protobuf/reflect/protoreflect"
)

// MethodDescGetInterceptorTypeList returns the interceptor list declared on a gRPC method.
func MethodDescGetInterceptorTypeList(method protoreflect.MethodDescriptor) []InterceptorType {
	options := method.Options()
	if options == nil {
		return nil
	}

	interceptorList := proto.GetExtension(options, E_InterceptorList)
	if interceptorList == nil {
		return nil
	}
	if list, ok := interceptorList.([]InterceptorType); ok {
		return list
	}
	return nil
}

func (x InterceptorType) IsIn(interceptorTypes ...InterceptorType) bool {
	return slices.Contains(interceptorTypes, x)
}

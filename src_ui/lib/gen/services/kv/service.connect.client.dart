//
//  Generated code. Do not modify.
//  source: services/kv/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "KVDel.pb.dart" as serviceskvKVDel;
import "service.connect.spec.dart" as specs;
import "KVGet.pb.dart" as serviceskvKVGet;
import "KVList.pb.dart" as serviceskvKVList;
import "KVPut.pb.dart" as serviceskvKVPut;

extension type KVClient (connect.Transport _transport) {
  Future<serviceskvKVDel.KVDel_Output> kVDel(
    serviceskvKVDel.KVDel_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.KV.kVDel,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<serviceskvKVGet.KVGet_Output> kVGet(
    serviceskvKVGet.KVGet_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.KV.kVGet,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<serviceskvKVList.KVList_Output> kVList(
    serviceskvKVList.KVList_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.KV.kVList,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<serviceskvKVPut.KVPut_Output> kVPut(
    serviceskvKVPut.KVPut_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.KV.kVPut,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}

//
//  Generated code. Do not modify.
//  source: services/kv/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "KVDel.pb.dart" as serviceskvKVDel;
import "KVGet.pb.dart" as serviceskvKVGet;
import "KVList.pb.dart" as serviceskvKVList;
import "KVPut.pb.dart" as serviceskvKVPut;

abstract final class KV {
  /// Fully-qualified name of the KV service.
  static const name = 'kk_etcd.KV';

  static const kVDel = connect.Spec(
    '/$name/KVDel',
    connect.StreamType.unary,
    serviceskvKVDel.KVDel_Input.new,
    serviceskvKVDel.KVDel_Output.new,
  );

  static const kVGet = connect.Spec(
    '/$name/KVGet',
    connect.StreamType.unary,
    serviceskvKVGet.KVGet_Input.new,
    serviceskvKVGet.KVGet_Output.new,
  );

  static const kVList = connect.Spec(
    '/$name/KVList',
    connect.StreamType.unary,
    serviceskvKVList.KVList_Input.new,
    serviceskvKVList.KVList_Output.new,
  );

  static const kVPut = connect.Spec(
    '/$name/KVPut',
    connect.StreamType.unary,
    serviceskvKVPut.KVPut_Input.new,
    serviceskvKVPut.KVPut_Output.new,
  );
}

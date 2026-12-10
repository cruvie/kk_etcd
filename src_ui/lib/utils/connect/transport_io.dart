import 'dart:io';

import 'package:connectrpc/connect.dart' as connect;
import 'package:connectrpc/io.dart';
import 'package:connectrpc/protocol/connect.dart' as protocol;
import 'package:connectrpc/protobuf.dart';

connect.Transport createConnectTransport(
  Uri uri,
  List<connect.Interceptor> interceptors,
) {
  return protocol.Transport(
    baseUrl: uri.toString(),
    codec: const ProtoCodec(),
    httpClient: createHttpClient(HttpClient()),
    interceptors: interceptors,
  );
}

import 'package:kk_etcd/gen/services/backup/service.connect.client.dart';
import 'package:kk_etcd/gen/services/kv/service.connect.client.dart';
import 'package:kk_etcd/gen/services/role/service.connect.client.dart';
import 'package:kk_etcd/gen/services/service/service.connect.client.dart';
import 'package:kk_etcd/gen/services/user/service.connect.client.dart';
import 'package:kk_etcd/utils/tools/local_storage.dart';

import 'connect_interceptor.dart';
import 'transport_io.dart' if (dart.library.js_interop) 'transport_web.dart';

final _transport = createConnectTransport(
  Uri.parse('http://${LSServiceAddr.getHost()}:${LSServiceAddr.getPort()}'),
  [ConnectAuthInterceptor().interceptor],
);

final BackupClient backupClientStub = BackupClient(_transport);
final KVClient kvClientStub = KVClient(_transport);
final RoleClient roleClientStub = RoleClient(_transport);
final ServiceClient serviceClientStub = ServiceClient(_transport);
final UserClient userClientStub = UserClient(_transport);

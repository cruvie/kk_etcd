import 'package:kk_etcd/gen/models/pb_user_kk_etcd.pb.dart';
import 'package:kk_kit/kk_util/sp.dart';

/// clear local storage

class LSManager {
  static Future<void> resetAllInfo() async {
    await KKSp.clear();
  }
}

class LSAuthorizationToken {
  static const authorizationToken = "AuthorizationToken";

  static Future<void> set(String token) async {
    return await KKSp.set(authorizationToken, token);
  }

  static Future<String?> get() async {
    return await KKSp.get(authorizationToken);
  }

  static Future<bool> exists() async {
    return await KKSp.containsKey(authorizationToken);
  }

  static Future<void> remove() {
    return KKSp.remove(authorizationToken);
  }
}

class LSServiceAddr {
  LSServiceAddr._();

  static const _keyHost = "ServiceHost";
  static const _keyPort = "ServicePort";

  static String? _cacheHost;
  static int? _cachePort;

  static String? getHost() {
    return _cacheHost;
  }

  static int? getPort() {
    return _cachePort;
  }

  static Future<void> set(String host, int port) {
    _cacheHost = host;
    _cachePort = port;
    KKSp.set(_keyHost, host);
    KKSp.set(_keyPort, port);
    return Future.value();
  }

  static Future<void> init() async {
    _cacheHost = await KKSp.get(_keyHost);
    _cachePort = await KKSp.get<int>(_keyPort);
  }

  static Future<bool> exists() async {
    return await KKSp.containsKey(_keyHost) &&
        await KKSp.containsKey(_keyPort);
  }

  static Future<void> remove() {
    _cacheHost = null;
    _cachePort = null;
    KKSp.remove(_keyHost);
    KKSp.remove(_keyPort);
    return Future.value();
  }
}

class LSTheme {
  static const theme = "theme";

  static Future<void> setTheme(String themeName) {
    return KKSp.set(theme, themeName);
  }

  static Future<String?> getTheme() async {
    return await KKSp.get(theme);
  }
}

class LSMyInfo {
  static const myInfo = "MyInfo";

  static Future<void> set(PBUser info) {
    return KKSp.set(myInfo, info.writeToJson());
  }

  static Future<PBUser?> get() async {
    String? userJson = await KKSp.get(myInfo);
    if (userJson == null) {
      return null;
    }
    PBUser user = PBUser.fromJson(userJson);
    return user;
  }

  static void remove() {
    KKSp.remove(myInfo);
  }
}


import 'package:shared_preferences/shared_preferences.dart';

class TokenRepository {
  final SharedPreferences prefs;

  TokenRepository(this.prefs);

  String? get accessToken => prefs.getString('accessToken');
  String? get refreshToken => prefs.getString('refreshToken');

  Future<void> saveTokens(String access, String refresh) async {
    await prefs.setString('accessToken', access);
    await prefs.setString('refreshToken', refresh);
  }

  Future<void> clearTokens() async {
    await prefs.remove('accessToken');
    await prefs.remove('refreshToken');
  }
}

import '../api/api_client.dart';
import '../api/user_storage.dart';
import '../models/user.dart';

Future<User> login(String email, String password) async {
  final res = await ApiClient.instance.post<Map<String, dynamic>>(
    '/auth/login',
    data: {
      'email': email,
      'password': password,
    },
  );

  final body = res.data ?? {};
  final token = body['token'] as String?;
  final user = User.fromJson(body);
  
  if (token != null) {
    ApiClient.instance.setToken(token);
    await UserStorage.saveToken(token);
    await UserStorage.saveUser(user);
  }

  return user;
}

Future<User> register(String name, String email, String password, {String role = 'CUSTOMER'}) async {
  final res = await ApiClient.instance.post<Map<String, dynamic>>(
    '/auth/register',
    data: {
      'name': name,
      'email': email,
      'password': password,
      'role': role,
    },
  );

  final body = res.data ?? {};
  final token = body['token'] as String?;
  final user = User.fromJson(body);
  
  if (token != null) {
    ApiClient.instance.setToken(token);
    await UserStorage.saveToken(token);
    await UserStorage.saveUser(user);
  }

  return user;
}

Future<User?> getCurrentUser() async {
  // First try to get from storage (faster)
  final storedUser = await UserStorage.getUser();
  if (storedUser != null) return storedUser;

  // If not in storage, try to fetch from backend
  try {
    final res = await ApiClient.instance.get<Map<String, dynamic>>('/user/me');
    final body = res.data;
    if (body == null) return null;
    final user = User.fromJson(body);
    await UserStorage.saveUser(user);
    return user;
  } catch (e) {
    // If endpoint doesn't exist or fails, return stored user or null
    return storedUser;
  }
}

Future<void> logout() async {
  ApiClient.instance.setToken(null);
  await UserStorage.clear();
}


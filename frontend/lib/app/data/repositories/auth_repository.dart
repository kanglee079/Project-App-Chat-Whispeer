import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../config/app_constants.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../models/user_model.dart';

class AuthRepository {
  final _apiClient = Get.find<ApiClient>();
  final _storage = GetStorage();

  Future<Map<String, dynamic>> createAnonymousUser() async {
    final response = await _apiClient.post(ApiEndpoints.authAnonymous);
    final data = response.data['data'];

    await _storage.write(AppConstants.tokenKey, data['token']);
    await _storage.write(AppConstants.userIdKey, data['user']['id']);

    return {
      'user': UserModel.fromJson(data['user']),
      'token': data['token'],
    };
  }

  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String nickname,
    String? anonymousUserId,
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.authRegister,
      data: {
        'email': email,
        'password': password,
        'nickname': nickname,
        if (anonymousUserId != null) 'anonymousUserId': anonymousUserId,
      },
    );
    final data = response.data['data'];

    await _storage.write(AppConstants.tokenKey, data['token']);
    await _storage.write(AppConstants.userIdKey, data['user']['id']);

    return {
      'user': UserModel.fromJson(data['user']),
      'token': data['token'],
    };
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
    String? anonymousUserId,
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.authLogin,
      data: {
        'email': email,
        'password': password,
        if (anonymousUserId != null) 'anonymousUserId': anonymousUserId,
      },
    );
    final data = response.data['data'];

    await _storage.write(AppConstants.tokenKey, data['token']);
    await _storage.write(AppConstants.userIdKey, data['user']['id']);

    return {
      'user': UserModel.fromJson(data['user']),
      'token': data['token'],
    };
  }

  String? getToken() {
    return _storage.read<String>(AppConstants.tokenKey);
  }

  String? getUserId() {
    return _storage.read<String>(AppConstants.userIdKey);
  }

  Future<UserModel> getCurrentUser() async {
    final response = await _apiClient.get(ApiEndpoints.authMe);
    final data = response.data['data'];
    return UserModel.fromJson(data);
  }

  Future<void> logout() async {
    await _storage.remove(AppConstants.tokenKey);
    await _storage.remove(AppConstants.userIdKey);
  }
}

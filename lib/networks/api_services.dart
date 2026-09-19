import 'package:dio/dio.dart';
import 'package:flutter_create_project/networks/network_client.dart';
import 'package:flutter_create_project/utils/constants.dart';

class ApiServices {
  NetworkClient networkClient;
  ApiServices(this.networkClient);
  Future<Response> signUp(Map<String, dynamic> params) async {
    return await networkClient.post(Constants.signUpEndpoint, params);
  }

  Future<Response> logIn(Map<String, dynamic> params) async {
    return await networkClient.post(Constants.logInEndpoint, params);
  }

  Future<Response> forgotPassword(Map<String, dynamic> params) async {
    return await networkClient.post(Constants.forgotPasswordEndpoint, params);
  }

  Future<Response> otpVerify(Map<String, dynamic> params) async {
    return await networkClient.post(Constants.otpverifyEndpoint, params);
  }

  Future<Response> resetPassword(Map<String, dynamic> params) async {
    return await networkClient.post(Constants.resetPasswordEndpoint, params);
  }
}

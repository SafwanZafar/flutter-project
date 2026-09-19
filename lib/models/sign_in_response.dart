// To parse this JSON data, do
//
//     final signInResponse = signInResponseFromJson(jsonString);

import 'dart:convert';

SignInResponse signInResponseFromJson(String str) =>
    SignInResponse.fromJson(json.decode(str));

String signInResponseToJson(SignInResponse data) => json.encode(data.toJson());

class SignInResponse {
  final String token;
  final String tokenType;
  final int expiresInSeconds;
  final String refreshToken;
  final int refreshExpiresInSeconds;

  SignInResponse({
    required this.token,
    required this.tokenType,
    required this.expiresInSeconds,
    required this.refreshToken,
    required this.refreshExpiresInSeconds,
  });

  factory SignInResponse.fromJson(Map<String, dynamic> json) => SignInResponse(
    token: json["token"],
    tokenType: json["tokenType"],
    expiresInSeconds: json["expiresInSeconds"],
    refreshToken: json["refreshToken"],
    refreshExpiresInSeconds: json["refreshExpiresInSeconds"],
  );

  Map<String, dynamic> toJson() => {
    "token": token,
    "tokenType": tokenType,
    "expiresInSeconds": expiresInSeconds,
    "refreshToken": refreshToken,
    "refreshExpiresInSeconds": refreshExpiresInSeconds,
  };
}

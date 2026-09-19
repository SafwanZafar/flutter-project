// To parse this JSON data, do
//
//     final signUpRequest = signUpRequestFromJson(jsonString);

import 'dart:convert';

SignUpRequest signUpRequestFromJson(String str) =>
    SignUpRequest.fromJson(json.decode(str));

String signUpRequestToJson(SignUpRequest data) => json.encode(data.toJson());

class SignUpRequest {
  final String fullName;
  final String phoneNumber;
  final String email;
  final String password;

  SignUpRequest({
    required this.fullName,
    required this.phoneNumber,
    required this.email,
    required this.password,
  });

  factory SignUpRequest.fromJson(Map<String, dynamic> json) => SignUpRequest(
    fullName: json["fullName"],
    phoneNumber: json["phoneNumber"],
    email: json["email"],
    password: json["password"],
  );

  Map<String, dynamic> toJson() => {
    "fullName": fullName,
    "phoneNumber": phoneNumber,
    "email": email,
    "password": password,
  };
}

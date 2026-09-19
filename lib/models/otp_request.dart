// To parse this JSON data, do
//
//     final otpRequst = otpRequstFromJson(jsonString);

import 'dart:convert';

OtpRequst otpRequstFromJson(String str) => OtpRequst.fromJson(json.decode(str));

String otpRequstToJson(OtpRequst data) => json.encode(data.toJson());

class OtpRequst {
  final String email;
  final String code;

  OtpRequst({required this.email, required this.code});

  factory OtpRequst.fromJson(Map<String, dynamic> json) =>
      OtpRequst(email: json["email"], code: json["code"]);

  Map<String, dynamic> toJson() => {"email": email, "code": code};
}

// To parse this JSON data, do
//
//     final resetPasswordReq = resetPasswordReqFromJson(jsonString);

import 'dart:convert';

ResetPasswordReq resetPasswordReqFromJson(String str) =>
    ResetPasswordReq.fromJson(json.decode(str));

String resetPasswordReqToJson(ResetPasswordReq data) =>
    json.encode(data.toJson());

class ResetPasswordReq {
  final String resetTicket;
  final String newPassword;

  ResetPasswordReq({required this.resetTicket, required this.newPassword});

  factory ResetPasswordReq.fromJson(Map<String, dynamic> json) =>
      ResetPasswordReq(
        resetTicket: json["resetTicket"],
        newPassword: json["newPassword"],
      );

  Map<String, dynamic> toJson() => {
    "resetTicket": resetTicket,
    "newPassword": newPassword,
  };
}

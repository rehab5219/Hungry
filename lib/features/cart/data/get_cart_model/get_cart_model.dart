import 'data.dart';

class GetCartModel {
  int? code;
  String? message;
  Data? data;

  GetCartModel({this.code, this.message, this.data});

  factory GetCartModel.fromJson(Map<String, dynamic> json) => GetCartModel(
    code: json['code'] as int?,
    message: json['message'] as String?,
    data:
        json['data'] == null
            ? null
            : Data.fromJson(json['data'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'code': code,
    'message': message,
    'data': data?.toJson(),
  };
}

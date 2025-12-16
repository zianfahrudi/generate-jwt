// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:json_annotation/json_annotation.dart';
part 'jwt_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class JwtModel {
  final String? secretKey;
  final String userId;
  JwtModel({
    required this.userId,
    this.secretKey,
  });

  factory JwtModel.fromJson(Map<String, dynamic> json) =>
      _$JwtModelFromJson(json);

  Map<String, dynamic> toJson() => _$JwtModelToJson(this);
}

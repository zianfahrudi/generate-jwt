// ignore_for_file: public_member_api_docs

import 'package:json_annotation/json_annotation.dart';
part 'user_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserModel {
  UserModel({
    required this.id,
    required this.name,
  });
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
  final String id;
  final String name;

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

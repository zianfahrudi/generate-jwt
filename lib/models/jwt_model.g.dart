// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jwt_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JwtModel _$JwtModelFromJson(Map<String, dynamic> json) => JwtModel(
  userId: json['user_id'] as String?,
  secretKey: json['secret_key'] as String?,
);

Map<String, dynamic> _$JwtModelToJson(JwtModel instance) => <String, dynamic>{
  'secret_key': instance.secretKey,
  'user_id': instance.userId,
};

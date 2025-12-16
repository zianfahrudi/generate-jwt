import 'dart:io';

import 'package:dart_frog/dart_frog.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:learn_dart_frog/models/jwt_model.dart';

Future<Response> onRequest(RequestContext context) async {
  final count = context.read<int>();
  final requestJson = await context.request.json();

  final jwtModel = JwtModel.fromJson(requestJson as Map<String, dynamic>);

  final jwt = JWT({
    'user_id': jwtModel.userId,
  });

  const defaultSecretKey = '123';

  if (jwtModel.secretKey == null) {
    final token = jwt.sign(SecretKey(defaultSecretKey));

    return Response.json(
      body: {
        'status': HttpStatus.ok,
        'message': 'Success',
        'data': {
          'user_id': jwtModel.userId,
          'user_token': token,
        },
        'count': '$count',
      },
    );
  } else {
    final secretBody = jwtModel.secretKey!;
    final token = jwt.sign(SecretKey(secretBody));
    return Response.json(
      body: {
        'status': HttpStatus.ok,
        'message': 'Success',
        'data': {
          'user_id': jwtModel.userId,
          'user_token': token,
        },
        'count': '$count',
      },
    );
  }
}

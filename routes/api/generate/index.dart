import 'dart:io';

import 'package:dart_frog/dart_frog.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:learn_dart_frog/models/jwt_model.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return Response(
      statusCode: HttpStatus.methodNotAllowed,
      body: 'Method not allowed',
    );
  }

  final requestJson = await context.request.json() as Map<String, dynamic>;
  final userId = requestJson['user_id'] as String?;

  final jwtModel = JwtModel.fromJson(requestJson);

  final jwt = JWT({
    'user_id': jwtModel.userId,
  });

  if (jwtModel.secretKey == null) {
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body: {
        'status': HttpStatus.badRequest,
        'message': 'Missing fields',
      },
    );
  } else if (userId == null) {
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body: {
        'status': HttpStatus.badRequest,
        'message': 'Missing fields',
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
      },
    );
  }
}

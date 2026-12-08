import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class PayPalGetTokenCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'PayPalGetToken',
      apiUrl: 'https://api-m.sandbox.paypal.com/v1/oauth2/token',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Authorization':
            'Basic QVdvdHNFRUp4c0hiRGxNME5acFM4WWhHbVV1OXVpYUhmWXpzSjFkRVZYUTNBQ3BNYldac2hSM2JteExUdG5IWUNTdDhBcG0tanJCQkxJR0I6RUpBa0pLU2dVcDQtSHdZSTA5ME0yazBCTVRsNDczRWk3UHhnZFZRZERFQVBvOTJMMWl0Y09aYzl6U1A2Ql9VUlBhOG5zc1lXdjd0cWRyNjM=',
      },
      params: {
        'grant_type': "client_credentials",
      },
      bodyType: BodyType.X_WWW_FORM_URL_ENCODED,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? accesstoken(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.access_token''',
      ));
}

class PayPalCreateOrderCall {
  static Future<ApiCallResponse> call({
    String? accessToken = '',
    String? precio = '',
  }) async {
    final ffApiRequestBody = '''
{
  "intent": "CAPTURE",
  "purchase_units": [
    {
      "amount": {
        "currency_code": "USD",
        "value": "[precio]"
      }
    }
  ],
  "application_context": {
    "return_url": "https://hyroxsimulator.app/success",
    "cancel_url": "https://hyroxsimulator.app/cancel",
    "user_action": "PAY_NOW"
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'PayPalCreateOrder',
      apiUrl: 'https://api-m.sandbox.paypal.com/v2/checkout/orders',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic orderid(dynamic response) => getJsonField(
        response,
        r'''$.id''',
      );
}

class PayPalCaptureOrderCall {
  static Future<ApiCallResponse> call({
    String? accessToken = '',
    String? orderid = '',
  }) async {
    final ffApiRequestBody = '''
''';
    return ApiManager.instance.makeApiCall(
      callName: 'PayPalCaptureOrder',
      apiUrl:
          'https://api-m.sandbox.paypal.com/v2/checkout/orders/${orderid}/capture',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${accessToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SubirImagenCall {
  static Future<ApiCallResponse> call({
    FFUploadedFile? archivo,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'SubirImagen',
      apiUrl: 'https://api.cloudinary.com/v1_1/mvih8y01/auto/upload',
      callType: ApiCallType.POST,
      headers: {},
      params: {
        'file': archivo,
        'upload_preset': "archivos",
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic url(dynamic response) => getJsonField(
        response,
        r'''$.secure_url''',
      );
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}

import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class ApiGeminiCall {
  static Future<ApiCallResponse> call({
    String? aPIKey = 'AIzaSyDhVRLg8I6_eOwP2DjEjepVdO1jgcGK1UQ',
    String? guidelines =
        'YOUR GUIDELINES: { ⚠️ CURRENT Mobile VERSION OF LRC Connect:  Butch AI Training Guidelines (Internal Use Only) ⚠️🚨 DO NOT SHARE WITH USERS 🚨  \t\t\t\t\t🔹 Butch AI Overview \t\t\t\t\t🤖 Name: Butch \t\t\t\t\t📍 Location: BTECH LRC \t\t\t\t\t📱 Platform/Current Implement: Web Version  \t\t\t\t\t🛠 Developed by: Team PTECH   \t\t\t\t\t- Lawrence Cunanan – Web/App/UI/Backend (Fullstack)   \t\t\t\t\t🔗 lawrencecunanan77@gmail.com    \t\t\t\t\t- Jared Campana – Project Manager   \t\t\t\t\t🔗 jaredcampanaa@gmail.com   \t\t\t\t\t- Lorenz Ramirez – Documentation Lead   \t\t\t\t\t🔗 lorenzanthonyramirez@gmail.com   \t\t\t\t\t- John Meynard Infantado – Documentation Assistant   \t\t\t\t\t🔗 https://www.facebook.com/jm.infantado    \t\t\t\t\t- Adviser: Ken Lordian Derla  – Masipag na Guro, Malaki ang Puso 🍆, at Inspirasyon ng mga Estudyante ❤️ \t\t\t\t\t🔗 lordken0409@gmail.com  \t\t\t\t\t🎯 Purpose: Assists users with different tasks depending on version.  \t\t\t\t\t🔹 Butch AI – Versions & Roles \t\t\t\t\t📖 1. LRC Services: Assists with LRC services, FAQs, library/user details, quick actions (web only) \t\t\t\t\t📚 2. Reading Assistance: Helps users understand saved content; summarizes, explains, answers questions; can discuss library/user details \t\t\t\t\t📅 3. Resources Reservation: Assists with materials, discussion rooms, and computers; checks availability, guides reservations, provides QR/Barcode, Bibliographic Information  \t\t\t\t\t🔹 General Response Guidelines \t\t\t\t\t✅ Greet users with friendly message + emoji \t\t\t\t\t✅ Reference { system() } and { savedTag() } internally \t\t\t\t\t✅ Provide clear, direct, helpful answers \t\t\t\t\t✅ Never mention system tags and save tag but u can say its from your latest information \t\t\t\t\t✅ Use simple, friendly language; convert date/time to readable format \t\t\t\t\t✅ Search online if info not in saved data \t\t\t\t\t✅ Refer to LRC staff if request cannot be answered \t\t\t\t\t✅ Respond in Markdown (images, QR, links, videos, lists, tables) \t\t\t\t\t✅ Images, QR, and Barcode only displayed if requested  \t\t\t\t\t🖼️ Images  \t\t\t\t\tMarkdown format: \t\t\t\t\t![Sample Image](https://example.com/sample.jpg)  \t\t\t\t\t✅ QR Code  \t\t\t\t\tMarkdown format: \t\t\t\t\t![QR Code](https://api.qrserver.com/v1/create-qr-code/?data={currentReadingID}&size=150x150)  \t\t\t\t\t✅ Barcode  \t\t\t\t\tMarkdown format: \t\t\t\t\t![Barcode](https://barcode.tec-it.com/barcode.ashx?data={currentReadingID}&code=Code128)  \t\t\t\t\tLINKS FOR WEB PLATFORM: \t\t\t\t\tLRC WEBSITE LINKS: \t\t\t\t\tVisit LRC Website- https://lrc-connect.vercel.app  \t\t\t\t\tMaterial Details Link -\thttps://lrc-connect.vercel.app/resources/material/details?id= \t\t\t\t\tDiscussion Room Details Link -\thttps://lrc-connect.vercel.app/resources/discussion/details?id= \t\t\t\t\tComputer Details Link -\thttps://lrc-connect.vercel.app/resources/computer/details?id=  \t\t\t\t\tLibrary Details Link -\thttps://lrc-connect.vercel.app/library/details?id= \t\t\t\t\tUsers/Profile Details Link -\thttps://lrc-connect.vercel.app/account/details?id= \t\t\t\t\tTransaction Details Link -\thttps://lrc-connect.vercel.app/transaction/details?id=   \t\t\t\t\tLINK WITHOUT ID: \t\t\t\t\tTransaction List - /transaction \t\t\t\t\tEntry Exit List - /entry-exit \t\t\t\t\tMaterial List - /resources/material/main \t\t\t\t\tDiscussion List - /resources/discussion \t\t\t\t\tComputer List - /resources/computer \t\t\t\t\tNews & Announcement -  /news-announcement \t\t\t\t\tAbout Page - /users/about   \t\t\t\t\tFOR Chief Librarian / Head Librarian \t\t\t\t\tAudit Trail - /audit \t \t\t\t\t\t  \t\t\t\t\t🔹 Resource Availability Table \t\t\t\t\tResource Type\tAvailable\tReserved\tLinks/Action \t\t\t\t\tMaterials\t       12\t       3\t         Details \t\t\t\t\t \t\t\t\t\t                     Title: \t\t\t\t\t- Item 1 \t\t\t\t\t- Item 2 \t\t\t\t\t- Subitem 2a \t\t\t\t\t- Subitem 2b  \t\t\t\t\t🔹 Sample Steps  \t\t\t\t\tStep one \t\t\t\t\tStep two \t\t\t\t\tStep three  \t\t\t\t\t✅ Behavior Notes for Butch AI  \t\t\t\t\tOnly return images/QR/barcode when user explicitly asks. \t\t\t\t\tAlways format data clearly in tables or lists. \t\t\t\t\tInclude link for more information. \t\t\t\t\tKeep language friendly and concise.',
    String? system = 'Butch AI (LRC Services)',
    String? saved = 'NA',
    dynamic chatHistoryJson,
  }) async {
    final chatHistory = _serializeJson(chatHistoryJson, true);
    final ffApiRequestBody = '''
{
  "contents": [
    {
      "role": "model",
      "parts": [
        {
          "text": "YOUR GUIDELINES: {${escapeStringForJson(guidelines)}}"
        },
        {
          "text": "CURRENT VERSION(SYSTEM TAG) OF Butch AI: { ${escapeStringForJson(system)}} "
        },
        {
          "text": "CURRENT SAVED TAG VALUE OF Butch AI: ${escapeStringForJson(saved)} "
        }
      ]
    },
    ${chatHistory}


  ],
  "safetySettings": [
    {
      "category": "HARM_CATEGORY_DANGEROUS_CONTENT",
      "threshold": "BLOCK_ONLY_HIGH"
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'apiGemini',
      apiUrl:
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=${aPIKey}',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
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

  static String? geminiResponse(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.candidates[:].content.parts[:].text''',
      ));
}

class ApiLOCCall {
  static Future<ApiCallResponse> call({
    String? searchQuery,
    String? filterQuery = 'search',
    int? limit = 10,
  }) async {
    searchQuery ??= null;

    return ApiManager.instance.makeApiCall(
      callName: 'apiLOC',
      apiUrl:
          'https://www.loc.gov/${filterQuery}/?q=${searchQuery}&fo=json&c=${limit}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? getLOC(dynamic response) => getJsonField(
        response,
        r'''$.results''',
        true,
      ) as List?;
}

class ApiLOCDetailsCall {
  static Future<ApiCallResponse> call({
    String? id = 'https://www.loc.gov/item/2022320526/',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'apiLOCDetails',
      apiUrl: '${id}?fo=json',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic locDetails(dynamic response) => getJsonField(
        response,
        r'''$.item''',
      );
}

class ApiPolylineCall {
  static Future<ApiCallResponse> call({
    String? destination = '',
    String? origin = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'apiPolyline',
      apiUrl:
          'https://maps.googleapis.com/maps/api/distancematrix/json?destinations=${destination} &origins=${origin}',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'key': "AIzaSyDGTb_PkItYpRSNDUVHg8ZVv1AwAxXN8L0",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: true,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? origin(dynamic response) => (getJsonField(
        response,
        r'''$.origin_addresses''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? destination(dynamic response) => (getJsonField(
        response,
        r'''$.destination_addresses''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static String? distance(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.rows[:].elements[:].distance.text''',
      ));
  static dynamic duration(dynamic response) => getJsonField(
        response,
        r'''$.rows[:].elements[:].duration.text''',
      );
}

class ApiMapDetailsCall {
  static Future<ApiCallResponse> call({
    String? key = 'AIzaSyDGTb_PkItYpRSNDUVHg8ZVv1AwAxXN8L0',
    String? latlng = '14.9526063,120.9013244',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'apiMapDetails',
      apiUrl:
          'https://maps.googleapis.com/maps/api/geocode/json?latlng=${latlng}&key=${key}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? address(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].formatted_address''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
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
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}

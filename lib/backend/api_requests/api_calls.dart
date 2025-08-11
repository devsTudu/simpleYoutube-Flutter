import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start YoutubeAPI Group Code

class YoutubeAPIGroup {
  static String getBaseUrl() => 'https://simpleyoutube.onrender.com/';
  static Map<String, String> headers = {
    'X-API-Key': 'thisisthefirstapi',
    'accept': 'application/json',
  };
  static ChanneldetailCall channeldetailCall = ChanneldetailCall();
  static CoursesearchCall coursesearchCall = CoursesearchCall();
  static PlaylistDetailsCall playlistDetailsCall = PlaylistDetailsCall();
  static VideoDetailsCall videoDetailsCall = VideoDetailsCall();
}

class ChanneldetailCall {
  Future<ApiCallResponse> call({
    String? id = '',
  }) async {
    final baseUrl = YoutubeAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'channeldetail',
      apiUrl: '${baseUrl}/channel/ChannelDetail',
      callType: ApiCallType.GET,
      headers: {
        'X-API-Key': 'thisisthefirstapi',
        'accept': 'application/json',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? title(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$['title']''',
      ));
  String? description(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.description''',
      ));
  String? image(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.thumbnails.default.url''',
      ));
  int? subs(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.subscriberCount''',
      ));
  int? views(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.viewsCount''',
      ));
  int? videos(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.videoCount''',
      ));
}

class CoursesearchCall {
  Future<ApiCallResponse> call({
    String? query = '',
    String? pagetoken = '',
  }) async {
    final baseUrl = YoutubeAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "query": "${escapeStringForJson(query)}",
  "max_results": 50,
  "pageToken": "",
  "regionCode": "IN"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'coursesearch',
      apiUrl: '${baseUrl}/playlist/search/',
      callType: ApiCallType.POST,
      headers: {
        'X-API-Key': 'thisisthefirstapi',
        'accept': 'application/json',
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

  String? nextPageToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nextPageToken''',
      ));
  int? totalCourse(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pageInfo.totalResults''',
      ));
  List<String>? playlistids(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].id.playlistId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? channelid(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].snippet.channelId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? courseTitle(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].snippet.title''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? thumbnail(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].snippet.thumbnails.default.url''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? creatortitle(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].snippet.channelTitle''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? publishedTime(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].snippet.publishTime''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class PlaylistDetailsCall {
  Future<ApiCallResponse> call({
    String? id = 'Learning',
  }) async {
    final baseUrl = YoutubeAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'playlistDetails',
      apiUrl: '${baseUrl}/playlist/details',
      callType: ApiCallType.GET,
      headers: {
        'X-API-Key': 'thisisthefirstapi',
        'accept': 'application/json',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<String>? videoid(dynamic response) => (getJsonField(
        response,
        r'''$.videos[:].video_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? title(dynamic response) => (getJsonField(
        response,
        r'''$.videos[:].title''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? description(dynamic response) => (getJsonField(
        response,
        r'''$.videos[:].description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? channelname(dynamic response) => (getJsonField(
        response,
        r'''$.videos[:].channel_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? thumbnail(dynamic response) => (getJsonField(
        response,
        r'''$.videos[:].thumbnail.standard.url''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? channelid(dynamic response) => (getJsonField(
        response,
        r'''$.videos[:].channel_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class VideoDetailsCall {
  Future<ApiCallResponse> call({
    String? id = '',
    bool? usecache = true,
  }) async {
    final baseUrl = YoutubeAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'videoDetails',
      apiUrl: '${baseUrl}channel/videoDetail',
      callType: ApiCallType.GET,
      headers: {
        'X-API-Key': 'thisisthefirstapi',
        'accept': 'application/json',
      },
      params: {
        'id': id,
        'usecache': usecache,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? dateUpload(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.snippet.publishedAt''',
      ));
  String? channelId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.snippet.channelId''',
      ));
  String? title(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.snippet.title''',
      ));
  String? description(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.snippet.description''',
      ));
  String? thumbnail(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.snippet.thumbnails.standard.url''',
      ));
  dynamic views(dynamic response) => getJsonField(
        response,
        r'''$.statistics.viewCount''',
      );
  dynamic likes(dynamic response) => getJsonField(
        response,
        r'''$.statistics.likeCount''',
      );
  dynamic comments(dynamic response) => getJsonField(
        response,
        r'''$.statistics.commentCount''',
      );
}

/// End YoutubeAPI Group Code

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

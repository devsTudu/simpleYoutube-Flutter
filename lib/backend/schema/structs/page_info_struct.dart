// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PageInfoStruct extends BaseStruct {
  PageInfoStruct({
    int? totalResults,
    int? resultsPerPage,
  })  : _totalResults = totalResults,
        _resultsPerPage = resultsPerPage;

  // "totalResults" field.
  int? _totalResults;
  int get totalResults => _totalResults ?? 0;
  set totalResults(int? val) => _totalResults = val;

  void incrementTotalResults(int amount) =>
      totalResults = totalResults + amount;

  bool hasTotalResults() => _totalResults != null;

  // "resultsPerPage" field.
  int? _resultsPerPage;
  int get resultsPerPage => _resultsPerPage ?? 0;
  set resultsPerPage(int? val) => _resultsPerPage = val;

  void incrementResultsPerPage(int amount) =>
      resultsPerPage = resultsPerPage + amount;

  bool hasResultsPerPage() => _resultsPerPage != null;

  static PageInfoStruct fromMap(Map<String, dynamic> data) => PageInfoStruct(
        totalResults: castToType<int>(data['totalResults']),
        resultsPerPage: castToType<int>(data['resultsPerPage']),
      );

  static PageInfoStruct? maybeFromMap(dynamic data) =>
      data is Map ? PageInfoStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'totalResults': _totalResults,
        'resultsPerPage': _resultsPerPage,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'totalResults': serializeParam(
          _totalResults,
          ParamType.int,
        ),
        'resultsPerPage': serializeParam(
          _resultsPerPage,
          ParamType.int,
        ),
      }.withoutNulls;

  static PageInfoStruct fromSerializableMap(Map<String, dynamic> data) =>
      PageInfoStruct(
        totalResults: deserializeParam(
          data['totalResults'],
          ParamType.int,
          false,
        ),
        resultsPerPage: deserializeParam(
          data['resultsPerPage'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'PageInfoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PageInfoStruct &&
        totalResults == other.totalResults &&
        resultsPerPage == other.resultsPerPage;
  }

  @override
  int get hashCode => const ListEquality().hash([totalResults, resultsPerPage]);
}

PageInfoStruct createPageInfoStruct({
  int? totalResults,
  int? resultsPerPage,
}) =>
    PageInfoStruct(
      totalResults: totalResults,
      resultsPerPage: resultsPerPage,
    );

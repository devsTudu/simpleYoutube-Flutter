import '/backend/api_requests/api_calls.dart';
import '/backend/sqlite/sqlite_manager.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'trend_course_element_widget.dart' show TrendCourseElementWidget;
import 'package:flutter/material.dart';

class TrendCourseElementModel
    extends FlutterFlowModel<TrendCourseElementWidget> {
  ///  Local state fields for this component.

  String title = 'Course';

  String? description;

  String thumbnail =
      'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxzZWFyY2h8NDJ8fHByb2R1Y3RzfGVufDB8fDB8fA%3D%3D&auto=format&fit=crop&w=900&q=60';

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - SQLite (getPlaylistDetails)] action in trendCourseElement widget.
  List<GetPlaylistDetailsRow>? playlistDetails;
  // Stores action output result for [Backend Call - SQLite (getVideosFromPlaylist)] action in trendCourseElement widget.
  List<GetVideosFromPlaylistRow>? video;
  // Stores action output result for [Backend Call - SQLite (getVideoDetail)] action in trendCourseElement widget.
  List<GetVideoDetailRow>? firstVideoDetails;
  // Stores action output result for [Backend Call - SQLite (getChannelDetail)] action in trendCourseElement widget.
  List<GetChannelDetailRow>? channelDetailSQL;
  // Stores action output result for [Backend Call - API (playlistDetails)] action in trendCourseElement widget.
  ApiCallResponse? apiResponsePlDetails;
  // Stores action output result for [Backend Call - API (channeldetail)] action in trendCourseElement widget.
  ApiCallResponse? channelDetails;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

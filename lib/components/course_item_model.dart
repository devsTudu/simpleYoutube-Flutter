import '/backend/api_requests/api_calls.dart';
import '/backend/sqlite/sqlite_manager.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'course_item_widget.dart' show CourseItemWidget;
import 'package:flutter/material.dart';

class CourseItemModel extends FlutterFlowModel<CourseItemWidget> {
  ///  Local state fields for this component.

  String? thumbnail;

  /// The title of the course
  String showTitle = 'Course title';

  /// The Channel name of the course
  String creator = 'creator';

  /// The Progress bar for the completion of the course
  double? progress = 0.35;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - SQLite (getPlaylistDetails)] action in courseItem widget.
  List<GetPlaylistDetailsRow>? playlistDetails;
  // Stores action output result for [Backend Call - SQLite (getVideosFromPlaylist)] action in courseItem widget.
  List<GetVideosFromPlaylistRow>? video;
  // Stores action output result for [Backend Call - SQLite (getVideoDetail)] action in courseItem widget.
  List<GetVideoDetailRow>? firstVideoDetails;
  // Stores action output result for [Backend Call - SQLite (getChannelDetail)] action in courseItem widget.
  List<GetChannelDetailRow>? channelDetailSQL;
  // Stores action output result for [Backend Call - API (playlistDetails)] action in courseItem widget.
  ApiCallResponse? apiResponsePlDetails;
  // Stores action output result for [Backend Call - API (channeldetail)] action in courseItem widget.
  ApiCallResponse? channelDetails;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

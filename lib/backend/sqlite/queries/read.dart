import '/backend/sqlite/queries/sqlite_row.dart';
import 'package:sqflite/sqflite.dart';

Future<List<T>> _readQuery<T>(
  Database database,
  String query,
  T Function(Map<String, dynamic>) create,
) =>
    database.rawQuery(query).then((r) => r.map((e) => create(e)).toList());

/// BEGIN GETACTIVITY
Future<List<GetActivityRow>> performGetActivity(
  Database database,
) {
  final query = '''
SELECT * from "Activity" ORDER BY id DESC;
''';
  return _readQuery(database, query, (d) => GetActivityRow(d));
}

class GetActivityRow extends SqliteRow {
  GetActivityRow(Map<String, dynamic> data) : super(data);

  DateTime get activityTime => data['activity_time'] as DateTime;
  String? get searchTerm => data['searchTerm'] as String?;
  String? get courseId => data['course_id'] as String?;
  String? get lessonId => data['lesson_id'] as String?;
  String? get coursename => data['coursename'] as String?;
  String? get lessonname => data['lessonname'] as String?;
  bool? get courseStarted => data['course_started'] as bool?;
  bool? get courseCompleted => data['course_completed'] as bool?;
  bool? get lessonCompleted => data['lesson_completed'] as bool?;
  String? get noteId => data['note_id'] as String?;
  bool? get noteCreated => data['note_created'] as bool?;
  bool? get noteEdited => data['note_edited'] as bool?;
  bool? get noteDeleted => data['note_deleted'] as bool?;
}

/// END GETACTIVITY

/// BEGIN GETVIDEODETAIL
Future<List<GetVideoDetailRow>> performGetVideoDetail(
  Database database, {
  String? videoid,
}) {
  final query = '''
SELECT * from "videoinfo" WHERE video_id='${videoid}';
''';
  return _readQuery(database, query, (d) => GetVideoDetailRow(d));
}

class GetVideoDetailRow extends SqliteRow {
  GetVideoDetailRow(Map<String, dynamic> data) : super(data);

  String get videoId => data['video_id'] as String;
  DateTime? get completedOn => data['completedOn'] as DateTime?;
  String? get startedOn => data['startedOn'] as String?;
  String get videoTitle => data['videoTitle'] as String;
  String get videoDescr => data['videoDescr'] as String;
  String get channelId => data['channel_id'] as String;
  String get thumbnailUrl => data['thumbnail_url'] as String;
}

/// END GETVIDEODETAIL

/// BEGIN GETNOTESFORVIDEO
Future<List<GetNotesForVideoRow>> performGetNotesForVideo(
  Database database, {
  String? videoid,
}) {
  final query = '''
SELECT * FROM "Notes" WHERE video_id = '${videoid}';
''';
  return _readQuery(database, query, (d) => GetNotesForVideoRow(d));
}

class GetNotesForVideoRow extends SqliteRow {
  GetNotesForVideoRow(Map<String, dynamic> data) : super(data);

  int get noteId => data['note_id'] as int;
  String get videoId => data['video_id'] as String;
  DateTime get takenOn => data['takenOn'] as DateTime;
  DateTime? get lastUpdated => data['lastUpdated'] as DateTime?;
  String? get notesContent => data['notes_content'] as String?;
}

/// END GETNOTESFORVIDEO

/// BEGIN GETNOTESALL
Future<List<GetNotesAllRow>> performGetNotesAll(
  Database database,
) {
  final query = '''
SELECT * from "Notes" ORDER BY "takenOn" DESC, "lastUpdated" DESC;
''';
  return _readQuery(database, query, (d) => GetNotesAllRow(d));
}

class GetNotesAllRow extends SqliteRow {
  GetNotesAllRow(Map<String, dynamic> data) : super(data);

  int get noteId => data['note_id'] as int;
  String get videoId => data['video_id'] as String;
  DateTime get takenOn => data['takenOn'] as DateTime;
  DateTime? get lastUpdated => data['lastUpdated'] as DateTime?;
  String? get notesContent => data['notes_content'] as String?;
}

/// END GETNOTESALL

/// BEGIN GETVIDEOSFROMPLAYLIST
Future<List<GetVideosFromPlaylistRow>> performGetVideosFromPlaylist(
  Database database, {
  String? playlistID,
}) {
  final query = '''
SELECT video_id
FROM "videoInfo" AS V
JOIN Playlist_Video_Junction AS PVJ ON V.video_id = PVJ.video_id
WHERE PVJ.playlist_id = '${playlistID}';
''';
  return _readQuery(database, query, (d) => GetVideosFromPlaylistRow(d));
}

class GetVideosFromPlaylistRow extends SqliteRow {
  GetVideosFromPlaylistRow(Map<String, dynamic> data) : super(data);

  List<String> get videoId => data['video_id'] as List<String>;
}

/// END GETVIDEOSFROMPLAYLIST

/// BEGIN GETPLAYLISTIDFROMVIDEOID
Future<List<GetPlaylistIDfromVideoIDRow>> performGetPlaylistIDfromVideoID(
  Database database, {
  String? videoID,
}) {
  final query = '''
SELECT playlistid
FROM Playlists AS P
JOIN Playlist_Video_Junction AS PVJ ON P.playlistid = PVJ.playlist_id
WHERE PVJ.video_id ='${videoID}';
''';
  return _readQuery(database, query, (d) => GetPlaylistIDfromVideoIDRow(d));
}

class GetPlaylistIDfromVideoIDRow extends SqliteRow {
  GetPlaylistIDfromVideoIDRow(Map<String, dynamic> data) : super(data);

  List<String>? get playlistid => data['playlistid'] as List<String>?;
}

/// END GETPLAYLISTIDFROMVIDEOID

/// BEGIN GETPLAYLISTDETAILS
Future<List<GetPlaylistDetailsRow>> performGetPlaylistDetails(
  Database database, {
  String? playlistid,
}) {
  final query = '''
SELECT * from "Playlists"
WHERE playlistid = '${playlistid}' ;
''';
  return _readQuery(database, query, (d) => GetPlaylistDetailsRow(d));
}

class GetPlaylistDetailsRow extends SqliteRow {
  GetPlaylistDetailsRow(Map<String, dynamic> data) : super(data);

  String get playlistName => data['playlistName'] as String;
  int get totalVideos => data['total_videos'] as int;
  String get channelId => data['channel_id'] as String;
  DateTime get lastUpdated => data['lastUpdated'] as DateTime;
}

/// END GETPLAYLISTDETAILS

/// BEGIN GETCHANNELDETAIL
Future<List<GetChannelDetailRow>> performGetChannelDetail(
  Database database, {
  String? channelID,
}) {
  final query = '''
SELECT * from channel
WHERE channel_id='${channelID}';
;
''';
  return _readQuery(database, query, (d) => GetChannelDetailRow(d));
}

class GetChannelDetailRow extends SqliteRow {
  GetChannelDetailRow(Map<String, dynamic> data) : super(data);

  String? get channelId => data['channel_id'] as String?;
  String get name => data['name'] as String;
  int get views => data['views'] as int;
  int get subscribers => data['subscribers'] as int;
  String get thumbnail => data['thumbnail'] as String;
}

/// END GETCHANNELDETAIL

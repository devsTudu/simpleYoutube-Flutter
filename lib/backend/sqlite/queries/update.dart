import 'package:sqflite/sqflite.dart';

/// BEGIN RECORDSEARCH
Future performRecordSearch(
  Database database, {
  String? searchTerm,
}) {
  final query = '''
INSERT INTO "Activity"("searchTerm","comments")
 VALUES( '${searchTerm}' ,  ' was searched.');
''';
  return database.rawQuery(query);
}

/// END RECORDSEARCH

/// BEGIN RECORDCOURSE
Future performRecordCourse(
  Database database, {
  String? courseid,
  String? comments,
}) {
  final query = '''
INSERT INTO "Activity"("course_id","comments")
 VALUES('${courseid}' , '${comments}');
''';
  return database.rawQuery(query);
}

/// END RECORDCOURSE

/// BEGIN RECORDCOURSELESSON
Future performRecordCourseLesson(
  Database database, {
  String? courseid,
  String? comments,
  String? lessonid,
}) {
  final query = '''
INSERT INTO "Activity"("course_id","lesson_id","comments")
 VALUES('${courseid}' , '${lessonid}' , '${comments}');
''';
  return database.rawQuery(query);
}

/// END RECORDCOURSELESSON

/// BEGIN RECORDCOURSELESSONNOTE
Future performRecordCourseLessonNote(
  Database database, {
  String? courseid,
  String? comments,
  String? lessonid,
  int? noteid,
}) {
  final query = '''
INSERT INTO "Activity"("course_id","lesson_id","note_id","comments")
 VALUES('${courseid}' ,'${lessonid}',  ${noteid},  '${comments}');
''';
  return database.rawQuery(query);
}

/// END RECORDCOURSELESSONNOTE

/// BEGIN RECORDNOTE
Future performRecordNote(
  Database database, {
  String? comments,
  String? noteid,
}) {
  final query = '''
INSERT INTO "Activity"("note_id","comments")
 VALUES('${noteid}',  '${comments}' );
''';
  return database.rawQuery(query);
}

/// END RECORDNOTE

/// BEGIN INSERTVIDEOINFO
Future performInsertVideoInfo(
  Database database, {
  String? thumbnail,
  String? videoid,
  String? title,
  String? videodesc,
  String? chanelid,
}) {
  final query = '''

INSERT or REPLACE INTO "videoinfo"("thumbnail_url","video_id","videoTitle","videoDescr","channel_id") 
VALUES('${thumbnail}'  , '${videoid}'  ,  '${title}',  '${videodesc}' , '${chanelid}' );
''';
  return database.rawQuery(query);
}

/// END INSERTVIDEOINFO

/// BEGIN MARKVIDEOSTART
Future performMarkVideoStart(
  Database database, {
  String? videoid,
}) {
  final query = '''
UPDATE "videoInfo" SET "startedOn" = CURRENT_TIMESTAMP WHERE video_id='${videoid}';

''';
  return database.rawQuery(query);
}

/// END MARKVIDEOSTART

/// BEGIN MARKVIDEOCOMPLETE
Future performMarkVideoComplete(
  Database database, {
  String? videoid,
}) {
  final query = '''
UPDATE "videoInfo" SET "completedOn" = CURRENT_TIMESTAMP 
WHERE video_id='${videoid}' ;

''';
  return database.rawQuery(query);
}

/// END MARKVIDEOCOMPLETE

/// BEGIN INSERTNOTEFORVIDEO
Future performInsertNoteforVideo(
  Database database, {
  String? videoid,
  String? note,
}) {
  final query = '''
INSERT INTO "Notes"("video_id","notes_content") 
VALUES('${videoid}' , '${note}' );

''';
  return database.rawQuery(query);
}

/// END INSERTNOTEFORVIDEO

/// BEGIN UPDATENOTE
Future performUpdateNote(
  Database database, {
  String? contentupdated,
  int? noteid,
}) {
  final query = '''
UPDATE "Notes" SET "lastUpdated"= CURRENT_TIMESTAMP, notes_content= '${contentupdated}',
WHERE note_id=${noteid};
''';
  return database.rawQuery(query);
}

/// END UPDATENOTE

/// BEGIN ADDPLAYLISTDETAIL
Future performAddPlaylistDetail(
  Database database, {
  String? plid,
  int? totvid,
  String? chnlid,
  String? playlistname,
  DateTime? lastUpdated,
}) {
  final query = '''
INSERT INTO "Playlists"("playlistid","total_videos","channel_id","playlistName","lastUpdated")
VALUES('${plid}' ,  ${totvid}  ,  '${chnlid}' ,  '${playlistname}' ,  ${lastUpdated});
''';
  return database.rawQuery(query);
}

/// END ADDPLAYLISTDETAIL

/// BEGIN INSERTVIDEOSTOPLAYLIST
Future performInsertVideosToPlaylist(
  Database database, {
  String? plid,
  String? videoid,
}) {
  final query = '''
INSERT INTO Playlist_Video_Junction (playlist_id, video_id)
VALUES ('${plid}', '${videoid}'  );
''';
  return database.rawQuery(query);
}

/// END INSERTVIDEOSTOPLAYLIST

/// BEGIN DELETENOTES
Future performDeleteNotes(
  Database database, {
  int? noteid,
}) {
  final query = '''
DELETE FROM "Notes" WHERE note_id = ${noteid};
''';
  return database.rawQuery(query);
}

/// END DELETENOTES

/// BEGIN ADDCHANNELDETAILS
Future performAddChannelDetails(
  Database database, {
  String? channelid,
  String? name,
  int? subscribers,
  int? views,
  String? thumbnail,
}) {
  final query = '''
INSERT INTO channel(channel_id, name, subscribers, views, thumbnail)
VALUES( '${channelid}' ,  '${name}' ,  ${subscribers},  ${views},  '${thumbnail}' )
''';
  return database.rawQuery(query);
}

/// END ADDCHANNELDETAILS

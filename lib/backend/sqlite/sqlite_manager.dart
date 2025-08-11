import 'package:flutter/foundation.dart';

import '/backend/sqlite/init.dart';
import 'queries/read.dart';
import 'queries/update.dart';

import 'package:sqflite/sqflite.dart';
export 'queries/read.dart';
export 'queries/update.dart';

class SQLiteManager {
  SQLiteManager._();

  static SQLiteManager? _instance;
  static SQLiteManager get instance => _instance ??= SQLiteManager._();

  static late Database _database;
  Database get database => _database;

  static Future initialize() async {
    if (kIsWeb) {
      return;
    }
    _database = await initializeDatabaseFromDbFile(
      'local_d_b',
      'localdb.db',
    );
  }

  /// START READ QUERY CALLS

  Future<List<GetActivityRow>> getActivity() => performGetActivity(
        _database,
      );

  Future<List<GetVideoDetailRow>> getVideoDetail({
    String? videoid,
  }) =>
      performGetVideoDetail(
        _database,
        videoid: videoid,
      );

  Future<List<GetNotesForVideoRow>> getNotesForVideo({
    String? videoid,
  }) =>
      performGetNotesForVideo(
        _database,
        videoid: videoid,
      );

  Future<List<GetNotesAllRow>> getNotesAll() => performGetNotesAll(
        _database,
      );

  Future<List<GetVideosFromPlaylistRow>> getVideosFromPlaylist({
    String? playlistID,
  }) =>
      performGetVideosFromPlaylist(
        _database,
        playlistID: playlistID,
      );

  Future<List<GetPlaylistIDfromVideoIDRow>> getPlaylistIDfromVideoID({
    String? videoID,
  }) =>
      performGetPlaylistIDfromVideoID(
        _database,
        videoID: videoID,
      );

  Future<List<GetPlaylistDetailsRow>> getPlaylistDetails({
    String? playlistid,
  }) =>
      performGetPlaylistDetails(
        _database,
        playlistid: playlistid,
      );

  Future<List<GetChannelDetailRow>> getChannelDetail({
    String? channelID,
  }) =>
      performGetChannelDetail(
        _database,
        channelID: channelID,
      );

  /// END READ QUERY CALLS

  /// START UPDATE QUERY CALLS

  Future recordSearch({
    String? searchTerm,
  }) =>
      performRecordSearch(
        _database,
        searchTerm: searchTerm,
      );

  Future recordCourse({
    String? courseid,
    String? comments,
  }) =>
      performRecordCourse(
        _database,
        courseid: courseid,
        comments: comments,
      );

  Future recordCourseLesson({
    String? courseid,
    String? comments,
    String? lessonid,
  }) =>
      performRecordCourseLesson(
        _database,
        courseid: courseid,
        comments: comments,
        lessonid: lessonid,
      );

  Future recordCourseLessonNote({
    String? courseid,
    String? comments,
    String? lessonid,
    int? noteid,
  }) =>
      performRecordCourseLessonNote(
        _database,
        courseid: courseid,
        comments: comments,
        lessonid: lessonid,
        noteid: noteid,
      );

  Future recordNote({
    String? comments,
    String? noteid,
  }) =>
      performRecordNote(
        _database,
        comments: comments,
        noteid: noteid,
      );

  Future insertVideoInfo({
    String? thumbnail,
    String? videoid,
    String? title,
    String? videodesc,
    String? chanelid,
  }) =>
      performInsertVideoInfo(
        _database,
        thumbnail: thumbnail,
        videoid: videoid,
        title: title,
        videodesc: videodesc,
        chanelid: chanelid,
      );

  Future markVideoStart({
    String? videoid,
  }) =>
      performMarkVideoStart(
        _database,
        videoid: videoid,
      );

  Future markVideoComplete({
    String? videoid,
  }) =>
      performMarkVideoComplete(
        _database,
        videoid: videoid,
      );

  Future insertNoteforVideo({
    String? videoid,
    String? note,
  }) =>
      performInsertNoteforVideo(
        _database,
        videoid: videoid,
        note: note,
      );

  Future updateNote({
    String? contentupdated,
    int? noteid,
  }) =>
      performUpdateNote(
        _database,
        contentupdated: contentupdated,
        noteid: noteid,
      );

  Future addPlaylistDetail({
    String? plid,
    int? totvid,
    String? chnlid,
    String? playlistname,
    DateTime? lastUpdated,
  }) =>
      performAddPlaylistDetail(
        _database,
        plid: plid,
        totvid: totvid,
        chnlid: chnlid,
        playlistname: playlistname,
        lastUpdated: lastUpdated,
      );

  Future insertVideosToPlaylist({
    String? plid,
    String? videoid,
  }) =>
      performInsertVideosToPlaylist(
        _database,
        plid: plid,
        videoid: videoid,
      );

  Future deleteNotes({
    int? noteid,
  }) =>
      performDeleteNotes(
        _database,
        noteid: noteid,
      );

  Future addChannelDetails({
    String? channelid,
    String? name,
    int? subscribers,
    int? views,
    String? thumbnail,
  }) =>
      performAddChannelDetails(
        _database,
        channelid: channelid,
        name: name,
        subscribers: subscribers,
        views: views,
        thumbnail: thumbnail,
      );

  /// END UPDATE QUERY CALLS
}

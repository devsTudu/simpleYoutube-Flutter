// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// The data field for filling the portion of last watched
class StartedCourseStruct extends BaseStruct {
  StartedCourseStruct({
    /// The name of the lesson to be watched
    String? lessonName,

    /// The Video Id for the lesson
    String? videoId,

    /// The Course name for the lesson
    String? courseName,

    /// The course id for the last lesson
    String? courseId,

    /// The thumbnail for the last seen lesson
    String? lessonThumbnail,

    /// The completion of this course
    double? progress,
  })  : _lessonName = lessonName,
        _videoId = videoId,
        _courseName = courseName,
        _courseId = courseId,
        _lessonThumbnail = lessonThumbnail,
        _progress = progress;

  // "lessonName" field.
  String? _lessonName;
  String get lessonName => _lessonName ?? '';
  set lessonName(String? val) => _lessonName = val;

  bool hasLessonName() => _lessonName != null;

  // "video_id" field.
  String? _videoId;
  String get videoId => _videoId ?? '';
  set videoId(String? val) => _videoId = val;

  bool hasVideoId() => _videoId != null;

  // "course_name" field.
  String? _courseName;
  String get courseName => _courseName ?? '';
  set courseName(String? val) => _courseName = val;

  bool hasCourseName() => _courseName != null;

  // "course_id" field.
  String? _courseId;
  String get courseId => _courseId ?? '';
  set courseId(String? val) => _courseId = val;

  bool hasCourseId() => _courseId != null;

  // "lesson_thumbnail" field.
  String? _lessonThumbnail;
  String get lessonThumbnail => _lessonThumbnail ?? '';
  set lessonThumbnail(String? val) => _lessonThumbnail = val;

  bool hasLessonThumbnail() => _lessonThumbnail != null;

  // "progress" field.
  double? _progress;
  double get progress => _progress ?? 0.0;
  set progress(double? val) => _progress = val;

  void incrementProgress(double amount) => progress = progress + amount;

  bool hasProgress() => _progress != null;

  static StartedCourseStruct fromMap(Map<String, dynamic> data) =>
      StartedCourseStruct(
        lessonName: data['lessonName'] as String?,
        videoId: data['video_id'] as String?,
        courseName: data['course_name'] as String?,
        courseId: data['course_id'] as String?,
        lessonThumbnail: data['lesson_thumbnail'] as String?,
        progress: castToType<double>(data['progress']),
      );

  static StartedCourseStruct? maybeFromMap(dynamic data) => data is Map
      ? StartedCourseStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'lessonName': _lessonName,
        'video_id': _videoId,
        'course_name': _courseName,
        'course_id': _courseId,
        'lesson_thumbnail': _lessonThumbnail,
        'progress': _progress,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'lessonName': serializeParam(
          _lessonName,
          ParamType.String,
        ),
        'video_id': serializeParam(
          _videoId,
          ParamType.String,
        ),
        'course_name': serializeParam(
          _courseName,
          ParamType.String,
        ),
        'course_id': serializeParam(
          _courseId,
          ParamType.String,
        ),
        'lesson_thumbnail': serializeParam(
          _lessonThumbnail,
          ParamType.String,
        ),
        'progress': serializeParam(
          _progress,
          ParamType.double,
        ),
      }.withoutNulls;

  static StartedCourseStruct fromSerializableMap(Map<String, dynamic> data) =>
      StartedCourseStruct(
        lessonName: deserializeParam(
          data['lessonName'],
          ParamType.String,
          false,
        ),
        videoId: deserializeParam(
          data['video_id'],
          ParamType.String,
          false,
        ),
        courseName: deserializeParam(
          data['course_name'],
          ParamType.String,
          false,
        ),
        courseId: deserializeParam(
          data['course_id'],
          ParamType.String,
          false,
        ),
        lessonThumbnail: deserializeParam(
          data['lesson_thumbnail'],
          ParamType.String,
          false,
        ),
        progress: deserializeParam(
          data['progress'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'StartedCourseStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is StartedCourseStruct &&
        lessonName == other.lessonName &&
        videoId == other.videoId &&
        courseName == other.courseName &&
        courseId == other.courseId &&
        lessonThumbnail == other.lessonThumbnail &&
        progress == other.progress;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [lessonName, videoId, courseName, courseId, lessonThumbnail, progress]);
}

StartedCourseStruct createStartedCourseStruct({
  String? lessonName,
  String? videoId,
  String? courseName,
  String? courseId,
  String? lessonThumbnail,
  double? progress,
}) =>
    StartedCourseStruct(
      lessonName: lessonName,
      videoId: videoId,
      courseName: courseName,
      courseId: courseId,
      lessonThumbnail: lessonThumbnail,
      progress: progress,
    );

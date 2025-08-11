import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/lesson_list_element_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'course_detail_widget.dart' show CourseDetailWidget;
import 'package:flutter/material.dart';

class CourseDetailModel extends FlutterFlowModel<CourseDetailWidget> {
  ///  Local state fields for this page.

  List<VideosStruct> lessonsList = [];
  void addToLessonsList(VideosStruct item) => lessonsList.add(item);
  void removeFromLessonsList(VideosStruct item) => lessonsList.remove(item);
  void removeAtIndexFromLessonsList(int index) => lessonsList.removeAt(index);
  void insertAtIndexInLessonsList(int index, VideosStruct item) =>
      lessonsList.insert(index, item);
  void updateLessonsListAtIndex(int index, Function(VideosStruct) updateFn) =>
      lessonsList[index] = updateFn(lessonsList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (playlistDetails)] action in courseDetail widget.
  ApiCallResponse? coursedetail;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Models for lessonListElement dynamic component.
  late FlutterFlowDynamicModels<LessonListElementModel> lessonListElementModels;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {
    lessonListElementModels =
        FlutterFlowDynamicModels(() => LessonListElementModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    lessonListElementModels.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

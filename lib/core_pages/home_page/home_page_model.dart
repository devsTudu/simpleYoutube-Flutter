import '/components/course_item_widget.dart';
import '/components/trend_course_element_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  int streakDay = 0;

  List<String> myCourses = ['Hello World', 'Hello World', 'Hello World'];
  void addToMyCourses(String item) => myCourses.add(item);
  void removeFromMyCourses(String item) => myCourses.remove(item);
  void removeAtIndexFromMyCourses(int index) => myCourses.removeAt(index);
  void insertAtIndexInMyCourses(int index, String item) =>
      myCourses.insert(index, item);
  void updateMyCoursesAtIndex(int index, Function(String) updateFn) =>
      myCourses[index] = updateFn(myCourses[index]);

  List<String> popularCourses = ['Hello World', 'Hello World', 'Hello World'];
  void addToPopularCourses(String item) => popularCourses.add(item);
  void removeFromPopularCourses(String item) => popularCourses.remove(item);
  void removeAtIndexFromPopularCourses(int index) =>
      popularCourses.removeAt(index);
  void insertAtIndexInPopularCourses(int index, String item) =>
      popularCourses.insert(index, item);
  void updatePopularCoursesAtIndex(int index, Function(String) updateFn) =>
      popularCourses[index] = updateFn(popularCourses[index]);

  ///  State fields for stateful widgets in this page.

  // Models for courseItem dynamic component.
  late FlutterFlowDynamicModels<CourseItemModel> courseItemModels;
  // Models for trendCourseElement dynamic component.
  late FlutterFlowDynamicModels<TrendCourseElementModel>
      trendCourseElementModels;

  @override
  void initState(BuildContext context) {
    courseItemModels = FlutterFlowDynamicModels(() => CourseItemModel());
    trendCourseElementModels =
        FlutterFlowDynamicModels(() => TrendCourseElementModel());
  }

  @override
  void dispose() {
    courseItemModels.dispose();
    trendCourseElementModels.dispose();
  }
}

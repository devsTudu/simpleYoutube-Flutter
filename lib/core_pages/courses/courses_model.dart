import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/search_elements_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'courses_widget.dart' show CoursesWidget;
import 'package:flutter/material.dart';

class CoursesModel extends FlutterFlowModel<CoursesWidget> {
  ///  Local state fields for this page.

  List<ItemsStruct> searchResult = [];
  void addToSearchResult(ItemsStruct item) => searchResult.add(item);
  void removeFromSearchResult(ItemsStruct item) => searchResult.remove(item);
  void removeAtIndexFromSearchResult(int index) => searchResult.removeAt(index);
  void insertAtIndexInSearchResult(int index, ItemsStruct item) =>
      searchResult.insert(index, item);
  void updateSearchResultAtIndex(int index, Function(ItemsStruct) updateFn) =>
      searchResult[index] = updateFn(searchResult[index]);

  /// token to add more courses
  String? nextPageToken;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (coursesearch)] action in TextField widget.
  ApiCallResponse? apiResulta6w;
  // Models for searchElements dynamic component.
  late FlutterFlowDynamicModels<SearchElementsModel> searchElementsModels;
  // Stores action output result for [Backend Call - API (coursesearch)] action in Button widget.
  ApiCallResponse? apiResultgbo;

  @override
  void initState(BuildContext context) {
    searchElementsModels =
        FlutterFlowDynamicModels(() => SearchElementsModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    searchElementsModels.dispose();
  }
}

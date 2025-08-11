import '/backend/api_requests/api_calls.dart';
import '/backend/sqlite/sqlite_manager.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/backend/schema/structs/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'trend_course_element_model.dart';
export 'trend_course_element_model.dart';

class TrendCourseElementWidget extends StatefulWidget {
  const TrendCourseElementWidget({
    super.key,
    required this.courseid,
  });

  final String? courseid;

  @override
  State<TrendCourseElementWidget> createState() =>
      _TrendCourseElementWidgetState();
}

class _TrendCourseElementWidgetState extends State<TrendCourseElementWidget>
    with TickerProviderStateMixin {
  late TrendCourseElementModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TrendCourseElementModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.playlistDetails = await SQLiteManager.instance.getPlaylistDetails(
        playlistid: widget.courseid!,
      );
      if (_model.playlistDetails != null &&
          (_model.playlistDetails)!.isNotEmpty) {
        _model.video = await SQLiteManager.instance.getVideosFromPlaylist(
          playlistID: widget.courseid!,
        );
        _model.firstVideoDetails = await SQLiteManager.instance.getVideoDetail(
          videoid: _model.video!.firstOrNull!.videoId.firstOrNull!,
        );
        _model.channelDetailSQL = await SQLiteManager.instance.getChannelDetail(
          channelID: _model.playlistDetails?.firstOrNull?.channelId,
        );
        _model.title = _model.playlistDetails!.firstOrNull!.playlistName;
        _model.description = _model.firstVideoDetails?.firstOrNull?.videoDescr;
        _model.thumbnail = _model.firstVideoDetails!.firstOrNull!.thumbnailUrl;
        safeSetState(() {});
      } else {
        _model.apiResponsePlDetails =
            await YoutubeAPIGroup.playlistDetailsCall.call(
          id: widget.courseid,
        );

        if ((_model.apiResponsePlDetails?.succeeded ?? true)) {
          await SQLiteManager.instance.addPlaylistDetail(
            plid: PlDetailStruct.maybeFromMap(
                    (_model.apiResponsePlDetails?.jsonBody ?? ''))!
                .playlistId,
            chnlid: YoutubeAPIGroup.playlistDetailsCall
                .channelid(
                  (_model.apiResponsePlDetails?.jsonBody ?? ''),
                )!
                .firstOrNull!,
            totvid: PlDetailStruct.maybeFromMap(
                    (_model.apiResponsePlDetails?.jsonBody ?? ''))!
                .videos
                .length,
            playlistname: PlDetailStruct.maybeFromMap(
                    (_model.apiResponsePlDetails?.jsonBody ?? ''))!
                .title,
            lastUpdated: getCurrentTimestamp,
          );
          _model.channelDetails = await YoutubeAPIGroup.channeldetailCall.call(
            id: YoutubeAPIGroup.playlistDetailsCall
                .channelid(
                  (_model.apiResponsePlDetails?.jsonBody ?? ''),
                )
                ?.firstOrNull,
          );

          for (int loop1Index = 0;
              loop1Index <
                  PlDetailStruct.maybeFromMap(
                          (_model.apiResponsePlDetails?.jsonBody ?? ''))!
                      .videos
                      .length;
              loop1Index++) {
            final currentLoop1Item = PlDetailStruct.maybeFromMap(
                    (_model.apiResponsePlDetails?.jsonBody ?? ''))!
                .videos[loop1Index];
            await SQLiteManager.instance.insertVideoInfo(
              thumbnail: currentLoop1Item.thumbnail.standard.url,
              videoid: currentLoop1Item.videoId,
              title: currentLoop1Item.title,
              videodesc: currentLoop1Item.description,
              chanelid: currentLoop1Item.channelId,
            );
            await SQLiteManager.instance.insertVideosToPlaylist(
              plid: widget.courseid!,
              videoid: currentLoop1Item.videoId,
            );
          }
          _model.title = PlDetailStruct.maybeFromMap(
                  (_model.apiResponsePlDetails?.jsonBody ?? ''))!
              .title;
          _model.description = PlDetailStruct.maybeFromMap(
                  (_model.apiResponsePlDetails?.jsonBody ?? ''))
              ?.description;
          _model.thumbnail = PlDetailStruct.maybeFromMap(
                  (_model.apiResponsePlDetails?.jsonBody ?? ''))!
              .videos
              .firstOrNull!
              .thumbnail
              .standard
              .url;
          safeSetState(() {});
        }
      }

      safeSetState(() {});
    });

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });
    setupAnimations(
      animationsMap.values.where((anim) =>
          anim.trigger == AnimationTrigger.onActionTrigger ||
          !anim.applyInitialState),
      this,
    );
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 8.0),
      child: Container(
        width: 230.0,
        height: 260.0,
        constraints: BoxConstraints(
          minWidth: 220.0,
          minHeight: 250.0,
          maxWidth: 300.0,
        ),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          boxShadow: [
            BoxShadow(
              blurRadius: 2.0,
              color: Color(0x520E151B),
              offset: Offset(
                0.0,
                1.0,
              ),
            )
          ],
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Container(
          height: 300.0,
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.0),
                child: Image.network(
                  _model.thumbnail,
                  width: double.infinity,
                  height: 300.0,
                  fit: BoxFit.cover,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 2.0,
                        sigmaY: 2.0,
                      ),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xB2FFFFFF),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(12.0),
                            bottomRight: Radius.circular(12.0),
                            topLeft: Radius.circular(0.0),
                            topRight: Radius.circular(0.0),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _model.title,
                                    style: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.plusJakartaSans(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF0F1113),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 5.0, 0.0, 0.0),
                                child: Text(
                                  valueOrDefault<String>(
                                    _model.description,
                                    'Description here  about the product possibly have an amazing thing here okay.',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .override(
                                        font: GoogleFonts.outfit(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation']!),
    );
  }
}

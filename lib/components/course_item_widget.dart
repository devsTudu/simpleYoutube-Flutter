import '/backend/api_requests/api_calls.dart';
import '/backend/sqlite/sqlite_manager.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/backend/schema/structs/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'course_item_model.dart';
export 'course_item_model.dart';

class CourseItemWidget extends StatefulWidget {
  const CourseItemWidget({
    super.key,
    required this.courseid,
  });

  final String? courseid;

  @override
  State<CourseItemWidget> createState() => _CourseItemWidgetState();
}

class _CourseItemWidgetState extends State<CourseItemWidget>
    with TickerProviderStateMixin {
  late CourseItemModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CourseItemModel());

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
        _model.thumbnail = _model.firstVideoDetails?.firstOrNull?.thumbnailUrl;
        _model.showTitle = _model.playlistDetails!.firstOrNull!.playlistName;
        _model.creator = _model.channelDetailSQL!.firstOrNull!.name;
        _model.progress = 0.5;
        safeSetState(() {});
      } else {
        _model.apiResponsePlDetails =
            await YoutubeAPIGroup.playlistDetailsCall.call(
          id: widget.courseid,
        );

        if ((_model.apiResponsePlDetails?.succeeded ?? true)) {
          await SQLiteManager.instance.addPlaylistDetail(
            plid: widget.courseid!,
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
          _model.thumbnail = PlDetailStruct.maybeFromMap(
                  (_model.apiResponsePlDetails?.jsonBody ?? ''))
              ?.videos
              .firstOrNull
              ?.thumbnail
              .standard
              .url;
          _model.showTitle = PlDetailStruct.maybeFromMap(
                  (_model.apiResponsePlDetails?.jsonBody ?? ''))!
              .title;
          _model.creator = YoutubeAPIGroup.channeldetailCall.title(
            (_model.channelDetails?.jsonBody ?? ''),
          )!;
          _model.progress = 0.5;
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
        height: 250.0,
        constraints: BoxConstraints(
          minWidth: 220.0,
          minHeight: 250.0,
          maxWidth: 300.0,
          maxHeight: 450.0,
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
        child: Align(
          alignment: AlignmentDirectional(-1.0, 0.0),
          child: Padding(
            padding: EdgeInsets.all(12.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: Image.network(
                        valueOrDefault<String>(
                          _model.thumbnail,
                          'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/00f79d75-1056-477a-845a-7017fca55d8a/free-metcon-4-womens-training-shoes-pxHVt9.png',
                        ),
                        width: 200.0,
                        height: 168.4,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.0, -1.0),
                      child: CircularPercentIndicator(
                        percent: valueOrDefault<double>(
                          _model.progress,
                          0.0,
                        ),
                        radius: 20.0,
                        lineWidth: 12.0,
                        animation: false,
                        animateFromLastPercent: true,
                        progressColor: FlutterFlowTheme.of(context).primary,
                        backgroundColor: FlutterFlowTheme.of(context).accent4,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 0.0),
                  child: Text(
                    _model.showTitle,
                    style: FlutterFlowTheme.of(context).labelMedium.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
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
                Text(
                  _model.creator,
                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                        font: GoogleFonts.plusJakartaSans(
                          fontWeight:
                              FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                      ),
                ),
              ],
            ),
          ),
        ),
      ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation']!),
    );
  }
}

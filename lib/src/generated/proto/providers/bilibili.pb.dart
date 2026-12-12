// This is a generated file - do not edit.
//
// Generated from proto/providers/bilibili.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../source_config.pbenum.dart' as $1;
import 'bilibili.pbenum.dart';
import 'common.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'bilibili.pbenum.dart';

/// Parse video URL request
class ParseRequest extends $pb.GeneratedMessage {
  factory ParseRequest({
    $core.String? url,
    $core.String? instanceName,
    $core.bool? shared,
  }) {
    final result = ParseRequest._();
    if (url != null) result.url = url;
    if (instanceName != null) result.instanceName = instanceName;
    if (shared != null) result.shared = shared;
    return result;
  }

  ParseRequest._();

  factory ParseRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ParseRequest()..mergeFromBuffer(data, registry);
  factory ParseRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ParseRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ParseRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ParseRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'url')
    ..aOS(2, _omitFieldNames ? '' : 'instanceName')
    ..aOB(3, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ParseRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ParseRequest copyWith(void Function(ParseRequest) updates) =>
      super.copyWith((message) => updates(message as ParseRequest))
          as ParseRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ParseRequest() / ParseRequest.new instead')
  static ParseRequest create() => ParseRequest._();
  static $pb.GeneratedMessage $_createMessage() => ParseRequest._();
  @$core.override
  ParseRequest createEmptyInstance() => ParseRequest._();
  @$core.pragma('dart2js:noInline')
  static ParseRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ParseRequest>(
          ParseRequest.$_createMessage);
  static ParseRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get url => $_getSZ(0);
  @$pb.TagNumber(1)
  set url($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearUrl() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get instanceName => $_getSZ(1);
  @$pb.TagNumber(2)
  set instanceName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasInstanceName() => $_has(1);
  @$pb.TagNumber(2)
  void clearInstanceName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get shared => $_getBF(2);
  @$pb.TagNumber(3)
  set shared($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasShared() => $_has(2);
  @$pb.TagNumber(3)
  void clearShared() => $_clearField(3);
}

/// Typed candidates that can be submitted directly to the existing add media or
/// create playlist APIs. Exactly one source config is present.
class ParseResponse extends $pb.GeneratedMessage {
  factory ParseResponse({
    $core.String? normalizedUrl,
    $core.Iterable<ParseCandidate>? candidates,
  }) {
    final result = ParseResponse._();
    if (normalizedUrl != null) result.normalizedUrl = normalizedUrl;
    if (candidates != null) result.candidates.addAll(candidates);
    return result;
  }

  ParseResponse._();

  factory ParseResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ParseResponse()..mergeFromBuffer(data, registry);
  factory ParseResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ParseResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ParseResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ParseResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'normalizedUrl')
    ..pPM<ParseCandidate>(2, _omitFieldNames ? '' : 'candidates',
        subBuilder: ParseCandidate.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ParseResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ParseResponse copyWith(void Function(ParseResponse) updates) =>
      super.copyWith((message) => updates(message as ParseResponse))
          as ParseResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ParseResponse() / ParseResponse.new instead')
  static ParseResponse create() => ParseResponse._();
  static $pb.GeneratedMessage $_createMessage() => ParseResponse._();
  @$core.override
  ParseResponse createEmptyInstance() => ParseResponse._();
  @$core.pragma('dart2js:noInline')
  static ParseResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ParseResponse>(
          ParseResponse.$_createMessage);
  static ParseResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get normalizedUrl => $_getSZ(0);
  @$pb.TagNumber(1)
  set normalizedUrl($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNormalizedUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearNormalizedUrl() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<ParseCandidate> get candidates => $_getList(1);
}

class ParseCandidate extends $pb.GeneratedMessage {
  factory ParseCandidate({
    $core.String? title,
    $core.String? description,
    $core.String? cover,
    $core.Iterable<$core.String>? actors,
    $fixnum.Int64? durationSeconds,
    $core.int? partNumber,
    $fixnum.Int64? width,
    $fixnum.Int64? height,
    $0.DiscoveredSource? source,
    PlaylistListIntent? browse,
  }) {
    final result = ParseCandidate._();
    if (title != null) result.title = title;
    if (description != null) result.description = description;
    if (cover != null) result.cover = cover;
    if (actors != null) result.actors.addAll(actors);
    if (durationSeconds != null) result.durationSeconds = durationSeconds;
    if (partNumber != null) result.partNumber = partNumber;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    if (source != null) result.source = source;
    if (browse != null) result.browse = browse;
    return result;
  }

  ParseCandidate._();

  factory ParseCandidate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ParseCandidate()..mergeFromBuffer(data, registry);
  factory ParseCandidate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ParseCandidate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ParseCandidate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ParseCandidate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'title')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOS(3, _omitFieldNames ? '' : 'cover')
    ..pPS(4, _omitFieldNames ? '' : 'actors')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'durationSeconds', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(6, _omitFieldNames ? '' : 'partNumber', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(7, _omitFieldNames ? '' : 'width', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(8, _omitFieldNames ? '' : 'height', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$0.DiscoveredSource>(9, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..aOM<PlaylistListIntent>(10, _omitFieldNames ? '' : 'browse',
        subBuilder: PlaylistListIntent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ParseCandidate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ParseCandidate copyWith(void Function(ParseCandidate) updates) =>
      super.copyWith((message) => updates(message as ParseCandidate))
          as ParseCandidate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ParseCandidate() / ParseCandidate.new instead')
  static ParseCandidate create() => ParseCandidate._();
  static $pb.GeneratedMessage $_createMessage() => ParseCandidate._();
  @$core.override
  ParseCandidate createEmptyInstance() => ParseCandidate._();
  @$core.pragma('dart2js:noInline')
  static ParseCandidate getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ParseCandidate>(
          ParseCandidate.$_createMessage);
  static ParseCandidate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get title => $_getSZ(0);
  @$pb.TagNumber(1)
  set title($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearTitle() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get cover => $_getSZ(2);
  @$pb.TagNumber(3)
  set cover($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCover() => $_has(2);
  @$pb.TagNumber(3)
  void clearCover() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get actors => $_getList(3);

  @$pb.TagNumber(5)
  $fixnum.Int64 get durationSeconds => $_getI64(4);
  @$pb.TagNumber(5)
  set durationSeconds($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDurationSeconds() => $_has(4);
  @$pb.TagNumber(5)
  void clearDurationSeconds() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get partNumber => $_getIZ(5);
  @$pb.TagNumber(6)
  set partNumber($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPartNumber() => $_has(5);
  @$pb.TagNumber(6)
  void clearPartNumber() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get width => $_getI64(6);
  @$pb.TagNumber(7)
  set width($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasWidth() => $_has(6);
  @$pb.TagNumber(7)
  void clearWidth() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get height => $_getI64(7);
  @$pb.TagNumber(8)
  set height($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHeight() => $_has(7);
  @$pb.TagNumber(8)
  void clearHeight() => $_clearField(8);

  @$pb.TagNumber(9)
  $0.DiscoveredSource get source => $_getN(8);
  @$pb.TagNumber(9)
  set source($0.DiscoveredSource value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasSource() => $_has(8);
  @$pb.TagNumber(9)
  void clearSource() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.DiscoveredSource ensureSource() => $_ensure(8);

  @$pb.TagNumber(10)
  PlaylistListIntent get browse => $_getN(9);
  @$pb.TagNumber(10)
  set browse(PlaylistListIntent value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasBrowse() => $_has(9);
  @$pb.TagNumber(10)
  void clearBrowse() => $_clearField(10);
  @$pb.TagNumber(10)
  PlaylistListIntent ensureBrowse() => $_ensure(9);
}

class PlaylistListIntent extends $pb.GeneratedMessage {
  factory PlaylistListIntent({
    PlaylistListMode? mode,
    $core.String? bvid,
    $fixnum.Int64? aid,
    $fixnum.Int64? mid,
    $core.String? keyword,
    $fixnum.Int64? mediaId,
    $fixnum.Int64? seasonId,
    $fixnum.Int64? seriesId,
    $fixnum.Int64? parentAreaId,
    $fixnum.Int64? areaId,
    $1.BilibiliHistoryType? historyType,
    $1.BilibiliPgcTimelineType? timelineType,
    $core.int? beforeDays,
    $core.int? afterDays,
  }) {
    final result = PlaylistListIntent._();
    if (mode != null) result.mode = mode;
    if (bvid != null) result.bvid = bvid;
    if (aid != null) result.aid = aid;
    if (mid != null) result.mid = mid;
    if (keyword != null) result.keyword = keyword;
    if (mediaId != null) result.mediaId = mediaId;
    if (seasonId != null) result.seasonId = seasonId;
    if (seriesId != null) result.seriesId = seriesId;
    if (parentAreaId != null) result.parentAreaId = parentAreaId;
    if (areaId != null) result.areaId = areaId;
    if (historyType != null) result.historyType = historyType;
    if (timelineType != null) result.timelineType = timelineType;
    if (beforeDays != null) result.beforeDays = beforeDays;
    if (afterDays != null) result.afterDays = afterDays;
    return result;
  }

  PlaylistListIntent._();

  factory PlaylistListIntent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlaylistListIntent()..mergeFromBuffer(data, registry);
  factory PlaylistListIntent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlaylistListIntent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PlaylistListIntent',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: PlaylistListIntent.$_createMessage)
    ..aE<PlaylistListMode>(1, _omitFieldNames ? '' : 'mode',
        enumValues: PlaylistListMode.values)
    ..aOS(2, _omitFieldNames ? '' : 'bvid')
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'aid', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(4, _omitFieldNames ? '' : 'mid', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(5, _omitFieldNames ? '' : 'keyword')
    ..a<$fixnum.Int64>(6, _omitFieldNames ? '' : 'mediaId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'seasonId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'seriesId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'parentAreaId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(10, _omitFieldNames ? '' : 'areaId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<$1.BilibiliHistoryType>(11, _omitFieldNames ? '' : 'historyType',
        enumValues: $1.BilibiliHistoryType.values)
    ..aE<$1.BilibiliPgcTimelineType>(12, _omitFieldNames ? '' : 'timelineType',
        enumValues: $1.BilibiliPgcTimelineType.values)
    ..aI(13, _omitFieldNames ? '' : 'beforeDays',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(14, _omitFieldNames ? '' : 'afterDays', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlaylistListIntent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlaylistListIntent copyWith(void Function(PlaylistListIntent) updates) =>
      super.copyWith((message) => updates(message as PlaylistListIntent))
          as PlaylistListIntent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PlaylistListIntent() / PlaylistListIntent.new instead')
  static PlaylistListIntent create() => PlaylistListIntent._();
  static $pb.GeneratedMessage $_createMessage() => PlaylistListIntent._();
  @$core.override
  PlaylistListIntent createEmptyInstance() => PlaylistListIntent._();
  @$core.pragma('dart2js:noInline')
  static PlaylistListIntent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PlaylistListIntent>(
          PlaylistListIntent.$_createMessage);
  static PlaylistListIntent? _defaultInstance;

  @$pb.TagNumber(1)
  PlaylistListMode get mode => $_getN(0);
  @$pb.TagNumber(1)
  set mode(PlaylistListMode value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get bvid => $_getSZ(1);
  @$pb.TagNumber(2)
  set bvid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBvid() => $_has(1);
  @$pb.TagNumber(2)
  void clearBvid() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get aid => $_getI64(2);
  @$pb.TagNumber(3)
  set aid($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAid() => $_has(2);
  @$pb.TagNumber(3)
  void clearAid() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get mid => $_getI64(3);
  @$pb.TagNumber(4)
  set mid($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMid() => $_has(3);
  @$pb.TagNumber(4)
  void clearMid() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get keyword => $_getSZ(4);
  @$pb.TagNumber(5)
  set keyword($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasKeyword() => $_has(4);
  @$pb.TagNumber(5)
  void clearKeyword() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get mediaId => $_getI64(5);
  @$pb.TagNumber(6)
  set mediaId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMediaId() => $_has(5);
  @$pb.TagNumber(6)
  void clearMediaId() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get seasonId => $_getI64(6);
  @$pb.TagNumber(7)
  set seasonId($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSeasonId() => $_has(6);
  @$pb.TagNumber(7)
  void clearSeasonId() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get seriesId => $_getI64(7);
  @$pb.TagNumber(8)
  set seriesId($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSeriesId() => $_has(7);
  @$pb.TagNumber(8)
  void clearSeriesId() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get parentAreaId => $_getI64(8);
  @$pb.TagNumber(9)
  set parentAreaId($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasParentAreaId() => $_has(8);
  @$pb.TagNumber(9)
  void clearParentAreaId() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get areaId => $_getI64(9);
  @$pb.TagNumber(10)
  set areaId($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasAreaId() => $_has(9);
  @$pb.TagNumber(10)
  void clearAreaId() => $_clearField(10);

  @$pb.TagNumber(11)
  $1.BilibiliHistoryType get historyType => $_getN(10);
  @$pb.TagNumber(11)
  set historyType($1.BilibiliHistoryType value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasHistoryType() => $_has(10);
  @$pb.TagNumber(11)
  void clearHistoryType() => $_clearField(11);

  @$pb.TagNumber(12)
  $1.BilibiliPgcTimelineType get timelineType => $_getN(11);
  @$pb.TagNumber(12)
  set timelineType($1.BilibiliPgcTimelineType value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasTimelineType() => $_has(11);
  @$pb.TagNumber(12)
  void clearTimelineType() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get beforeDays => $_getIZ(12);
  @$pb.TagNumber(13)
  set beforeDays($core.int value) => $_setUnsignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasBeforeDays() => $_has(12);
  @$pb.TagNumber(13)
  void clearBeforeDays() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.int get afterDays => $_getIZ(13);
  @$pb.TagNumber(14)
  set afterDays($core.int value) => $_setUnsignedInt32(13, value);
  @$pb.TagNumber(14)
  $core.bool hasAfterDays() => $_has(13);
  @$pb.TagNumber(14)
  void clearAfterDays() => $_clearField(14);
}

class ListPlaylistRequest extends $pb.GeneratedMessage {
  factory ListPlaylistRequest({
    PlaylistListIntent? intent,
    $fixnum.Int64? page,
    $core.int? pageSize,
    $core.String? cursor,
    $core.String? search,
    $core.String? instanceName,
    $core.bool? shared,
  }) {
    final result = ListPlaylistRequest._();
    if (intent != null) result.intent = intent;
    if (page != null) result.page = page;
    if (pageSize != null) result.pageSize = pageSize;
    if (cursor != null) result.cursor = cursor;
    if (search != null) result.search = search;
    if (instanceName != null) result.instanceName = instanceName;
    if (shared != null) result.shared = shared;
    return result;
  }

  ListPlaylistRequest._();

  factory ListPlaylistRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPlaylistRequest()..mergeFromBuffer(data, registry);
  factory ListPlaylistRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPlaylistRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPlaylistRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListPlaylistRequest.$_createMessage)
    ..aOM<PlaylistListIntent>(1, _omitFieldNames ? '' : 'intent',
        subBuilder: PlaylistListIntent.$_createMessage)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'page', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(3, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'cursor')
    ..aOS(5, _omitFieldNames ? '' : 'search')
    ..aOS(6, _omitFieldNames ? '' : 'instanceName')
    ..aOB(7, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPlaylistRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPlaylistRequest copyWith(void Function(ListPlaylistRequest) updates) =>
      super.copyWith((message) => updates(message as ListPlaylistRequest))
          as ListPlaylistRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ListPlaylistRequest() / ListPlaylistRequest.new instead')
  static ListPlaylistRequest create() => ListPlaylistRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListPlaylistRequest._();
  @$core.override
  ListPlaylistRequest createEmptyInstance() => ListPlaylistRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPlaylistRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPlaylistRequest>(
          ListPlaylistRequest.$_createMessage);
  static ListPlaylistRequest? _defaultInstance;

  @$pb.TagNumber(1)
  PlaylistListIntent get intent => $_getN(0);
  @$pb.TagNumber(1)
  set intent(PlaylistListIntent value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasIntent() => $_has(0);
  @$pb.TagNumber(1)
  void clearIntent() => $_clearField(1);
  @$pb.TagNumber(1)
  PlaylistListIntent ensureIntent() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get page => $_getI64(1);
  @$pb.TagNumber(2)
  set page($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPage() => $_has(1);
  @$pb.TagNumber(2)
  void clearPage() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get cursor => $_getSZ(3);
  @$pb.TagNumber(4)
  set cursor($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCursor() => $_has(3);
  @$pb.TagNumber(4)
  void clearCursor() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get search => $_getSZ(4);
  @$pb.TagNumber(5)
  set search($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSearch() => $_has(4);
  @$pb.TagNumber(5)
  void clearSearch() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get instanceName => $_getSZ(5);
  @$pb.TagNumber(6)
  set instanceName($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInstanceName() => $_has(5);
  @$pb.TagNumber(6)
  void clearInstanceName() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get shared => $_getBF(6);
  @$pb.TagNumber(7)
  set shared($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasShared() => $_has(6);
  @$pb.TagNumber(7)
  void clearShared() => $_clearField(7);
}

class PlaylistListItem extends $pb.GeneratedMessage {
  factory PlaylistListItem({
    $core.String? id,
    $core.String? title,
    $core.String? description,
    $core.String? cover,
    $core.bool? isContainer,
    $0.DiscoveredSource? source,
    PlaylistListIntent? browse,
  }) {
    final result = PlaylistListItem._();
    if (id != null) result.id = id;
    if (title != null) result.title = title;
    if (description != null) result.description = description;
    if (cover != null) result.cover = cover;
    if (isContainer != null) result.isContainer = isContainer;
    if (source != null) result.source = source;
    if (browse != null) result.browse = browse;
    return result;
  }

  PlaylistListItem._();

  factory PlaylistListItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlaylistListItem()..mergeFromBuffer(data, registry);
  factory PlaylistListItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlaylistListItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PlaylistListItem',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: PlaylistListItem.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOS(4, _omitFieldNames ? '' : 'cover')
    ..aOB(5, _omitFieldNames ? '' : 'isContainer')
    ..aOM<$0.DiscoveredSource>(6, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..aOM<PlaylistListIntent>(7, _omitFieldNames ? '' : 'browse',
        subBuilder: PlaylistListIntent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlaylistListItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlaylistListItem copyWith(void Function(PlaylistListItem) updates) =>
      super.copyWith((message) => updates(message as PlaylistListItem))
          as PlaylistListItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PlaylistListItem() / PlaylistListItem.new instead')
  static PlaylistListItem create() => PlaylistListItem._();
  static $pb.GeneratedMessage $_createMessage() => PlaylistListItem._();
  @$core.override
  PlaylistListItem createEmptyInstance() => PlaylistListItem._();
  @$core.pragma('dart2js:noInline')
  static PlaylistListItem getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PlaylistListItem>(
          PlaylistListItem.$_createMessage);
  static PlaylistListItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get cover => $_getSZ(3);
  @$pb.TagNumber(4)
  set cover($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCover() => $_has(3);
  @$pb.TagNumber(4)
  void clearCover() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isContainer => $_getBF(4);
  @$pb.TagNumber(5)
  set isContainer($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsContainer() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsContainer() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.DiscoveredSource get source => $_getN(5);
  @$pb.TagNumber(6)
  set source($0.DiscoveredSource value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSource() => $_has(5);
  @$pb.TagNumber(6)
  void clearSource() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.DiscoveredSource ensureSource() => $_ensure(5);

  @$pb.TagNumber(7)
  PlaylistListIntent get browse => $_getN(6);
  @$pb.TagNumber(7)
  set browse(PlaylistListIntent value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasBrowse() => $_has(6);
  @$pb.TagNumber(7)
  void clearBrowse() => $_clearField(7);
  @$pb.TagNumber(7)
  PlaylistListIntent ensureBrowse() => $_ensure(6);
}

class ListPlaylistResponse extends $pb.GeneratedMessage {
  factory ListPlaylistResponse({
    $core.Iterable<PlaylistListItem>? items,
    $core.bool? hasMore,
    $fixnum.Int64? page,
    $core.String? cursor,
    $0.DiscoveredSource? source,
  }) {
    final result = ListPlaylistResponse._();
    if (items != null) result.items.addAll(items);
    if (hasMore != null) result.hasMore = hasMore;
    if (page != null) result.page = page;
    if (cursor != null) result.cursor = cursor;
    if (source != null) result.source = source;
    return result;
  }

  ListPlaylistResponse._();

  factory ListPlaylistResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPlaylistResponse()..mergeFromBuffer(data, registry);
  factory ListPlaylistResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPlaylistResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPlaylistResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListPlaylistResponse.$_createMessage)
    ..pPM<PlaylistListItem>(1, _omitFieldNames ? '' : 'items',
        subBuilder: PlaylistListItem.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'hasMore')
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'page', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'cursor')
    ..aOM<$0.DiscoveredSource>(5, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPlaylistResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPlaylistResponse copyWith(void Function(ListPlaylistResponse) updates) =>
      super.copyWith((message) => updates(message as ListPlaylistResponse))
          as ListPlaylistResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPlaylistResponse() / ListPlaylistResponse.new instead')
  static ListPlaylistResponse create() => ListPlaylistResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListPlaylistResponse._();
  @$core.override
  ListPlaylistResponse createEmptyInstance() => ListPlaylistResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPlaylistResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPlaylistResponse>(
          ListPlaylistResponse.$_createMessage);
  static ListPlaylistResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PlaylistListItem> get items => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get hasMore => $_getBF(1);
  @$pb.TagNumber(2)
  set hasMore($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHasMore() => $_has(1);
  @$pb.TagNumber(2)
  void clearHasMore() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get page => $_getI64(2);
  @$pb.TagNumber(3)
  set page($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPage() => $_has(2);
  @$pb.TagNumber(3)
  void clearPage() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get cursor => $_getSZ(3);
  @$pb.TagNumber(4)
  set cursor($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCursor() => $_has(3);
  @$pb.TagNumber(4)
  void clearCursor() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.DiscoveredSource get source => $_getN(4);
  @$pb.TagNumber(5)
  set source($0.DiscoveredSource value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSource() => $_has(4);
  @$pb.TagNumber(5)
  void clearSource() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.DiscoveredSource ensureSource() => $_ensure(4);
}

/// List the live-area hierarchy used to build a live-area playlist source.
class ListLiveAreasRequest extends $pb.GeneratedMessage {
  factory ListLiveAreasRequest({
    $core.String? instanceName,
    $core.bool? shared,
  }) {
    final result = ListLiveAreasRequest._();
    if (instanceName != null) result.instanceName = instanceName;
    if (shared != null) result.shared = shared;
    return result;
  }

  ListLiveAreasRequest._();

  factory ListLiveAreasRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListLiveAreasRequest()..mergeFromBuffer(data, registry);
  factory ListLiveAreasRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListLiveAreasRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListLiveAreasRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListLiveAreasRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'instanceName')
    ..aOB(2, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListLiveAreasRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListLiveAreasRequest copyWith(void Function(ListLiveAreasRequest) updates) =>
      super.copyWith((message) => updates(message as ListLiveAreasRequest))
          as ListLiveAreasRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListLiveAreasRequest() / ListLiveAreasRequest.new instead')
  static ListLiveAreasRequest create() => ListLiveAreasRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListLiveAreasRequest._();
  @$core.override
  ListLiveAreasRequest createEmptyInstance() => ListLiveAreasRequest._();
  @$core.pragma('dart2js:noInline')
  static ListLiveAreasRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListLiveAreasRequest>(
          ListLiveAreasRequest.$_createMessage);
  static ListLiveAreasRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get instanceName => $_getSZ(0);
  @$pb.TagNumber(1)
  set instanceName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInstanceName() => $_has(0);
  @$pb.TagNumber(1)
  void clearInstanceName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get shared => $_getBF(1);
  @$pb.TagNumber(2)
  set shared($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShared() => $_has(1);
  @$pb.TagNumber(2)
  void clearShared() => $_clearField(2);
}

class LiveArea extends $pb.GeneratedMessage {
  factory LiveArea({
    $fixnum.Int64? id,
    $fixnum.Int64? parentId,
    $core.String? name,
    $core.String? parentName,
    $core.String? picture,
    $core.bool? hot,
    $0.DiscoveredSource? source,
  }) {
    final result = LiveArea._();
    if (id != null) result.id = id;
    if (parentId != null) result.parentId = parentId;
    if (name != null) result.name = name;
    if (parentName != null) result.parentName = parentName;
    if (picture != null) result.picture = picture;
    if (hot != null) result.hot = hot;
    if (source != null) result.source = source;
    return result;
  }

  LiveArea._();

  factory LiveArea.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LiveArea()..mergeFromBuffer(data, registry);
  factory LiveArea.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LiveArea()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LiveArea',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: LiveArea.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'parentId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'parentName')
    ..aOS(5, _omitFieldNames ? '' : 'picture')
    ..aOB(6, _omitFieldNames ? '' : 'hot')
    ..aOM<$0.DiscoveredSource>(7, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LiveArea clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LiveArea copyWith(void Function(LiveArea) updates) =>
      super.copyWith((message) => updates(message as LiveArea)) as LiveArea;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LiveArea() / LiveArea.new instead')
  static LiveArea create() => LiveArea._();
  static $pb.GeneratedMessage $_createMessage() => LiveArea._();
  @$core.override
  LiveArea createEmptyInstance() => LiveArea._();
  @$core.pragma('dart2js:noInline')
  static LiveArea getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LiveArea>(LiveArea.$_createMessage);
  static LiveArea? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get parentId => $_getI64(1);
  @$pb.TagNumber(2)
  set parentId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasParentId() => $_has(1);
  @$pb.TagNumber(2)
  void clearParentId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get parentName => $_getSZ(3);
  @$pb.TagNumber(4)
  set parentName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasParentName() => $_has(3);
  @$pb.TagNumber(4)
  void clearParentName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get picture => $_getSZ(4);
  @$pb.TagNumber(5)
  set picture($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPicture() => $_has(4);
  @$pb.TagNumber(5)
  void clearPicture() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get hot => $_getBF(5);
  @$pb.TagNumber(6)
  set hot($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHot() => $_has(5);
  @$pb.TagNumber(6)
  void clearHot() => $_clearField(6);

  @$pb.TagNumber(7)
  $0.DiscoveredSource get source => $_getN(6);
  @$pb.TagNumber(7)
  set source($0.DiscoveredSource value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasSource() => $_has(6);
  @$pb.TagNumber(7)
  void clearSource() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.DiscoveredSource ensureSource() => $_ensure(6);
}

class ListLiveAreasResponse extends $pb.GeneratedMessage {
  factory ListLiveAreasResponse({
    $core.Iterable<LiveArea>? areas,
  }) {
    final result = ListLiveAreasResponse._();
    if (areas != null) result.areas.addAll(areas);
    return result;
  }

  ListLiveAreasResponse._();

  factory ListLiveAreasResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListLiveAreasResponse()..mergeFromBuffer(data, registry);
  factory ListLiveAreasResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListLiveAreasResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListLiveAreasResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListLiveAreasResponse.$_createMessage)
    ..pPM<LiveArea>(1, _omitFieldNames ? '' : 'areas',
        subBuilder: LiveArea.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListLiveAreasResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListLiveAreasResponse copyWith(
          void Function(ListLiveAreasResponse) updates) =>
      super.copyWith((message) => updates(message as ListLiveAreasResponse))
          as ListLiveAreasResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListLiveAreasResponse() / ListLiveAreasResponse.new instead')
  static ListLiveAreasResponse create() => ListLiveAreasResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListLiveAreasResponse._();
  @$core.override
  ListLiveAreasResponse createEmptyInstance() => ListLiveAreasResponse._();
  @$core.pragma('dart2js:noInline')
  static ListLiveAreasResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListLiveAreasResponse>(
          ListLiveAreasResponse.$_createMessage);
  static ListLiveAreasResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<LiveArea> get areas => $_getList(0);
}

class ListFavoriteFoldersRequest extends $pb.GeneratedMessage {
  factory ListFavoriteFoldersRequest({
    $core.String? instanceName,
    $core.bool? shared,
  }) {
    final result = ListFavoriteFoldersRequest._();
    if (instanceName != null) result.instanceName = instanceName;
    if (shared != null) result.shared = shared;
    return result;
  }

  ListFavoriteFoldersRequest._();

  factory ListFavoriteFoldersRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFavoriteFoldersRequest()..mergeFromBuffer(data, registry);
  factory ListFavoriteFoldersRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFavoriteFoldersRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListFavoriteFoldersRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListFavoriteFoldersRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'instanceName')
    ..aOB(2, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFavoriteFoldersRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFavoriteFoldersRequest copyWith(
          void Function(ListFavoriteFoldersRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListFavoriteFoldersRequest))
          as ListFavoriteFoldersRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListFavoriteFoldersRequest() / ListFavoriteFoldersRequest.new instead')
  static ListFavoriteFoldersRequest create() => ListFavoriteFoldersRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListFavoriteFoldersRequest._();
  @$core.override
  ListFavoriteFoldersRequest createEmptyInstance() =>
      ListFavoriteFoldersRequest._();
  @$core.pragma('dart2js:noInline')
  static ListFavoriteFoldersRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListFavoriteFoldersRequest>(
          ListFavoriteFoldersRequest.$_createMessage);
  static ListFavoriteFoldersRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get instanceName => $_getSZ(0);
  @$pb.TagNumber(1)
  set instanceName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInstanceName() => $_has(0);
  @$pb.TagNumber(1)
  void clearInstanceName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get shared => $_getBF(1);
  @$pb.TagNumber(2)
  set shared($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShared() => $_has(1);
  @$pb.TagNumber(2)
  void clearShared() => $_clearField(2);
}

class FavoriteFolder extends $pb.GeneratedMessage {
  factory FavoriteFolder({
    $fixnum.Int64? mediaId,
    $core.String? title,
    $fixnum.Int64? mediaCount,
    $core.bool? private,
    $core.bool? defaultFolder,
    $0.DiscoveredSource? source,
  }) {
    final result = FavoriteFolder._();
    if (mediaId != null) result.mediaId = mediaId;
    if (title != null) result.title = title;
    if (mediaCount != null) result.mediaCount = mediaCount;
    if (private != null) result.private = private;
    if (defaultFolder != null) result.defaultFolder = defaultFolder;
    if (source != null) result.source = source;
    return result;
  }

  FavoriteFolder._();

  factory FavoriteFolder.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FavoriteFolder()..mergeFromBuffer(data, registry);
  factory FavoriteFolder.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FavoriteFolder()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FavoriteFolder',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: FavoriteFolder.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'mediaId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'mediaCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(4, _omitFieldNames ? '' : 'private')
    ..aOB(5, _omitFieldNames ? '' : 'defaultFolder')
    ..aOM<$0.DiscoveredSource>(6, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FavoriteFolder clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FavoriteFolder copyWith(void Function(FavoriteFolder) updates) =>
      super.copyWith((message) => updates(message as FavoriteFolder))
          as FavoriteFolder;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FavoriteFolder() / FavoriteFolder.new instead')
  static FavoriteFolder create() => FavoriteFolder._();
  static $pb.GeneratedMessage $_createMessage() => FavoriteFolder._();
  @$core.override
  FavoriteFolder createEmptyInstance() => FavoriteFolder._();
  @$core.pragma('dart2js:noInline')
  static FavoriteFolder getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FavoriteFolder>(
          FavoriteFolder.$_createMessage);
  static FavoriteFolder? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get mediaId => $_getI64(0);
  @$pb.TagNumber(1)
  set mediaId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMediaId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMediaId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get mediaCount => $_getI64(2);
  @$pb.TagNumber(3)
  set mediaCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMediaCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearMediaCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get private => $_getBF(3);
  @$pb.TagNumber(4)
  set private($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPrivate() => $_has(3);
  @$pb.TagNumber(4)
  void clearPrivate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get defaultFolder => $_getBF(4);
  @$pb.TagNumber(5)
  set defaultFolder($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDefaultFolder() => $_has(4);
  @$pb.TagNumber(5)
  void clearDefaultFolder() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.DiscoveredSource get source => $_getN(5);
  @$pb.TagNumber(6)
  set source($0.DiscoveredSource value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSource() => $_has(5);
  @$pb.TagNumber(6)
  void clearSource() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.DiscoveredSource ensureSource() => $_ensure(5);
}

class ListFavoriteFoldersResponse extends $pb.GeneratedMessage {
  factory ListFavoriteFoldersResponse({
    $core.Iterable<FavoriteFolder>? folders,
  }) {
    final result = ListFavoriteFoldersResponse._();
    if (folders != null) result.folders.addAll(folders);
    return result;
  }

  ListFavoriteFoldersResponse._();

  factory ListFavoriteFoldersResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFavoriteFoldersResponse()..mergeFromBuffer(data, registry);
  factory ListFavoriteFoldersResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFavoriteFoldersResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListFavoriteFoldersResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListFavoriteFoldersResponse.$_createMessage)
    ..pPM<FavoriteFolder>(1, _omitFieldNames ? '' : 'folders',
        subBuilder: FavoriteFolder.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFavoriteFoldersResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFavoriteFoldersResponse copyWith(
          void Function(ListFavoriteFoldersResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListFavoriteFoldersResponse))
          as ListFavoriteFoldersResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListFavoriteFoldersResponse() / ListFavoriteFoldersResponse.new instead')
  static ListFavoriteFoldersResponse create() =>
      ListFavoriteFoldersResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListFavoriteFoldersResponse._();
  @$core.override
  ListFavoriteFoldersResponse createEmptyInstance() =>
      ListFavoriteFoldersResponse._();
  @$core.pragma('dart2js:noInline')
  static ListFavoriteFoldersResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListFavoriteFoldersResponse>(
          ListFavoriteFoldersResponse.$_createMessage);
  static ListFavoriteFoldersResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<FavoriteFolder> get folders => $_getList(0);
}

class ListFollowedPgcRequest extends $pb.GeneratedMessage {
  factory ListFollowedPgcRequest({
    $core.String? instanceName,
    PgcFollowType? type,
    $fixnum.Int64? page,
    $core.int? pageSize,
    $core.bool? shared,
  }) {
    final result = ListFollowedPgcRequest._();
    if (instanceName != null) result.instanceName = instanceName;
    if (type != null) result.type = type;
    if (page != null) result.page = page;
    if (pageSize != null) result.pageSize = pageSize;
    if (shared != null) result.shared = shared;
    return result;
  }

  ListFollowedPgcRequest._();

  factory ListFollowedPgcRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFollowedPgcRequest()..mergeFromBuffer(data, registry);
  factory ListFollowedPgcRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFollowedPgcRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListFollowedPgcRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListFollowedPgcRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'instanceName')
    ..aE<PgcFollowType>(2, _omitFieldNames ? '' : 'type',
        enumValues: PgcFollowType.values)
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'page', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(4, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..aOB(5, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFollowedPgcRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFollowedPgcRequest copyWith(
          void Function(ListFollowedPgcRequest) updates) =>
      super.copyWith((message) => updates(message as ListFollowedPgcRequest))
          as ListFollowedPgcRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListFollowedPgcRequest() / ListFollowedPgcRequest.new instead')
  static ListFollowedPgcRequest create() => ListFollowedPgcRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListFollowedPgcRequest._();
  @$core.override
  ListFollowedPgcRequest createEmptyInstance() => ListFollowedPgcRequest._();
  @$core.pragma('dart2js:noInline')
  static ListFollowedPgcRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListFollowedPgcRequest>(
          ListFollowedPgcRequest.$_createMessage);
  static ListFollowedPgcRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get instanceName => $_getSZ(0);
  @$pb.TagNumber(1)
  set instanceName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInstanceName() => $_has(0);
  @$pb.TagNumber(1)
  void clearInstanceName() => $_clearField(1);

  @$pb.TagNumber(2)
  PgcFollowType get type => $_getN(1);
  @$pb.TagNumber(2)
  set type(PgcFollowType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get page => $_getI64(2);
  @$pb.TagNumber(3)
  set page($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPage() => $_has(2);
  @$pb.TagNumber(3)
  void clearPage() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get pageSize => $_getIZ(3);
  @$pb.TagNumber(4)
  set pageSize($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageSize() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageSize() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get shared => $_getBF(4);
  @$pb.TagNumber(5)
  set shared($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasShared() => $_has(4);
  @$pb.TagNumber(5)
  void clearShared() => $_clearField(5);
}

class FollowedPgcSeason extends $pb.GeneratedMessage {
  factory FollowedPgcSeason({
    $fixnum.Int64? seasonId,
    $core.String? title,
    $core.String? cover,
    $core.String? description,
    $core.String? latestEpisode,
    $0.DiscoveredSource? source,
  }) {
    final result = FollowedPgcSeason._();
    if (seasonId != null) result.seasonId = seasonId;
    if (title != null) result.title = title;
    if (cover != null) result.cover = cover;
    if (description != null) result.description = description;
    if (latestEpisode != null) result.latestEpisode = latestEpisode;
    if (source != null) result.source = source;
    return result;
  }

  FollowedPgcSeason._();

  factory FollowedPgcSeason.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FollowedPgcSeason()..mergeFromBuffer(data, registry);
  factory FollowedPgcSeason.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FollowedPgcSeason()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FollowedPgcSeason',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: FollowedPgcSeason.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'seasonId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'cover')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aOS(5, _omitFieldNames ? '' : 'latestEpisode')
    ..aOM<$0.DiscoveredSource>(6, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FollowedPgcSeason clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FollowedPgcSeason copyWith(void Function(FollowedPgcSeason) updates) =>
      super.copyWith((message) => updates(message as FollowedPgcSeason))
          as FollowedPgcSeason;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FollowedPgcSeason() / FollowedPgcSeason.new instead')
  static FollowedPgcSeason create() => FollowedPgcSeason._();
  static $pb.GeneratedMessage $_createMessage() => FollowedPgcSeason._();
  @$core.override
  FollowedPgcSeason createEmptyInstance() => FollowedPgcSeason._();
  @$core.pragma('dart2js:noInline')
  static FollowedPgcSeason getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FollowedPgcSeason>(
          FollowedPgcSeason.$_createMessage);
  static FollowedPgcSeason? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get seasonId => $_getI64(0);
  @$pb.TagNumber(1)
  set seasonId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSeasonId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSeasonId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get cover => $_getSZ(2);
  @$pb.TagNumber(3)
  set cover($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCover() => $_has(2);
  @$pb.TagNumber(3)
  void clearCover() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get latestEpisode => $_getSZ(4);
  @$pb.TagNumber(5)
  set latestEpisode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLatestEpisode() => $_has(4);
  @$pb.TagNumber(5)
  void clearLatestEpisode() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.DiscoveredSource get source => $_getN(5);
  @$pb.TagNumber(6)
  set source($0.DiscoveredSource value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSource() => $_has(5);
  @$pb.TagNumber(6)
  void clearSource() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.DiscoveredSource ensureSource() => $_ensure(5);
}

class ListFollowedPgcResponse extends $pb.GeneratedMessage {
  factory ListFollowedPgcResponse({
    $core.Iterable<FollowedPgcSeason>? seasons,
    $fixnum.Int64? total,
    $core.bool? hasMore,
  }) {
    final result = ListFollowedPgcResponse._();
    if (seasons != null) result.seasons.addAll(seasons);
    if (total != null) result.total = total;
    if (hasMore != null) result.hasMore = hasMore;
    return result;
  }

  ListFollowedPgcResponse._();

  factory ListFollowedPgcResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFollowedPgcResponse()..mergeFromBuffer(data, registry);
  factory ListFollowedPgcResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListFollowedPgcResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListFollowedPgcResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListFollowedPgcResponse.$_createMessage)
    ..pPM<FollowedPgcSeason>(1, _omitFieldNames ? '' : 'seasons',
        subBuilder: FollowedPgcSeason.$_createMessage)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'total', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(3, _omitFieldNames ? '' : 'hasMore')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFollowedPgcResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFollowedPgcResponse copyWith(
          void Function(ListFollowedPgcResponse) updates) =>
      super.copyWith((message) => updates(message as ListFollowedPgcResponse))
          as ListFollowedPgcResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListFollowedPgcResponse() / ListFollowedPgcResponse.new instead')
  static ListFollowedPgcResponse create() => ListFollowedPgcResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListFollowedPgcResponse._();
  @$core.override
  ListFollowedPgcResponse createEmptyInstance() => ListFollowedPgcResponse._();
  @$core.pragma('dart2js:noInline')
  static ListFollowedPgcResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListFollowedPgcResponse>(
          ListFollowedPgcResponse.$_createMessage);
  static ListFollowedPgcResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<FollowedPgcSeason> get seasons => $_getList(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get total => $_getI64(1);
  @$pb.TagNumber(2)
  set total($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotal() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotal() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get hasMore => $_getBF(2);
  @$pb.TagNumber(3)
  set hasMore($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasMore() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasMore() => $_clearField(3);
}

class ListHistoryRequest extends $pb.GeneratedMessage {
  factory ListHistoryRequest({
    $1.BilibiliHistoryType? type,
    $core.String? cursor,
    $core.int? pageSize,
    $core.String? instanceName,
    $core.bool? shared,
  }) {
    final result = ListHistoryRequest._();
    if (type != null) result.type = type;
    if (cursor != null) result.cursor = cursor;
    if (pageSize != null) result.pageSize = pageSize;
    if (instanceName != null) result.instanceName = instanceName;
    if (shared != null) result.shared = shared;
    return result;
  }

  ListHistoryRequest._();

  factory ListHistoryRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHistoryRequest()..mergeFromBuffer(data, registry);
  factory ListHistoryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHistoryRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListHistoryRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListHistoryRequest.$_createMessage)
    ..aE<$1.BilibiliHistoryType>(1, _omitFieldNames ? '' : 'type',
        enumValues: $1.BilibiliHistoryType.values)
    ..aOS(2, _omitFieldNames ? '' : 'cursor')
    ..aI(3, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'instanceName')
    ..aOB(5, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHistoryRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHistoryRequest copyWith(void Function(ListHistoryRequest) updates) =>
      super.copyWith((message) => updates(message as ListHistoryRequest))
          as ListHistoryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListHistoryRequest() / ListHistoryRequest.new instead')
  static ListHistoryRequest create() => ListHistoryRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListHistoryRequest._();
  @$core.override
  ListHistoryRequest createEmptyInstance() => ListHistoryRequest._();
  @$core.pragma('dart2js:noInline')
  static ListHistoryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListHistoryRequest>(
          ListHistoryRequest.$_createMessage);
  static ListHistoryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $1.BilibiliHistoryType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type($1.BilibiliHistoryType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cursor => $_getSZ(1);
  @$pb.TagNumber(2)
  set cursor($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCursor() => $_has(1);
  @$pb.TagNumber(2)
  void clearCursor() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get instanceName => $_getSZ(3);
  @$pb.TagNumber(4)
  set instanceName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInstanceName() => $_has(3);
  @$pb.TagNumber(4)
  void clearInstanceName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get shared => $_getBF(4);
  @$pb.TagNumber(5)
  set shared($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasShared() => $_has(4);
  @$pb.TagNumber(5)
  void clearShared() => $_clearField(5);
}

class HistoryItem extends $pb.GeneratedMessage {
  factory HistoryItem({
    $core.String? title,
    $core.String? subtitle,
    $core.String? cover,
    $core.String? author,
    $fixnum.Int64? viewedAt,
    $fixnum.Int64? progressSeconds,
    $fixnum.Int64? durationSeconds,
    $0.DiscoveredSource? source,
  }) {
    final result = HistoryItem._();
    if (title != null) result.title = title;
    if (subtitle != null) result.subtitle = subtitle;
    if (cover != null) result.cover = cover;
    if (author != null) result.author = author;
    if (viewedAt != null) result.viewedAt = viewedAt;
    if (progressSeconds != null) result.progressSeconds = progressSeconds;
    if (durationSeconds != null) result.durationSeconds = durationSeconds;
    if (source != null) result.source = source;
    return result;
  }

  HistoryItem._();

  factory HistoryItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryItem()..mergeFromBuffer(data, registry);
  factory HistoryItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistoryItem',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: HistoryItem.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'title')
    ..aOS(2, _omitFieldNames ? '' : 'subtitle')
    ..aOS(3, _omitFieldNames ? '' : 'cover')
    ..aOS(4, _omitFieldNames ? '' : 'author')
    ..aInt64(5, _omitFieldNames ? '' : 'viewedAt')
    ..aInt64(6, _omitFieldNames ? '' : 'progressSeconds')
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'durationSeconds', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$0.DiscoveredSource>(8, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryItem copyWith(void Function(HistoryItem) updates) =>
      super.copyWith((message) => updates(message as HistoryItem))
          as HistoryItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistoryItem() / HistoryItem.new instead')
  static HistoryItem create() => HistoryItem._();
  static $pb.GeneratedMessage $_createMessage() => HistoryItem._();
  @$core.override
  HistoryItem createEmptyInstance() => HistoryItem._();
  @$core.pragma('dart2js:noInline')
  static HistoryItem getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistoryItem>(
          HistoryItem.$_createMessage);
  static HistoryItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get title => $_getSZ(0);
  @$pb.TagNumber(1)
  set title($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearTitle() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get subtitle => $_getSZ(1);
  @$pb.TagNumber(2)
  set subtitle($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSubtitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearSubtitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get cover => $_getSZ(2);
  @$pb.TagNumber(3)
  set cover($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCover() => $_has(2);
  @$pb.TagNumber(3)
  void clearCover() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get author => $_getSZ(3);
  @$pb.TagNumber(4)
  set author($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAuthor() => $_has(3);
  @$pb.TagNumber(4)
  void clearAuthor() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get viewedAt => $_getI64(4);
  @$pb.TagNumber(5)
  set viewedAt($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasViewedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearViewedAt() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get progressSeconds => $_getI64(5);
  @$pb.TagNumber(6)
  set progressSeconds($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasProgressSeconds() => $_has(5);
  @$pb.TagNumber(6)
  void clearProgressSeconds() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get durationSeconds => $_getI64(6);
  @$pb.TagNumber(7)
  set durationSeconds($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDurationSeconds() => $_has(6);
  @$pb.TagNumber(7)
  void clearDurationSeconds() => $_clearField(7);

  @$pb.TagNumber(8)
  $0.DiscoveredSource get source => $_getN(7);
  @$pb.TagNumber(8)
  set source($0.DiscoveredSource value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasSource() => $_has(7);
  @$pb.TagNumber(8)
  void clearSource() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.DiscoveredSource ensureSource() => $_ensure(7);
}

class ListHistoryResponse extends $pb.GeneratedMessage {
  factory ListHistoryResponse({
    $core.Iterable<HistoryItem>? items,
    $core.String? cursor,
    $core.bool? hasMore,
    $0.DiscoveredSource? source,
  }) {
    final result = ListHistoryResponse._();
    if (items != null) result.items.addAll(items);
    if (cursor != null) result.cursor = cursor;
    if (hasMore != null) result.hasMore = hasMore;
    if (source != null) result.source = source;
    return result;
  }

  ListHistoryResponse._();

  factory ListHistoryResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHistoryResponse()..mergeFromBuffer(data, registry);
  factory ListHistoryResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListHistoryResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListHistoryResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListHistoryResponse.$_createMessage)
    ..pPM<HistoryItem>(1, _omitFieldNames ? '' : 'items',
        subBuilder: HistoryItem.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'cursor')
    ..aOB(3, _omitFieldNames ? '' : 'hasMore')
    ..aOM<$0.DiscoveredSource>(4, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHistoryResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHistoryResponse copyWith(void Function(ListHistoryResponse) updates) =>
      super.copyWith((message) => updates(message as ListHistoryResponse))
          as ListHistoryResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ListHistoryResponse() / ListHistoryResponse.new instead')
  static ListHistoryResponse create() => ListHistoryResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListHistoryResponse._();
  @$core.override
  ListHistoryResponse createEmptyInstance() => ListHistoryResponse._();
  @$core.pragma('dart2js:noInline')
  static ListHistoryResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListHistoryResponse>(
          ListHistoryResponse.$_createMessage);
  static ListHistoryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<HistoryItem> get items => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get cursor => $_getSZ(1);
  @$pb.TagNumber(2)
  set cursor($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCursor() => $_has(1);
  @$pb.TagNumber(2)
  void clearCursor() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get hasMore => $_getBF(2);
  @$pb.TagNumber(3)
  set hasMore($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasMore() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasMore() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.DiscoveredSource get source => $_getN(3);
  @$pb.TagNumber(4)
  set source($0.DiscoveredSource value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSource() => $_has(3);
  @$pb.TagNumber(4)
  void clearSource() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.DiscoveredSource ensureSource() => $_ensure(3);
}

class ListPgcTimelineRequest extends $pb.GeneratedMessage {
  factory ListPgcTimelineRequest({
    $1.BilibiliPgcTimelineType? type,
    $core.int? beforeDays,
    $core.int? afterDays,
    $core.String? instanceName,
    $core.bool? shared,
  }) {
    final result = ListPgcTimelineRequest._();
    if (type != null) result.type = type;
    if (beforeDays != null) result.beforeDays = beforeDays;
    if (afterDays != null) result.afterDays = afterDays;
    if (instanceName != null) result.instanceName = instanceName;
    if (shared != null) result.shared = shared;
    return result;
  }

  ListPgcTimelineRequest._();

  factory ListPgcTimelineRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPgcTimelineRequest()..mergeFromBuffer(data, registry);
  factory ListPgcTimelineRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPgcTimelineRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPgcTimelineRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListPgcTimelineRequest.$_createMessage)
    ..aE<$1.BilibiliPgcTimelineType>(1, _omitFieldNames ? '' : 'type',
        enumValues: $1.BilibiliPgcTimelineType.values)
    ..aI(2, _omitFieldNames ? '' : 'beforeDays', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'afterDays', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'instanceName')
    ..aOB(5, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPgcTimelineRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPgcTimelineRequest copyWith(
          void Function(ListPgcTimelineRequest) updates) =>
      super.copyWith((message) => updates(message as ListPgcTimelineRequest))
          as ListPgcTimelineRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPgcTimelineRequest() / ListPgcTimelineRequest.new instead')
  static ListPgcTimelineRequest create() => ListPgcTimelineRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListPgcTimelineRequest._();
  @$core.override
  ListPgcTimelineRequest createEmptyInstance() => ListPgcTimelineRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPgcTimelineRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPgcTimelineRequest>(
          ListPgcTimelineRequest.$_createMessage);
  static ListPgcTimelineRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $1.BilibiliPgcTimelineType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type($1.BilibiliPgcTimelineType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get beforeDays => $_getIZ(1);
  @$pb.TagNumber(2)
  set beforeDays($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBeforeDays() => $_has(1);
  @$pb.TagNumber(2)
  void clearBeforeDays() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get afterDays => $_getIZ(2);
  @$pb.TagNumber(3)
  set afterDays($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAfterDays() => $_has(2);
  @$pb.TagNumber(3)
  void clearAfterDays() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get instanceName => $_getSZ(3);
  @$pb.TagNumber(4)
  set instanceName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInstanceName() => $_has(3);
  @$pb.TagNumber(4)
  void clearInstanceName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get shared => $_getBF(4);
  @$pb.TagNumber(5)
  set shared($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasShared() => $_has(4);
  @$pb.TagNumber(5)
  void clearShared() => $_clearField(5);
}

class PgcTimelineItem extends $pb.GeneratedMessage {
  factory PgcTimelineItem({
    $fixnum.Int64? episodeId,
    $fixnum.Int64? seasonId,
    $core.String? title,
    $core.String? episodeTitle,
    $core.String? cover,
    $core.String? episodeCover,
    $fixnum.Int64? publishAt,
    $core.bool? published,
    $core.String? date,
    $core.int? dayOfWeek,
    $core.bool? delayed,
    $core.String? delayReason,
    $0.DiscoveredSource? source,
  }) {
    final result = PgcTimelineItem._();
    if (episodeId != null) result.episodeId = episodeId;
    if (seasonId != null) result.seasonId = seasonId;
    if (title != null) result.title = title;
    if (episodeTitle != null) result.episodeTitle = episodeTitle;
    if (cover != null) result.cover = cover;
    if (episodeCover != null) result.episodeCover = episodeCover;
    if (publishAt != null) result.publishAt = publishAt;
    if (published != null) result.published = published;
    if (date != null) result.date = date;
    if (dayOfWeek != null) result.dayOfWeek = dayOfWeek;
    if (delayed != null) result.delayed = delayed;
    if (delayReason != null) result.delayReason = delayReason;
    if (source != null) result.source = source;
    return result;
  }

  PgcTimelineItem._();

  factory PgcTimelineItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PgcTimelineItem()..mergeFromBuffer(data, registry);
  factory PgcTimelineItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PgcTimelineItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PgcTimelineItem',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: PgcTimelineItem.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'episodeId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'seasonId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'episodeTitle')
    ..aOS(5, _omitFieldNames ? '' : 'cover')
    ..aOS(6, _omitFieldNames ? '' : 'episodeCover')
    ..aInt64(7, _omitFieldNames ? '' : 'publishAt')
    ..aOB(8, _omitFieldNames ? '' : 'published')
    ..aOS(9, _omitFieldNames ? '' : 'date')
    ..aI(10, _omitFieldNames ? '' : 'dayOfWeek', fieldType: $pb.PbFieldType.OU3)
    ..aOB(11, _omitFieldNames ? '' : 'delayed')
    ..aOS(12, _omitFieldNames ? '' : 'delayReason')
    ..aOM<$0.DiscoveredSource>(13, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PgcTimelineItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PgcTimelineItem copyWith(void Function(PgcTimelineItem) updates) =>
      super.copyWith((message) => updates(message as PgcTimelineItem))
          as PgcTimelineItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PgcTimelineItem() / PgcTimelineItem.new instead')
  static PgcTimelineItem create() => PgcTimelineItem._();
  static $pb.GeneratedMessage $_createMessage() => PgcTimelineItem._();
  @$core.override
  PgcTimelineItem createEmptyInstance() => PgcTimelineItem._();
  @$core.pragma('dart2js:noInline')
  static PgcTimelineItem getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PgcTimelineItem>(
          PgcTimelineItem.$_createMessage);
  static PgcTimelineItem? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get episodeId => $_getI64(0);
  @$pb.TagNumber(1)
  set episodeId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEpisodeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEpisodeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get seasonId => $_getI64(1);
  @$pb.TagNumber(2)
  set seasonId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSeasonId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSeasonId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get episodeTitle => $_getSZ(3);
  @$pb.TagNumber(4)
  set episodeTitle($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEpisodeTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearEpisodeTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get cover => $_getSZ(4);
  @$pb.TagNumber(5)
  set cover($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCover() => $_has(4);
  @$pb.TagNumber(5)
  void clearCover() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get episodeCover => $_getSZ(5);
  @$pb.TagNumber(6)
  set episodeCover($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEpisodeCover() => $_has(5);
  @$pb.TagNumber(6)
  void clearEpisodeCover() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get publishAt => $_getI64(6);
  @$pb.TagNumber(7)
  set publishAt($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPublishAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearPublishAt() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get published => $_getBF(7);
  @$pb.TagNumber(8)
  set published($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPublished() => $_has(7);
  @$pb.TagNumber(8)
  void clearPublished() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get date => $_getSZ(8);
  @$pb.TagNumber(9)
  set date($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDate() => $_has(8);
  @$pb.TagNumber(9)
  void clearDate() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get dayOfWeek => $_getIZ(9);
  @$pb.TagNumber(10)
  set dayOfWeek($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasDayOfWeek() => $_has(9);
  @$pb.TagNumber(10)
  void clearDayOfWeek() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get delayed => $_getBF(10);
  @$pb.TagNumber(11)
  set delayed($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasDelayed() => $_has(10);
  @$pb.TagNumber(11)
  void clearDelayed() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get delayReason => $_getSZ(11);
  @$pb.TagNumber(12)
  set delayReason($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDelayReason() => $_has(11);
  @$pb.TagNumber(12)
  void clearDelayReason() => $_clearField(12);

  @$pb.TagNumber(13)
  $0.DiscoveredSource get source => $_getN(12);
  @$pb.TagNumber(13)
  set source($0.DiscoveredSource value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasSource() => $_has(12);
  @$pb.TagNumber(13)
  void clearSource() => $_clearField(13);
  @$pb.TagNumber(13)
  $0.DiscoveredSource ensureSource() => $_ensure(12);
}

class ListPgcTimelineResponse extends $pb.GeneratedMessage {
  factory ListPgcTimelineResponse({
    $core.Iterable<PgcTimelineItem>? items,
    $0.DiscoveredSource? source,
  }) {
    final result = ListPgcTimelineResponse._();
    if (items != null) result.items.addAll(items);
    if (source != null) result.source = source;
    return result;
  }

  ListPgcTimelineResponse._();

  factory ListPgcTimelineResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPgcTimelineResponse()..mergeFromBuffer(data, registry);
  factory ListPgcTimelineResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPgcTimelineResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPgcTimelineResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListPgcTimelineResponse.$_createMessage)
    ..pPM<PgcTimelineItem>(1, _omitFieldNames ? '' : 'items',
        subBuilder: PgcTimelineItem.$_createMessage)
    ..aOM<$0.DiscoveredSource>(2, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPgcTimelineResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPgcTimelineResponse copyWith(
          void Function(ListPgcTimelineResponse) updates) =>
      super.copyWith((message) => updates(message as ListPgcTimelineResponse))
          as ListPgcTimelineResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPgcTimelineResponse() / ListPgcTimelineResponse.new instead')
  static ListPgcTimelineResponse create() => ListPgcTimelineResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListPgcTimelineResponse._();
  @$core.override
  ListPgcTimelineResponse createEmptyInstance() => ListPgcTimelineResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPgcTimelineResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPgcTimelineResponse>(
          ListPgcTimelineResponse.$_createMessage);
  static ListPgcTimelineResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PgcTimelineItem> get items => $_getList(0);

  @$pb.TagNumber(2)
  $0.DiscoveredSource get source => $_getN(1);
  @$pb.TagNumber(2)
  set source($0.DiscoveredSource value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSource() => $_has(1);
  @$pb.TagNumber(2)
  void clearSource() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.DiscoveredSource ensureSource() => $_ensure(1);
}

class ListPgcSeasonsRequest extends $pb.GeneratedMessage {
  factory ListPgcSeasonsRequest({
    PgcSeasonType? type,
    $fixnum.Int64? page,
    $core.int? pageSize,
    PgcSeasonOrder? order,
    $core.bool? ascending,
    $core.bool? finished,
    $core.String? area,
    $core.String? year,
    $fixnum.Int64? styleId,
    $core.String? instanceName,
    $core.bool? shared,
  }) {
    final result = ListPgcSeasonsRequest._();
    if (type != null) result.type = type;
    if (page != null) result.page = page;
    if (pageSize != null) result.pageSize = pageSize;
    if (order != null) result.order = order;
    if (ascending != null) result.ascending = ascending;
    if (finished != null) result.finished = finished;
    if (area != null) result.area = area;
    if (year != null) result.year = year;
    if (styleId != null) result.styleId = styleId;
    if (instanceName != null) result.instanceName = instanceName;
    if (shared != null) result.shared = shared;
    return result;
  }

  ListPgcSeasonsRequest._();

  factory ListPgcSeasonsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPgcSeasonsRequest()..mergeFromBuffer(data, registry);
  factory ListPgcSeasonsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPgcSeasonsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPgcSeasonsRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListPgcSeasonsRequest.$_createMessage)
    ..aE<PgcSeasonType>(1, _omitFieldNames ? '' : 'type',
        enumValues: PgcSeasonType.values)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'page', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(3, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..aE<PgcSeasonOrder>(4, _omitFieldNames ? '' : 'order',
        enumValues: PgcSeasonOrder.values)
    ..aOB(5, _omitFieldNames ? '' : 'ascending')
    ..aOB(6, _omitFieldNames ? '' : 'finished')
    ..aOS(7, _omitFieldNames ? '' : 'area')
    ..aOS(8, _omitFieldNames ? '' : 'year')
    ..a<$fixnum.Int64>(9, _omitFieldNames ? '' : 'styleId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(10, _omitFieldNames ? '' : 'instanceName')
    ..aOB(11, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPgcSeasonsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPgcSeasonsRequest copyWith(
          void Function(ListPgcSeasonsRequest) updates) =>
      super.copyWith((message) => updates(message as ListPgcSeasonsRequest))
          as ListPgcSeasonsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPgcSeasonsRequest() / ListPgcSeasonsRequest.new instead')
  static ListPgcSeasonsRequest create() => ListPgcSeasonsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListPgcSeasonsRequest._();
  @$core.override
  ListPgcSeasonsRequest createEmptyInstance() => ListPgcSeasonsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListPgcSeasonsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPgcSeasonsRequest>(
          ListPgcSeasonsRequest.$_createMessage);
  static ListPgcSeasonsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  PgcSeasonType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(PgcSeasonType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get page => $_getI64(1);
  @$pb.TagNumber(2)
  set page($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPage() => $_has(1);
  @$pb.TagNumber(2)
  void clearPage() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  @$pb.TagNumber(4)
  PgcSeasonOrder get order => $_getN(3);
  @$pb.TagNumber(4)
  set order(PgcSeasonOrder value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasOrder() => $_has(3);
  @$pb.TagNumber(4)
  void clearOrder() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get ascending => $_getBF(4);
  @$pb.TagNumber(5)
  set ascending($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAscending() => $_has(4);
  @$pb.TagNumber(5)
  void clearAscending() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get finished => $_getBF(5);
  @$pb.TagNumber(6)
  set finished($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFinished() => $_has(5);
  @$pb.TagNumber(6)
  void clearFinished() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get area => $_getSZ(6);
  @$pb.TagNumber(7)
  set area($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasArea() => $_has(6);
  @$pb.TagNumber(7)
  void clearArea() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get year => $_getSZ(7);
  @$pb.TagNumber(8)
  set year($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasYear() => $_has(7);
  @$pb.TagNumber(8)
  void clearYear() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get styleId => $_getI64(8);
  @$pb.TagNumber(9)
  set styleId($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStyleId() => $_has(8);
  @$pb.TagNumber(9)
  void clearStyleId() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get instanceName => $_getSZ(9);
  @$pb.TagNumber(10)
  set instanceName($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasInstanceName() => $_has(9);
  @$pb.TagNumber(10)
  void clearInstanceName() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get shared => $_getBF(10);
  @$pb.TagNumber(11)
  set shared($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasShared() => $_has(10);
  @$pb.TagNumber(11)
  void clearShared() => $_clearField(11);
}

class PgcSeason extends $pb.GeneratedMessage {
  factory PgcSeason({
    $fixnum.Int64? seasonId,
    $fixnum.Int64? mediaId,
    $fixnum.Int64? firstEpisodeId,
    $core.String? title,
    $core.String? subtitle,
    $core.String? cover,
    $core.String? firstEpisodeCover,
    $core.String? badge,
    $core.String? progress,
    $core.String? score,
    $core.bool? finished,
    PgcSeasonType? type,
    $0.DiscoveredSource? source,
  }) {
    final result = PgcSeason._();
    if (seasonId != null) result.seasonId = seasonId;
    if (mediaId != null) result.mediaId = mediaId;
    if (firstEpisodeId != null) result.firstEpisodeId = firstEpisodeId;
    if (title != null) result.title = title;
    if (subtitle != null) result.subtitle = subtitle;
    if (cover != null) result.cover = cover;
    if (firstEpisodeCover != null) result.firstEpisodeCover = firstEpisodeCover;
    if (badge != null) result.badge = badge;
    if (progress != null) result.progress = progress;
    if (score != null) result.score = score;
    if (finished != null) result.finished = finished;
    if (type != null) result.type = type;
    if (source != null) result.source = source;
    return result;
  }

  PgcSeason._();

  factory PgcSeason.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PgcSeason()..mergeFromBuffer(data, registry);
  factory PgcSeason.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PgcSeason()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PgcSeason',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: PgcSeason.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'seasonId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'mediaId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'firstEpisodeId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'subtitle')
    ..aOS(6, _omitFieldNames ? '' : 'cover')
    ..aOS(7, _omitFieldNames ? '' : 'firstEpisodeCover')
    ..aOS(8, _omitFieldNames ? '' : 'badge')
    ..aOS(9, _omitFieldNames ? '' : 'progress')
    ..aOS(10, _omitFieldNames ? '' : 'score')
    ..aOB(11, _omitFieldNames ? '' : 'finished')
    ..aE<PgcSeasonType>(12, _omitFieldNames ? '' : 'type',
        enumValues: PgcSeasonType.values)
    ..aOM<$0.DiscoveredSource>(13, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PgcSeason clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PgcSeason copyWith(void Function(PgcSeason) updates) =>
      super.copyWith((message) => updates(message as PgcSeason)) as PgcSeason;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PgcSeason() / PgcSeason.new instead')
  static PgcSeason create() => PgcSeason._();
  static $pb.GeneratedMessage $_createMessage() => PgcSeason._();
  @$core.override
  PgcSeason createEmptyInstance() => PgcSeason._();
  @$core.pragma('dart2js:noInline')
  static PgcSeason getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PgcSeason>(PgcSeason.$_createMessage);
  static PgcSeason? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get seasonId => $_getI64(0);
  @$pb.TagNumber(1)
  set seasonId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSeasonId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSeasonId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get mediaId => $_getI64(1);
  @$pb.TagNumber(2)
  set mediaId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMediaId() => $_has(1);
  @$pb.TagNumber(2)
  void clearMediaId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get firstEpisodeId => $_getI64(2);
  @$pb.TagNumber(3)
  set firstEpisodeId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFirstEpisodeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearFirstEpisodeId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get subtitle => $_getSZ(4);
  @$pb.TagNumber(5)
  set subtitle($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubtitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubtitle() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get cover => $_getSZ(5);
  @$pb.TagNumber(6)
  set cover($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCover() => $_has(5);
  @$pb.TagNumber(6)
  void clearCover() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get firstEpisodeCover => $_getSZ(6);
  @$pb.TagNumber(7)
  set firstEpisodeCover($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFirstEpisodeCover() => $_has(6);
  @$pb.TagNumber(7)
  void clearFirstEpisodeCover() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get badge => $_getSZ(7);
  @$pb.TagNumber(8)
  set badge($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasBadge() => $_has(7);
  @$pb.TagNumber(8)
  void clearBadge() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get progress => $_getSZ(8);
  @$pb.TagNumber(9)
  set progress($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasProgress() => $_has(8);
  @$pb.TagNumber(9)
  void clearProgress() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get score => $_getSZ(9);
  @$pb.TagNumber(10)
  set score($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasScore() => $_has(9);
  @$pb.TagNumber(10)
  void clearScore() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get finished => $_getBF(10);
  @$pb.TagNumber(11)
  set finished($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasFinished() => $_has(10);
  @$pb.TagNumber(11)
  void clearFinished() => $_clearField(11);

  @$pb.TagNumber(12)
  PgcSeasonType get type => $_getN(11);
  @$pb.TagNumber(12)
  set type(PgcSeasonType value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasType() => $_has(11);
  @$pb.TagNumber(12)
  void clearType() => $_clearField(12);

  @$pb.TagNumber(13)
  $0.DiscoveredSource get source => $_getN(12);
  @$pb.TagNumber(13)
  set source($0.DiscoveredSource value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasSource() => $_has(12);
  @$pb.TagNumber(13)
  void clearSource() => $_clearField(13);
  @$pb.TagNumber(13)
  $0.DiscoveredSource ensureSource() => $_ensure(12);
}

class ListPgcSeasonsResponse extends $pb.GeneratedMessage {
  factory ListPgcSeasonsResponse({
    $core.Iterable<PgcSeason>? seasons,
    $fixnum.Int64? total,
    $core.bool? hasMore,
  }) {
    final result = ListPgcSeasonsResponse._();
    if (seasons != null) result.seasons.addAll(seasons);
    if (total != null) result.total = total;
    if (hasMore != null) result.hasMore = hasMore;
    return result;
  }

  ListPgcSeasonsResponse._();

  factory ListPgcSeasonsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPgcSeasonsResponse()..mergeFromBuffer(data, registry);
  factory ListPgcSeasonsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListPgcSeasonsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPgcSeasonsResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: ListPgcSeasonsResponse.$_createMessage)
    ..pPM<PgcSeason>(1, _omitFieldNames ? '' : 'seasons',
        subBuilder: PgcSeason.$_createMessage)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'total', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(3, _omitFieldNames ? '' : 'hasMore')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPgcSeasonsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPgcSeasonsResponse copyWith(
          void Function(ListPgcSeasonsResponse) updates) =>
      super.copyWith((message) => updates(message as ListPgcSeasonsResponse))
          as ListPgcSeasonsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListPgcSeasonsResponse() / ListPgcSeasonsResponse.new instead')
  static ListPgcSeasonsResponse create() => ListPgcSeasonsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListPgcSeasonsResponse._();
  @$core.override
  ListPgcSeasonsResponse createEmptyInstance() => ListPgcSeasonsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListPgcSeasonsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPgcSeasonsResponse>(
          ListPgcSeasonsResponse.$_createMessage);
  static ListPgcSeasonsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PgcSeason> get seasons => $_getList(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get total => $_getI64(1);
  @$pb.TagNumber(2)
  set total($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotal() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotal() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get hasMore => $_getBF(2);
  @$pb.TagNumber(3)
  set hasMore($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasMore() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasMore() => $_clearField(3);
}

/// QR code login request
class LoginQRRequest extends $pb.GeneratedMessage {
  factory LoginQRRequest({
    $core.String? instanceName,
  }) {
    final result = LoginQRRequest._();
    if (instanceName != null) result.instanceName = instanceName;
    return result;
  }

  LoginQRRequest._();

  factory LoginQRRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginQRRequest()..mergeFromBuffer(data, registry);
  factory LoginQRRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginQRRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LoginQRRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: LoginQRRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'instanceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginQRRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginQRRequest copyWith(void Function(LoginQRRequest) updates) =>
      super.copyWith((message) => updates(message as LoginQRRequest))
          as LoginQRRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LoginQRRequest() / LoginQRRequest.new instead')
  static LoginQRRequest create() => LoginQRRequest._();
  static $pb.GeneratedMessage $_createMessage() => LoginQRRequest._();
  @$core.override
  LoginQRRequest createEmptyInstance() => LoginQRRequest._();
  @$core.pragma('dart2js:noInline')
  static LoginQRRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LoginQRRequest>(
          LoginQRRequest.$_createMessage);
  static LoginQRRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get instanceName => $_getSZ(0);
  @$pb.TagNumber(1)
  set instanceName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInstanceName() => $_has(0);
  @$pb.TagNumber(1)
  void clearInstanceName() => $_clearField(1);
}

/// QR code response
class QRCodeResponse extends $pb.GeneratedMessage {
  factory QRCodeResponse({
    $core.String? url,
    $core.String? key,
  }) {
    final result = QRCodeResponse._();
    if (url != null) result.url = url;
    if (key != null) result.key = key;
    return result;
  }

  QRCodeResponse._();

  factory QRCodeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QRCodeResponse()..mergeFromBuffer(data, registry);
  factory QRCodeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QRCodeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QRCodeResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: QRCodeResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'url')
    ..aOS(2, _omitFieldNames ? '' : 'key')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QRCodeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QRCodeResponse copyWith(void Function(QRCodeResponse) updates) =>
      super.copyWith((message) => updates(message as QRCodeResponse))
          as QRCodeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use QRCodeResponse() / QRCodeResponse.new instead')
  static QRCodeResponse create() => QRCodeResponse._();
  static $pb.GeneratedMessage $_createMessage() => QRCodeResponse._();
  @$core.override
  QRCodeResponse createEmptyInstance() => QRCodeResponse._();
  @$core.pragma('dart2js:noInline')
  static QRCodeResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QRCodeResponse>(
          QRCodeResponse.$_createMessage);
  static QRCodeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get url => $_getSZ(0);
  @$pb.TagNumber(1)
  set url($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearUrl() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get key => $_getSZ(1);
  @$pb.TagNumber(2)
  set key($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearKey() => $_clearField(2);
}

/// Check QR status request
class CheckQRRequest extends $pb.GeneratedMessage {
  factory CheckQRRequest({
    $core.String? key,
    $core.String? instanceName,
  }) {
    final result = CheckQRRequest._();
    if (key != null) result.key = key;
    if (instanceName != null) result.instanceName = instanceName;
    return result;
  }

  CheckQRRequest._();

  factory CheckQRRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckQRRequest()..mergeFromBuffer(data, registry);
  factory CheckQRRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckQRRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckQRRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: CheckQRRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOS(2, _omitFieldNames ? '' : 'instanceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckQRRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckQRRequest copyWith(void Function(CheckQRRequest) updates) =>
      super.copyWith((message) => updates(message as CheckQRRequest))
          as CheckQRRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CheckQRRequest() / CheckQRRequest.new instead')
  static CheckQRRequest create() => CheckQRRequest._();
  static $pb.GeneratedMessage $_createMessage() => CheckQRRequest._();
  @$core.override
  CheckQRRequest createEmptyInstance() => CheckQRRequest._();
  @$core.pragma('dart2js:noInline')
  static CheckQRRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CheckQRRequest>(
          CheckQRRequest.$_createMessage);
  static CheckQRRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get instanceName => $_getSZ(1);
  @$pb.TagNumber(2)
  set instanceName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasInstanceName() => $_has(1);
  @$pb.TagNumber(2)
  void clearInstanceName() => $_clearField(2);
}

/// QR status response
class QRStatusResponse extends $pb.GeneratedMessage {
  factory QRStatusResponse({
    QRLoginStatus? status,
  }) {
    final result = QRStatusResponse._();
    if (status != null) result.status = status;
    return result;
  }

  QRStatusResponse._();

  factory QRStatusResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QRStatusResponse()..mergeFromBuffer(data, registry);
  factory QRStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QRStatusResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QRStatusResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: QRStatusResponse.$_createMessage)
    ..aE<QRLoginStatus>(1, _omitFieldNames ? '' : 'status',
        enumValues: QRLoginStatus.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QRStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QRStatusResponse copyWith(void Function(QRStatusResponse) updates) =>
      super.copyWith((message) => updates(message as QRStatusResponse))
          as QRStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use QRStatusResponse() / QRStatusResponse.new instead')
  static QRStatusResponse create() => QRStatusResponse._();
  static $pb.GeneratedMessage $_createMessage() => QRStatusResponse._();
  @$core.override
  QRStatusResponse createEmptyInstance() => QRStatusResponse._();
  @$core.pragma('dart2js:noInline')
  static QRStatusResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QRStatusResponse>(
          QRStatusResponse.$_createMessage);
  static QRStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  QRLoginStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status(QRLoginStatus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);
}

/// Start SMS login request
class StartSMSLoginRequest extends $pb.GeneratedMessage {
  factory StartSMSLoginRequest({
    $core.String? instanceName,
  }) {
    final result = StartSMSLoginRequest._();
    if (instanceName != null) result.instanceName = instanceName;
    return result;
  }

  StartSMSLoginRequest._();

  factory StartSMSLoginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartSMSLoginRequest()..mergeFromBuffer(data, registry);
  factory StartSMSLoginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartSMSLoginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StartSMSLoginRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: StartSMSLoginRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'instanceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartSMSLoginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartSMSLoginRequest copyWith(void Function(StartSMSLoginRequest) updates) =>
      super.copyWith((message) => updates(message as StartSMSLoginRequest))
          as StartSMSLoginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StartSMSLoginRequest() / StartSMSLoginRequest.new instead')
  static StartSMSLoginRequest create() => StartSMSLoginRequest._();
  static $pb.GeneratedMessage $_createMessage() => StartSMSLoginRequest._();
  @$core.override
  StartSMSLoginRequest createEmptyInstance() => StartSMSLoginRequest._();
  @$core.pragma('dart2js:noInline')
  static StartSMSLoginRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StartSMSLoginRequest>(
          StartSMSLoginRequest.$_createMessage);
  static StartSMSLoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get instanceName => $_getSZ(0);
  @$pb.TagNumber(1)
  set instanceName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInstanceName() => $_has(0);
  @$pb.TagNumber(1)
  void clearInstanceName() => $_clearField(1);
}

/// Start SMS login response
class StartSMSLoginResponse extends $pb.GeneratedMessage {
  factory StartSMSLoginResponse({
    $core.String? sessionToken,
    $core.String? gt,
    $core.String? challenge,
    $fixnum.Int64? expiresAt,
  }) {
    final result = StartSMSLoginResponse._();
    if (sessionToken != null) result.sessionToken = sessionToken;
    if (gt != null) result.gt = gt;
    if (challenge != null) result.challenge = challenge;
    if (expiresAt != null) result.expiresAt = expiresAt;
    return result;
  }

  StartSMSLoginResponse._();

  factory StartSMSLoginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartSMSLoginResponse()..mergeFromBuffer(data, registry);
  factory StartSMSLoginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartSMSLoginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StartSMSLoginResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: StartSMSLoginResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionToken')
    ..aOS(2, _omitFieldNames ? '' : 'gt')
    ..aOS(3, _omitFieldNames ? '' : 'challenge')
    ..aInt64(4, _omitFieldNames ? '' : 'expiresAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartSMSLoginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartSMSLoginResponse copyWith(
          void Function(StartSMSLoginResponse) updates) =>
      super.copyWith((message) => updates(message as StartSMSLoginResponse))
          as StartSMSLoginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StartSMSLoginResponse() / StartSMSLoginResponse.new instead')
  static StartSMSLoginResponse create() => StartSMSLoginResponse._();
  static $pb.GeneratedMessage $_createMessage() => StartSMSLoginResponse._();
  @$core.override
  StartSMSLoginResponse createEmptyInstance() => StartSMSLoginResponse._();
  @$core.pragma('dart2js:noInline')
  static StartSMSLoginResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StartSMSLoginResponse>(
          StartSMSLoginResponse.$_createMessage);
  static StartSMSLoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get gt => $_getSZ(1);
  @$pb.TagNumber(2)
  set gt($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGt() => $_has(1);
  @$pb.TagNumber(2)
  void clearGt() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get challenge => $_getSZ(2);
  @$pb.TagNumber(3)
  set challenge($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChallenge() => $_has(2);
  @$pb.TagNumber(3)
  void clearChallenge() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get expiresAt => $_getI64(3);
  @$pb.TagNumber(4)
  set expiresAt($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExpiresAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpiresAt() => $_clearField(4);
}

/// Send SMS request
class SendSMSRequest extends $pb.GeneratedMessage {
  factory SendSMSRequest({
    $core.String? sessionToken,
    $core.String? phone,
    $core.String? validate,
  }) {
    final result = SendSMSRequest._();
    if (sessionToken != null) result.sessionToken = sessionToken;
    if (phone != null) result.phone = phone;
    if (validate != null) result.validate = validate;
    return result;
  }

  SendSMSRequest._();

  factory SendSMSRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSMSRequest()..mergeFromBuffer(data, registry);
  factory SendSMSRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSMSRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendSMSRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: SendSMSRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionToken')
    ..aOS(2, _omitFieldNames ? '' : 'phone')
    ..aOS(3, _omitFieldNames ? '' : 'validate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSMSRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSMSRequest copyWith(void Function(SendSMSRequest) updates) =>
      super.copyWith((message) => updates(message as SendSMSRequest))
          as SendSMSRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SendSMSRequest() / SendSMSRequest.new instead')
  static SendSMSRequest create() => SendSMSRequest._();
  static $pb.GeneratedMessage $_createMessage() => SendSMSRequest._();
  @$core.override
  SendSMSRequest createEmptyInstance() => SendSMSRequest._();
  @$core.pragma('dart2js:noInline')
  static SendSMSRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SendSMSRequest>(
          SendSMSRequest.$_createMessage);
  static SendSMSRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get phone => $_getSZ(1);
  @$pb.TagNumber(2)
  set phone($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPhone() => $_has(1);
  @$pb.TagNumber(2)
  void clearPhone() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get validate => $_getSZ(2);
  @$pb.TagNumber(3)
  set validate($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasValidate() => $_has(2);
  @$pb.TagNumber(3)
  void clearValidate() => $_clearField(3);
}

/// Send SMS response
class SendSMSResponse extends $pb.GeneratedMessage {
  factory SendSMSResponse({
    $core.String? sessionToken,
    $fixnum.Int64? expiresAt,
  }) {
    final result = SendSMSResponse._();
    if (sessionToken != null) result.sessionToken = sessionToken;
    if (expiresAt != null) result.expiresAt = expiresAt;
    return result;
  }

  SendSMSResponse._();

  factory SendSMSResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSMSResponse()..mergeFromBuffer(data, registry);
  factory SendSMSResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendSMSResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendSMSResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: SendSMSResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionToken')
    ..aInt64(2, _omitFieldNames ? '' : 'expiresAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSMSResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendSMSResponse copyWith(void Function(SendSMSResponse) updates) =>
      super.copyWith((message) => updates(message as SendSMSResponse))
          as SendSMSResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SendSMSResponse() / SendSMSResponse.new instead')
  static SendSMSResponse create() => SendSMSResponse._();
  static $pb.GeneratedMessage $_createMessage() => SendSMSResponse._();
  @$core.override
  SendSMSResponse createEmptyInstance() => SendSMSResponse._();
  @$core.pragma('dart2js:noInline')
  static SendSMSResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SendSMSResponse>(
          SendSMSResponse.$_createMessage);
  static SendSMSResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expiresAt => $_getI64(1);
  @$pb.TagNumber(2)
  set expiresAt($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpiresAt() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpiresAt() => $_clearField(2);
}

/// Login with SMS request
class LoginSMSRequest extends $pb.GeneratedMessage {
  factory LoginSMSRequest({
    $core.String? sessionToken,
    $core.String? code,
  }) {
    final result = LoginSMSRequest._();
    if (sessionToken != null) result.sessionToken = sessionToken;
    if (code != null) result.code = code;
    return result;
  }

  LoginSMSRequest._();

  factory LoginSMSRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginSMSRequest()..mergeFromBuffer(data, registry);
  factory LoginSMSRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginSMSRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LoginSMSRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: LoginSMSRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionToken')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginSMSRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginSMSRequest copyWith(void Function(LoginSMSRequest) updates) =>
      super.copyWith((message) => updates(message as LoginSMSRequest))
          as LoginSMSRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LoginSMSRequest() / LoginSMSRequest.new instead')
  static LoginSMSRequest create() => LoginSMSRequest._();
  static $pb.GeneratedMessage $_createMessage() => LoginSMSRequest._();
  @$core.override
  LoginSMSRequest createEmptyInstance() => LoginSMSRequest._();
  @$core.pragma('dart2js:noInline')
  static LoginSMSRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LoginSMSRequest>(
          LoginSMSRequest.$_createMessage);
  static LoginSMSRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get code => $_getSZ(1);
  @$pb.TagNumber(2)
  set code($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);
}

/// Login with SMS response
class LoginSMSResponse extends $pb.GeneratedMessage {
  factory LoginSMSResponse() => LoginSMSResponse._();

  LoginSMSResponse._();

  factory LoginSMSResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginSMSResponse()..mergeFromBuffer(data, registry);
  factory LoginSMSResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoginSMSResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LoginSMSResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: LoginSMSResponse.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginSMSResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginSMSResponse copyWith(void Function(LoginSMSResponse) updates) =>
      super.copyWith((message) => updates(message as LoginSMSResponse))
          as LoginSMSResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LoginSMSResponse() / LoginSMSResponse.new instead')
  static LoginSMSResponse create() => LoginSMSResponse._();
  static $pb.GeneratedMessage $_createMessage() => LoginSMSResponse._();
  @$core.override
  LoginSMSResponse createEmptyInstance() => LoginSMSResponse._();
  @$core.pragma('dart2js:noInline')
  static LoginSMSResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LoginSMSResponse>(
          LoginSMSResponse.$_createMessage);
  static LoginSMSResponse? _defaultInstance;
}

/// User info request
class UserInfoRequest extends $pb.GeneratedMessage {
  factory UserInfoRequest({
    $core.String? instanceName,
  }) {
    final result = UserInfoRequest._();
    if (instanceName != null) result.instanceName = instanceName;
    return result;
  }

  UserInfoRequest._();

  factory UserInfoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserInfoRequest()..mergeFromBuffer(data, registry);
  factory UserInfoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserInfoRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserInfoRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: UserInfoRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'instanceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserInfoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserInfoRequest copyWith(void Function(UserInfoRequest) updates) =>
      super.copyWith((message) => updates(message as UserInfoRequest))
          as UserInfoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UserInfoRequest() / UserInfoRequest.new instead')
  static UserInfoRequest create() => UserInfoRequest._();
  static $pb.GeneratedMessage $_createMessage() => UserInfoRequest._();
  @$core.override
  UserInfoRequest createEmptyInstance() => UserInfoRequest._();
  @$core.pragma('dart2js:noInline')
  static UserInfoRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserInfoRequest>(
          UserInfoRequest.$_createMessage);
  static UserInfoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get instanceName => $_getSZ(0);
  @$pb.TagNumber(1)
  set instanceName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInstanceName() => $_has(0);
  @$pb.TagNumber(1)
  void clearInstanceName() => $_clearField(1);
}

/// User info response
class UserInfoResponse extends $pb.GeneratedMessage {
  factory UserInfoResponse({
    $core.bool? isLogin,
    $fixnum.Int64? userId,
    $core.String? username,
    $core.String? face,
    $core.bool? isVip,
  }) {
    final result = UserInfoResponse._();
    if (isLogin != null) result.isLogin = isLogin;
    if (userId != null) result.userId = userId;
    if (username != null) result.username = username;
    if (face != null) result.face = face;
    if (isVip != null) result.isVip = isVip;
    return result;
  }

  UserInfoResponse._();

  factory UserInfoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserInfoResponse()..mergeFromBuffer(data, registry);
  factory UserInfoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserInfoResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserInfoResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: UserInfoResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isLogin')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'userId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'username')
    ..aOS(4, _omitFieldNames ? '' : 'face')
    ..aOB(5, _omitFieldNames ? '' : 'isVip')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserInfoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserInfoResponse copyWith(void Function(UserInfoResponse) updates) =>
      super.copyWith((message) => updates(message as UserInfoResponse))
          as UserInfoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UserInfoResponse() / UserInfoResponse.new instead')
  static UserInfoResponse create() => UserInfoResponse._();
  static $pb.GeneratedMessage $_createMessage() => UserInfoResponse._();
  @$core.override
  UserInfoResponse createEmptyInstance() => UserInfoResponse._();
  @$core.pragma('dart2js:noInline')
  static UserInfoResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserInfoResponse>(
          UserInfoResponse.$_createMessage);
  static UserInfoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isLogin => $_getBF(0);
  @$pb.TagNumber(1)
  set isLogin($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsLogin() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsLogin() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get userId => $_getI64(1);
  @$pb.TagNumber(2)
  set userId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get username => $_getSZ(2);
  @$pb.TagNumber(3)
  set username($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUsername() => $_has(2);
  @$pb.TagNumber(3)
  void clearUsername() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get face => $_getSZ(3);
  @$pb.TagNumber(4)
  set face($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFace() => $_has(3);
  @$pb.TagNumber(4)
  void clearFace() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isVip => $_getBF(4);
  @$pb.TagNumber(5)
  set isVip($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsVip() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsVip() => $_clearField(5);
}

/// Logout request
class LogoutRequest extends $pb.GeneratedMessage {
  factory LogoutRequest() => LogoutRequest._();

  LogoutRequest._();

  factory LogoutRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutRequest()..mergeFromBuffer(data, registry);
  factory LogoutRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LogoutRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: LogoutRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutRequest copyWith(void Function(LogoutRequest) updates) =>
      super.copyWith((message) => updates(message as LogoutRequest))
          as LogoutRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LogoutRequest() / LogoutRequest.new instead')
  static LogoutRequest create() => LogoutRequest._();
  static $pb.GeneratedMessage $_createMessage() => LogoutRequest._();
  @$core.override
  LogoutRequest createEmptyInstance() => LogoutRequest._();
  @$core.pragma('dart2js:noInline')
  static LogoutRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LogoutRequest>(
          LogoutRequest.$_createMessage);
  static LogoutRequest? _defaultInstance;
}

/// Logout response
class LogoutResponse extends $pb.GeneratedMessage {
  factory LogoutResponse({
    $core.String? message,
  }) {
    final result = LogoutResponse._();
    if (message != null) result.message = message;
    return result;
  }

  LogoutResponse._();

  factory LogoutResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutResponse()..mergeFromBuffer(data, registry);
  factory LogoutResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogoutResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LogoutResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: LogoutResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogoutResponse copyWith(void Function(LogoutResponse) updates) =>
      super.copyWith((message) => updates(message as LogoutResponse))
          as LogoutResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LogoutResponse() / LogoutResponse.new instead')
  static LogoutResponse create() => LogoutResponse._();
  static $pb.GeneratedMessage $_createMessage() => LogoutResponse._();
  @$core.override
  LogoutResponse createEmptyInstance() => LogoutResponse._();
  @$core.pragma('dart2js:noInline')
  static LogoutResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LogoutResponse>(
          LogoutResponse.$_createMessage);
  static LogoutResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get message => $_getSZ(0);
  @$pb.TagNumber(1)
  set message($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessage() => $_clearField(1);
}

/// Get binds request
class GetBindsRequest extends $pb.GeneratedMessage {
  factory GetBindsRequest({
    $core.String? instanceName,
  }) {
    final result = GetBindsRequest._();
    if (instanceName != null) result.instanceName = instanceName;
    return result;
  }

  GetBindsRequest._();

  factory GetBindsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBindsRequest()..mergeFromBuffer(data, registry);
  factory GetBindsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBindsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBindsRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: GetBindsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'instanceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBindsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBindsRequest copyWith(void Function(GetBindsRequest) updates) =>
      super.copyWith((message) => updates(message as GetBindsRequest))
          as GetBindsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetBindsRequest() / GetBindsRequest.new instead')
  static GetBindsRequest create() => GetBindsRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetBindsRequest._();
  @$core.override
  GetBindsRequest createEmptyInstance() => GetBindsRequest._();
  @$core.pragma('dart2js:noInline')
  static GetBindsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetBindsRequest>(
          GetBindsRequest.$_createMessage);
  static GetBindsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get instanceName => $_getSZ(0);
  @$pb.TagNumber(1)
  set instanceName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInstanceName() => $_has(0);
  @$pb.TagNumber(1)
  void clearInstanceName() => $_clearField(1);
}

/// Get binds response
class GetBindsResponse extends $pb.GeneratedMessage {
  factory GetBindsResponse({
    $core.Iterable<BindInfo>? binds,
  }) {
    final result = GetBindsResponse._();
    if (binds != null) result.binds.addAll(binds);
    return result;
  }

  GetBindsResponse._();

  factory GetBindsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBindsResponse()..mergeFromBuffer(data, registry);
  factory GetBindsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetBindsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBindsResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: GetBindsResponse.$_createMessage)
    ..pPM<BindInfo>(1, _omitFieldNames ? '' : 'binds',
        subBuilder: BindInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBindsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBindsResponse copyWith(void Function(GetBindsResponse) updates) =>
      super.copyWith((message) => updates(message as GetBindsResponse))
          as GetBindsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetBindsResponse() / GetBindsResponse.new instead')
  static GetBindsResponse create() => GetBindsResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetBindsResponse._();
  @$core.override
  GetBindsResponse createEmptyInstance() => GetBindsResponse._();
  @$core.pragma('dart2js:noInline')
  static GetBindsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetBindsResponse>(
          GetBindsResponse.$_createMessage);
  static GetBindsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BindInfo> get binds => $_getList(0);
}

/// Saved credential information
class BindInfo extends $pb.GeneratedMessage {
  factory BindInfo({
    $core.String? id,
    $core.String? serverId,
    $fixnum.Int64? createdAt,
    $core.String? providerInstanceName,
  }) {
    final result = BindInfo._();
    if (id != null) result.id = id;
    if (serverId != null) result.serverId = serverId;
    if (createdAt != null) result.createdAt = createdAt;
    if (providerInstanceName != null)
      result.providerInstanceName = providerInstanceName;
    return result;
  }

  BindInfo._();

  factory BindInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BindInfo()..mergeFromBuffer(data, registry);
  factory BindInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BindInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BindInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.bilibili'),
      createEmptyInstance: BindInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'serverId')
    ..aInt64(3, _omitFieldNames ? '' : 'createdAt')
    ..aOS(4, _omitFieldNames ? '' : 'providerInstanceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BindInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BindInfo copyWith(void Function(BindInfo) updates) =>
      super.copyWith((message) => updates(message as BindInfo)) as BindInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BindInfo() / BindInfo.new instead')
  static BindInfo create() => BindInfo._();
  static $pb.GeneratedMessage $_createMessage() => BindInfo._();
  @$core.override
  BindInfo createEmptyInstance() => BindInfo._();
  @$core.pragma('dart2js:noInline')
  static BindInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BindInfo>(BindInfo.$_createMessage);
  static BindInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get serverId => $_getSZ(1);
  @$pb.TagNumber(2)
  set serverId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasServerId() => $_has(1);
  @$pb.TagNumber(2)
  void clearServerId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get createdAt => $_getI64(2);
  @$pb.TagNumber(3)
  set createdAt($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCreatedAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreatedAt() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get providerInstanceName => $_getSZ(3);
  @$pb.TagNumber(4)
  set providerInstanceName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProviderInstanceName() => $_has(3);
  @$pb.TagNumber(4)
  void clearProviderInstanceName() => $_clearField(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

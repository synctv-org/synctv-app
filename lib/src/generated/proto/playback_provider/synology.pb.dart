// This is a generated file - do not edit.
//
// Generated from proto/playback_provider/synology.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'common.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class GetSynologyResourceRequest extends $pb.GeneratedMessage {
  factory GetSynologyResourceRequest({
    $core.String? version,
    $core.String? modeName,
    $core.int? mediaIndex,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
    $core.String? range,
    $core.bool? head,
  }) {
    final result = GetSynologyResourceRequest._();
    if (version != null) result.version = version;
    if (modeName != null) result.modeName = modeName;
    if (mediaIndex != null) result.mediaIndex = mediaIndex;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    if (range != null) result.range = range;
    if (head != null) result.head = head;
    return result;
  }

  GetSynologyResourceRequest._();

  factory GetSynologyResourceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSynologyResourceRequest()..mergeFromBuffer(data, registry);
  factory GetSynologyResourceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSynologyResourceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSynologyResourceRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.synology'),
      createEmptyInstance: GetSynologyResourceRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..aOS(2, _omitFieldNames ? '' : 'modeName')
    ..aI(3, _omitFieldNames ? '' : 'mediaIndex', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'sig')
    ..aOS(5, _omitFieldNames ? '' : 'uid')
    ..aOS(6, _omitFieldNames ? '' : 'rid')
    ..aInt64(7, _omitFieldNames ? '' : 'exp')
    ..aOS(8, _omitFieldNames ? '' : 'range')
    ..aOB(9, _omitFieldNames ? '' : 'head')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSynologyResourceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSynologyResourceRequest copyWith(
          void Function(GetSynologyResourceRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetSynologyResourceRequest))
          as GetSynologyResourceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSynologyResourceRequest() / GetSynologyResourceRequest.new instead')
  static GetSynologyResourceRequest create() => GetSynologyResourceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSynologyResourceRequest._();
  @$core.override
  GetSynologyResourceRequest createEmptyInstance() =>
      GetSynologyResourceRequest._();
  @$core.pragma('dart2js:noInline')
  static GetSynologyResourceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSynologyResourceRequest>(
          GetSynologyResourceRequest.$_createMessage);
  static GetSynologyResourceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get version => $_getSZ(0);
  @$pb.TagNumber(1)
  set version($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modeName => $_getSZ(1);
  @$pb.TagNumber(2)
  set modeName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModeName() => $_has(1);
  @$pb.TagNumber(2)
  void clearModeName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get mediaIndex => $_getIZ(2);
  @$pb.TagNumber(3)
  set mediaIndex($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMediaIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearMediaIndex() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sig => $_getSZ(3);
  @$pb.TagNumber(4)
  set sig($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSig() => $_has(3);
  @$pb.TagNumber(4)
  void clearSig() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get uid => $_getSZ(4);
  @$pb.TagNumber(5)
  set uid($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUid() => $_has(4);
  @$pb.TagNumber(5)
  void clearUid() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get rid => $_getSZ(5);
  @$pb.TagNumber(6)
  set rid($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRid() => $_has(5);
  @$pb.TagNumber(6)
  void clearRid() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get exp => $_getI64(6);
  @$pb.TagNumber(7)
  set exp($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExp() => $_has(6);
  @$pb.TagNumber(7)
  void clearExp() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get range => $_getSZ(7);
  @$pb.TagNumber(8)
  set range($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRange() => $_has(7);
  @$pb.TagNumber(8)
  void clearRange() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get head => $_getBF(8);
  @$pb.TagNumber(9)
  set head($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasHead() => $_has(8);
  @$pb.TagNumber(9)
  void clearHead() => $_clearField(9);
}

class SynologyResourceResponse extends $pb.GeneratedMessage {
  factory SynologyResourceResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = SynologyResourceResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  SynologyResourceResponse._();

  factory SynologyResourceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologyResourceResponse()..mergeFromBuffer(data, registry);
  factory SynologyResourceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologyResourceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SynologyResourceResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.synology'),
      createEmptyInstance: SynologyResourceResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologyResourceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologyResourceResponse copyWith(
          void Function(SynologyResourceResponse) updates) =>
      super.copyWith((message) => updates(message as SynologyResourceResponse))
          as SynologyResourceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SynologyResourceResponse() / SynologyResourceResponse.new instead')
  static SynologyResourceResponse create() => SynologyResourceResponse._();
  static $pb.GeneratedMessage $_createMessage() => SynologyResourceResponse._();
  @$core.override
  SynologyResourceResponse createEmptyInstance() =>
      SynologyResourceResponse._();
  @$core.pragma('dart2js:noInline')
  static SynologyResourceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SynologyResourceResponse>(
          SynologyResourceResponse.$_createMessage);
  static SynologyResourceResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.StreamChunk get chunk => $_getN(0);
  @$pb.TagNumber(1)
  set chunk($0.StreamChunk value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChunk() => $_has(0);
  @$pb.TagNumber(1)
  void clearChunk() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.StreamChunk ensureChunk() => $_ensure(0);
}

class GetSynologySegmentRequest extends $pb.GeneratedMessage {
  factory GetSynologySegmentRequest({
    $core.String? version,
    $core.String? targetUrl,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
    $core.String? range,
    $core.bool? head,
  }) {
    final result = GetSynologySegmentRequest._();
    if (version != null) result.version = version;
    if (targetUrl != null) result.targetUrl = targetUrl;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    if (range != null) result.range = range;
    if (head != null) result.head = head;
    return result;
  }

  GetSynologySegmentRequest._();

  factory GetSynologySegmentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSynologySegmentRequest()..mergeFromBuffer(data, registry);
  factory GetSynologySegmentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSynologySegmentRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSynologySegmentRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.synology'),
      createEmptyInstance: GetSynologySegmentRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..aOS(2, _omitFieldNames ? '' : 'targetUrl')
    ..aOS(3, _omitFieldNames ? '' : 'sig')
    ..aOS(4, _omitFieldNames ? '' : 'uid')
    ..aOS(5, _omitFieldNames ? '' : 'rid')
    ..aInt64(6, _omitFieldNames ? '' : 'exp')
    ..aOS(7, _omitFieldNames ? '' : 'range')
    ..aOB(8, _omitFieldNames ? '' : 'head')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSynologySegmentRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSynologySegmentRequest copyWith(
          void Function(GetSynologySegmentRequest) updates) =>
      super.copyWith((message) => updates(message as GetSynologySegmentRequest))
          as GetSynologySegmentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSynologySegmentRequest() / GetSynologySegmentRequest.new instead')
  static GetSynologySegmentRequest create() => GetSynologySegmentRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSynologySegmentRequest._();
  @$core.override
  GetSynologySegmentRequest createEmptyInstance() =>
      GetSynologySegmentRequest._();
  @$core.pragma('dart2js:noInline')
  static GetSynologySegmentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSynologySegmentRequest>(
          GetSynologySegmentRequest.$_createMessage);
  static GetSynologySegmentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get version => $_getSZ(0);
  @$pb.TagNumber(1)
  set version($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetUrl => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetUrl($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetUrl() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sig => $_getSZ(2);
  @$pb.TagNumber(3)
  set sig($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSig() => $_has(2);
  @$pb.TagNumber(3)
  void clearSig() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get uid => $_getSZ(3);
  @$pb.TagNumber(4)
  set uid($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUid() => $_has(3);
  @$pb.TagNumber(4)
  void clearUid() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get rid => $_getSZ(4);
  @$pb.TagNumber(5)
  set rid($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRid() => $_has(4);
  @$pb.TagNumber(5)
  void clearRid() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get exp => $_getI64(5);
  @$pb.TagNumber(6)
  set exp($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasExp() => $_has(5);
  @$pb.TagNumber(6)
  void clearExp() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get range => $_getSZ(6);
  @$pb.TagNumber(7)
  set range($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRange() => $_has(6);
  @$pb.TagNumber(7)
  void clearRange() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get head => $_getBF(7);
  @$pb.TagNumber(8)
  set head($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHead() => $_has(7);
  @$pb.TagNumber(8)
  void clearHead() => $_clearField(8);
}

class SynologySegmentResponse extends $pb.GeneratedMessage {
  factory SynologySegmentResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = SynologySegmentResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  SynologySegmentResponse._();

  factory SynologySegmentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologySegmentResponse()..mergeFromBuffer(data, registry);
  factory SynologySegmentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologySegmentResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SynologySegmentResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.synology'),
      createEmptyInstance: SynologySegmentResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologySegmentResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologySegmentResponse copyWith(
          void Function(SynologySegmentResponse) updates) =>
      super.copyWith((message) => updates(message as SynologySegmentResponse))
          as SynologySegmentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SynologySegmentResponse() / SynologySegmentResponse.new instead')
  static SynologySegmentResponse create() => SynologySegmentResponse._();
  static $pb.GeneratedMessage $_createMessage() => SynologySegmentResponse._();
  @$core.override
  SynologySegmentResponse createEmptyInstance() => SynologySegmentResponse._();
  @$core.pragma('dart2js:noInline')
  static SynologySegmentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SynologySegmentResponse>(
          SynologySegmentResponse.$_createMessage);
  static SynologySegmentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.StreamChunk get chunk => $_getN(0);
  @$pb.TagNumber(1)
  set chunk($0.StreamChunk value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChunk() => $_has(0);
  @$pb.TagNumber(1)
  void clearChunk() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.StreamChunk ensureChunk() => $_ensure(0);
}

class GetSynologySubtitleRequest extends $pb.GeneratedMessage {
  factory GetSynologySubtitleRequest({
    $core.String? version,
    $core.String? modeName,
    $core.int? subtitleIndex,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
  }) {
    final result = GetSynologySubtitleRequest._();
    if (version != null) result.version = version;
    if (modeName != null) result.modeName = modeName;
    if (subtitleIndex != null) result.subtitleIndex = subtitleIndex;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    return result;
  }

  GetSynologySubtitleRequest._();

  factory GetSynologySubtitleRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSynologySubtitleRequest()..mergeFromBuffer(data, registry);
  factory GetSynologySubtitleRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSynologySubtitleRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSynologySubtitleRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.synology'),
      createEmptyInstance: GetSynologySubtitleRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..aOS(2, _omitFieldNames ? '' : 'modeName')
    ..aI(3, _omitFieldNames ? '' : 'subtitleIndex',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'sig')
    ..aOS(5, _omitFieldNames ? '' : 'uid')
    ..aOS(6, _omitFieldNames ? '' : 'rid')
    ..aInt64(7, _omitFieldNames ? '' : 'exp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSynologySubtitleRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSynologySubtitleRequest copyWith(
          void Function(GetSynologySubtitleRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetSynologySubtitleRequest))
          as GetSynologySubtitleRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSynologySubtitleRequest() / GetSynologySubtitleRequest.new instead')
  static GetSynologySubtitleRequest create() => GetSynologySubtitleRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSynologySubtitleRequest._();
  @$core.override
  GetSynologySubtitleRequest createEmptyInstance() =>
      GetSynologySubtitleRequest._();
  @$core.pragma('dart2js:noInline')
  static GetSynologySubtitleRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSynologySubtitleRequest>(
          GetSynologySubtitleRequest.$_createMessage);
  static GetSynologySubtitleRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get version => $_getSZ(0);
  @$pb.TagNumber(1)
  set version($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modeName => $_getSZ(1);
  @$pb.TagNumber(2)
  set modeName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModeName() => $_has(1);
  @$pb.TagNumber(2)
  void clearModeName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get subtitleIndex => $_getIZ(2);
  @$pb.TagNumber(3)
  set subtitleIndex($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubtitleIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubtitleIndex() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sig => $_getSZ(3);
  @$pb.TagNumber(4)
  set sig($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSig() => $_has(3);
  @$pb.TagNumber(4)
  void clearSig() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get uid => $_getSZ(4);
  @$pb.TagNumber(5)
  set uid($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUid() => $_has(4);
  @$pb.TagNumber(5)
  void clearUid() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get rid => $_getSZ(5);
  @$pb.TagNumber(6)
  set rid($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRid() => $_has(5);
  @$pb.TagNumber(6)
  void clearRid() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get exp => $_getI64(6);
  @$pb.TagNumber(7)
  set exp($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExp() => $_has(6);
  @$pb.TagNumber(7)
  void clearExp() => $_clearField(7);
}

class SynologySubtitleResponse extends $pb.GeneratedMessage {
  factory SynologySubtitleResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = SynologySubtitleResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  SynologySubtitleResponse._();

  factory SynologySubtitleResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologySubtitleResponse()..mergeFromBuffer(data, registry);
  factory SynologySubtitleResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologySubtitleResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SynologySubtitleResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.synology'),
      createEmptyInstance: SynologySubtitleResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologySubtitleResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologySubtitleResponse copyWith(
          void Function(SynologySubtitleResponse) updates) =>
      super.copyWith((message) => updates(message as SynologySubtitleResponse))
          as SynologySubtitleResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SynologySubtitleResponse() / SynologySubtitleResponse.new instead')
  static SynologySubtitleResponse create() => SynologySubtitleResponse._();
  static $pb.GeneratedMessage $_createMessage() => SynologySubtitleResponse._();
  @$core.override
  SynologySubtitleResponse createEmptyInstance() =>
      SynologySubtitleResponse._();
  @$core.pragma('dart2js:noInline')
  static SynologySubtitleResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SynologySubtitleResponse>(
          SynologySubtitleResponse.$_createMessage);
  static SynologySubtitleResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.StreamChunk get chunk => $_getN(0);
  @$pb.TagNumber(1)
  set chunk($0.StreamChunk value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChunk() => $_has(0);
  @$pb.TagNumber(1)
  void clearChunk() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.StreamChunk ensureChunk() => $_ensure(0);
}

class SynologyFileImageResource extends $pb.GeneratedMessage {
  factory SynologyFileImageResource({
    $core.String? path,
    $core.String? size,
  }) {
    final result = SynologyFileImageResource._();
    if (path != null) result.path = path;
    if (size != null) result.size = size;
    return result;
  }

  SynologyFileImageResource._();

  factory SynologyFileImageResource.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologyFileImageResource()..mergeFromBuffer(data, registry);
  factory SynologyFileImageResource.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologyFileImageResource()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SynologyFileImageResource',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.synology'),
      createEmptyInstance: SynologyFileImageResource.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aOS(2, _omitFieldNames ? '' : 'size')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologyFileImageResource clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologyFileImageResource copyWith(
          void Function(SynologyFileImageResource) updates) =>
      super.copyWith((message) => updates(message as SynologyFileImageResource))
          as SynologyFileImageResource;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SynologyFileImageResource() / SynologyFileImageResource.new instead')
  static SynologyFileImageResource create() => SynologyFileImageResource._();
  static $pb.GeneratedMessage $_createMessage() =>
      SynologyFileImageResource._();
  @$core.override
  SynologyFileImageResource createEmptyInstance() =>
      SynologyFileImageResource._();
  @$core.pragma('dart2js:noInline')
  static SynologyFileImageResource getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SynologyFileImageResource>(
          SynologyFileImageResource.$_createMessage);
  static SynologyFileImageResource? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get size => $_getSZ(1);
  @$pb.TagNumber(2)
  set size($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearSize() => $_clearField(2);
}

class SynologyPosterImageResource extends $pb.GeneratedMessage {
  factory SynologyPosterImageResource({
    $fixnum.Int64? itemId,
    $core.String? mediaType,
    $core.String? posterMtime,
  }) {
    final result = SynologyPosterImageResource._();
    if (itemId != null) result.itemId = itemId;
    if (mediaType != null) result.mediaType = mediaType;
    if (posterMtime != null) result.posterMtime = posterMtime;
    return result;
  }

  SynologyPosterImageResource._();

  factory SynologyPosterImageResource.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologyPosterImageResource()..mergeFromBuffer(data, registry);
  factory SynologyPosterImageResource.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologyPosterImageResource()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SynologyPosterImageResource',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.synology'),
      createEmptyInstance: SynologyPosterImageResource.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'itemId')
    ..aOS(2, _omitFieldNames ? '' : 'mediaType')
    ..aOS(3, _omitFieldNames ? '' : 'posterMtime')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologyPosterImageResource clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologyPosterImageResource copyWith(
          void Function(SynologyPosterImageResource) updates) =>
      super.copyWith(
              (message) => updates(message as SynologyPosterImageResource))
          as SynologyPosterImageResource;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SynologyPosterImageResource() / SynologyPosterImageResource.new instead')
  static SynologyPosterImageResource create() =>
      SynologyPosterImageResource._();
  static $pb.GeneratedMessage $_createMessage() =>
      SynologyPosterImageResource._();
  @$core.override
  SynologyPosterImageResource createEmptyInstance() =>
      SynologyPosterImageResource._();
  @$core.pragma('dart2js:noInline')
  static SynologyPosterImageResource getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SynologyPosterImageResource>(
          SynologyPosterImageResource.$_createMessage);
  static SynologyPosterImageResource? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get itemId => $_getI64(0);
  @$pb.TagNumber(1)
  set itemId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mediaType => $_getSZ(1);
  @$pb.TagNumber(2)
  set mediaType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMediaType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMediaType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get posterMtime => $_getSZ(2);
  @$pb.TagNumber(3)
  set posterMtime($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPosterMtime() => $_has(2);
  @$pb.TagNumber(3)
  void clearPosterMtime() => $_clearField(3);
}

enum GetSynologyImageResourceRequest_Image { file, poster, notSet }

class GetSynologyImageResourceRequest extends $pb.GeneratedMessage {
  factory GetSynologyImageResourceRequest({
    $core.String? serverId,
    $core.String? credentialOwnerId,
    SynologyFileImageResource? file,
    SynologyPosterImageResource? poster,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
  }) {
    final result = GetSynologyImageResourceRequest._();
    if (serverId != null) result.serverId = serverId;
    if (credentialOwnerId != null) result.credentialOwnerId = credentialOwnerId;
    if (file != null) result.file = file;
    if (poster != null) result.poster = poster;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    return result;
  }

  GetSynologyImageResourceRequest._();

  factory GetSynologyImageResourceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSynologyImageResourceRequest()..mergeFromBuffer(data, registry);
  factory GetSynologyImageResourceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetSynologyImageResourceRequest()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, GetSynologyImageResourceRequest_Image>
      _GetSynologyImageResourceRequest_ImageByTag = {
    3: GetSynologyImageResourceRequest_Image.file,
    4: GetSynologyImageResourceRequest_Image.poster,
    0: GetSynologyImageResourceRequest_Image.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSynologyImageResourceRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.synology'),
      createEmptyInstance: GetSynologyImageResourceRequest.$_createMessage)
    ..oo(0, [3, 4])
    ..aOS(1, _omitFieldNames ? '' : 'serverId')
    ..aOS(2, _omitFieldNames ? '' : 'credentialOwnerId')
    ..aOM<SynologyFileImageResource>(3, _omitFieldNames ? '' : 'file',
        subBuilder: SynologyFileImageResource.$_createMessage)
    ..aOM<SynologyPosterImageResource>(4, _omitFieldNames ? '' : 'poster',
        subBuilder: SynologyPosterImageResource.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'sig')
    ..aOS(6, _omitFieldNames ? '' : 'uid')
    ..aOS(7, _omitFieldNames ? '' : 'rid')
    ..aInt64(8, _omitFieldNames ? '' : 'exp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSynologyImageResourceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSynologyImageResourceRequest copyWith(
          void Function(GetSynologyImageResourceRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetSynologyImageResourceRequest))
          as GetSynologyImageResourceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetSynologyImageResourceRequest() / GetSynologyImageResourceRequest.new instead')
  static GetSynologyImageResourceRequest create() =>
      GetSynologyImageResourceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetSynologyImageResourceRequest._();
  @$core.override
  GetSynologyImageResourceRequest createEmptyInstance() =>
      GetSynologyImageResourceRequest._();
  @$core.pragma('dart2js:noInline')
  static GetSynologyImageResourceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSynologyImageResourceRequest>(
          GetSynologyImageResourceRequest.$_createMessage);
  static GetSynologyImageResourceRequest? _defaultInstance;

  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  GetSynologyImageResourceRequest_Image whichImage() =>
      _GetSynologyImageResourceRequest_ImageByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  void clearImage() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get serverId => $_getSZ(0);
  @$pb.TagNumber(1)
  set serverId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasServerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearServerId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get credentialOwnerId => $_getSZ(1);
  @$pb.TagNumber(2)
  set credentialOwnerId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCredentialOwnerId() => $_has(1);
  @$pb.TagNumber(2)
  void clearCredentialOwnerId() => $_clearField(2);

  @$pb.TagNumber(3)
  SynologyFileImageResource get file => $_getN(2);
  @$pb.TagNumber(3)
  set file(SynologyFileImageResource value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFile() => $_has(2);
  @$pb.TagNumber(3)
  void clearFile() => $_clearField(3);
  @$pb.TagNumber(3)
  SynologyFileImageResource ensureFile() => $_ensure(2);

  @$pb.TagNumber(4)
  SynologyPosterImageResource get poster => $_getN(3);
  @$pb.TagNumber(4)
  set poster(SynologyPosterImageResource value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPoster() => $_has(3);
  @$pb.TagNumber(4)
  void clearPoster() => $_clearField(4);
  @$pb.TagNumber(4)
  SynologyPosterImageResource ensurePoster() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.String get sig => $_getSZ(4);
  @$pb.TagNumber(5)
  set sig($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSig() => $_has(4);
  @$pb.TagNumber(5)
  void clearSig() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get uid => $_getSZ(5);
  @$pb.TagNumber(6)
  set uid($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUid() => $_has(5);
  @$pb.TagNumber(6)
  void clearUid() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get rid => $_getSZ(6);
  @$pb.TagNumber(7)
  set rid($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRid() => $_has(6);
  @$pb.TagNumber(7)
  void clearRid() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get exp => $_getI64(7);
  @$pb.TagNumber(8)
  set exp($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasExp() => $_has(7);
  @$pb.TagNumber(8)
  void clearExp() => $_clearField(8);
}

class SynologyImageResourceResponse extends $pb.GeneratedMessage {
  factory SynologyImageResourceResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = SynologyImageResourceResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  SynologyImageResourceResponse._();

  factory SynologyImageResourceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologyImageResourceResponse()..mergeFromBuffer(data, registry);
  factory SynologyImageResourceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SynologyImageResourceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SynologyImageResourceResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.synology'),
      createEmptyInstance: SynologyImageResourceResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologyImageResourceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SynologyImageResourceResponse copyWith(
          void Function(SynologyImageResourceResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SynologyImageResourceResponse))
          as SynologyImageResourceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SynologyImageResourceResponse() / SynologyImageResourceResponse.new instead')
  static SynologyImageResourceResponse create() =>
      SynologyImageResourceResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SynologyImageResourceResponse._();
  @$core.override
  SynologyImageResourceResponse createEmptyInstance() =>
      SynologyImageResourceResponse._();
  @$core.pragma('dart2js:noInline')
  static SynologyImageResourceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SynologyImageResourceResponse>(
          SynologyImageResourceResponse.$_createMessage);
  static SynologyImageResourceResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.StreamChunk get chunk => $_getN(0);
  @$pb.TagNumber(1)
  set chunk($0.StreamChunk value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChunk() => $_has(0);
  @$pb.TagNumber(1)
  void clearChunk() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.StreamChunk ensureChunk() => $_ensure(0);
}

class SynologyPlaybackProviderServiceApi {
  final $pb.RpcClient _client;

  SynologyPlaybackProviderServiceApi(this._client);

  $async.Future<SynologyResourceResponse> getResource(
          $pb.ClientContext? ctx, GetSynologyResourceRequest request) =>
      _client.invoke<SynologyResourceResponse>(
          ctx,
          'SynologyPlaybackProviderService',
          'GetResource',
          request,
          SynologyResourceResponse());
  $async.Future<SynologySegmentResponse> getSegment(
          $pb.ClientContext? ctx, GetSynologySegmentRequest request) =>
      _client.invoke<SynologySegmentResponse>(
          ctx,
          'SynologyPlaybackProviderService',
          'GetSegment',
          request,
          SynologySegmentResponse());
  $async.Future<SynologySubtitleResponse> getSubtitle(
          $pb.ClientContext? ctx, GetSynologySubtitleRequest request) =>
      _client.invoke<SynologySubtitleResponse>(
          ctx,
          'SynologyPlaybackProviderService',
          'GetSubtitle',
          request,
          SynologySubtitleResponse());
  $async.Future<SynologyImageResourceResponse> getImageResource(
          $pb.ClientContext? ctx, GetSynologyImageResourceRequest request) =>
      _client.invoke<SynologyImageResourceResponse>(
          ctx,
          'SynologyPlaybackProviderService',
          'GetImageResource',
          request,
          SynologyImageResourceResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

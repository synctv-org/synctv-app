// This is a generated file - do not edit.
//
// Generated from proto/playback_provider/emby.proto.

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
import 'emby.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'emby.pbenum.dart';

class GetEmbyMediaStreamRequest extends $pb.GeneratedMessage {
  factory GetEmbyMediaStreamRequest({
    $core.String? version,
    $core.String? modeName,
    $core.int? urlIndex,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
    $core.String? range,
    $core.bool? head,
  }) {
    final result = GetEmbyMediaStreamRequest._();
    if (version != null) result.version = version;
    if (modeName != null) result.modeName = modeName;
    if (urlIndex != null) result.urlIndex = urlIndex;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    if (range != null) result.range = range;
    if (head != null) result.head = head;
    return result;
  }

  GetEmbyMediaStreamRequest._();

  factory GetEmbyMediaStreamRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetEmbyMediaStreamRequest()..mergeFromBuffer(data, registry);
  factory GetEmbyMediaStreamRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetEmbyMediaStreamRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetEmbyMediaStreamRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.emby'),
      createEmptyInstance: GetEmbyMediaStreamRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..aOS(2, _omitFieldNames ? '' : 'modeName')
    ..aI(3, _omitFieldNames ? '' : 'urlIndex', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'sig')
    ..aOS(5, _omitFieldNames ? '' : 'uid')
    ..aOS(6, _omitFieldNames ? '' : 'rid')
    ..aInt64(7, _omitFieldNames ? '' : 'exp')
    ..aOS(8, _omitFieldNames ? '' : 'range')
    ..aOB(9, _omitFieldNames ? '' : 'head')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEmbyMediaStreamRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEmbyMediaStreamRequest copyWith(
          void Function(GetEmbyMediaStreamRequest) updates) =>
      super.copyWith((message) => updates(message as GetEmbyMediaStreamRequest))
          as GetEmbyMediaStreamRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetEmbyMediaStreamRequest() / GetEmbyMediaStreamRequest.new instead')
  static GetEmbyMediaStreamRequest create() => GetEmbyMediaStreamRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetEmbyMediaStreamRequest._();
  @$core.override
  GetEmbyMediaStreamRequest createEmptyInstance() =>
      GetEmbyMediaStreamRequest._();
  @$core.pragma('dart2js:noInline')
  static GetEmbyMediaStreamRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetEmbyMediaStreamRequest>(
          GetEmbyMediaStreamRequest.$_createMessage);
  static GetEmbyMediaStreamRequest? _defaultInstance;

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
  $core.int get urlIndex => $_getIZ(2);
  @$pb.TagNumber(3)
  set urlIndex($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUrlIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearUrlIndex() => $_clearField(3);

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

class EmbyMediaStreamResponse extends $pb.GeneratedMessage {
  factory EmbyMediaStreamResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = EmbyMediaStreamResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  EmbyMediaStreamResponse._();

  factory EmbyMediaStreamResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmbyMediaStreamResponse()..mergeFromBuffer(data, registry);
  factory EmbyMediaStreamResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmbyMediaStreamResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmbyMediaStreamResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.emby'),
      createEmptyInstance: EmbyMediaStreamResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmbyMediaStreamResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmbyMediaStreamResponse copyWith(
          void Function(EmbyMediaStreamResponse) updates) =>
      super.copyWith((message) => updates(message as EmbyMediaStreamResponse))
          as EmbyMediaStreamResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EmbyMediaStreamResponse() / EmbyMediaStreamResponse.new instead')
  static EmbyMediaStreamResponse create() => EmbyMediaStreamResponse._();
  static $pb.GeneratedMessage $_createMessage() => EmbyMediaStreamResponse._();
  @$core.override
  EmbyMediaStreamResponse createEmptyInstance() => EmbyMediaStreamResponse._();
  @$core.pragma('dart2js:noInline')
  static EmbyMediaStreamResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EmbyMediaStreamResponse>(
          EmbyMediaStreamResponse.$_createMessage);
  static EmbyMediaStreamResponse? _defaultInstance;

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

class GetEmbyHlsManifestRequest extends $pb.GeneratedMessage {
  factory GetEmbyHlsManifestRequest({
    $core.String? version,
    $core.String? modeName,
    $core.int? urlIndex,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
  }) {
    final result = GetEmbyHlsManifestRequest._();
    if (version != null) result.version = version;
    if (modeName != null) result.modeName = modeName;
    if (urlIndex != null) result.urlIndex = urlIndex;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    return result;
  }

  GetEmbyHlsManifestRequest._();

  factory GetEmbyHlsManifestRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetEmbyHlsManifestRequest()..mergeFromBuffer(data, registry);
  factory GetEmbyHlsManifestRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetEmbyHlsManifestRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetEmbyHlsManifestRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.emby'),
      createEmptyInstance: GetEmbyHlsManifestRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..aOS(2, _omitFieldNames ? '' : 'modeName')
    ..aI(3, _omitFieldNames ? '' : 'urlIndex', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'sig')
    ..aOS(5, _omitFieldNames ? '' : 'uid')
    ..aOS(6, _omitFieldNames ? '' : 'rid')
    ..aInt64(7, _omitFieldNames ? '' : 'exp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEmbyHlsManifestRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEmbyHlsManifestRequest copyWith(
          void Function(GetEmbyHlsManifestRequest) updates) =>
      super.copyWith((message) => updates(message as GetEmbyHlsManifestRequest))
          as GetEmbyHlsManifestRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetEmbyHlsManifestRequest() / GetEmbyHlsManifestRequest.new instead')
  static GetEmbyHlsManifestRequest create() => GetEmbyHlsManifestRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetEmbyHlsManifestRequest._();
  @$core.override
  GetEmbyHlsManifestRequest createEmptyInstance() =>
      GetEmbyHlsManifestRequest._();
  @$core.pragma('dart2js:noInline')
  static GetEmbyHlsManifestRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetEmbyHlsManifestRequest>(
          GetEmbyHlsManifestRequest.$_createMessage);
  static GetEmbyHlsManifestRequest? _defaultInstance;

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
  $core.int get urlIndex => $_getIZ(2);
  @$pb.TagNumber(3)
  set urlIndex($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUrlIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearUrlIndex() => $_clearField(3);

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

class EmbyHlsManifestResponse extends $pb.GeneratedMessage {
  factory EmbyHlsManifestResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = EmbyHlsManifestResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  EmbyHlsManifestResponse._();

  factory EmbyHlsManifestResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmbyHlsManifestResponse()..mergeFromBuffer(data, registry);
  factory EmbyHlsManifestResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmbyHlsManifestResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmbyHlsManifestResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.emby'),
      createEmptyInstance: EmbyHlsManifestResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmbyHlsManifestResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmbyHlsManifestResponse copyWith(
          void Function(EmbyHlsManifestResponse) updates) =>
      super.copyWith((message) => updates(message as EmbyHlsManifestResponse))
          as EmbyHlsManifestResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EmbyHlsManifestResponse() / EmbyHlsManifestResponse.new instead')
  static EmbyHlsManifestResponse create() => EmbyHlsManifestResponse._();
  static $pb.GeneratedMessage $_createMessage() => EmbyHlsManifestResponse._();
  @$core.override
  EmbyHlsManifestResponse createEmptyInstance() => EmbyHlsManifestResponse._();
  @$core.pragma('dart2js:noInline')
  static EmbyHlsManifestResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EmbyHlsManifestResponse>(
          EmbyHlsManifestResponse.$_createMessage);
  static EmbyHlsManifestResponse? _defaultInstance;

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

class GetEmbyHlsResourceRequest extends $pb.GeneratedMessage {
  factory GetEmbyHlsResourceRequest({
    $core.String? version,
    $core.String? targetUrl,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
    $core.String? range,
    $core.bool? head,
    $core.String? modeName,
    $core.int? mediaIndex,
    EmbyHlsResourceKind? resourceKind,
  }) {
    final result = GetEmbyHlsResourceRequest._();
    if (version != null) result.version = version;
    if (targetUrl != null) result.targetUrl = targetUrl;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    if (range != null) result.range = range;
    if (head != null) result.head = head;
    if (modeName != null) result.modeName = modeName;
    if (mediaIndex != null) result.mediaIndex = mediaIndex;
    if (resourceKind != null) result.resourceKind = resourceKind;
    return result;
  }

  GetEmbyHlsResourceRequest._();

  factory GetEmbyHlsResourceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetEmbyHlsResourceRequest()..mergeFromBuffer(data, registry);
  factory GetEmbyHlsResourceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetEmbyHlsResourceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetEmbyHlsResourceRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.emby'),
      createEmptyInstance: GetEmbyHlsResourceRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..aOS(2, _omitFieldNames ? '' : 'targetUrl')
    ..aOS(3, _omitFieldNames ? '' : 'sig')
    ..aOS(4, _omitFieldNames ? '' : 'uid')
    ..aOS(5, _omitFieldNames ? '' : 'rid')
    ..aInt64(6, _omitFieldNames ? '' : 'exp')
    ..aOS(7, _omitFieldNames ? '' : 'range')
    ..aOB(8, _omitFieldNames ? '' : 'head')
    ..aOS(9, _omitFieldNames ? '' : 'modeName')
    ..aI(10, _omitFieldNames ? '' : 'mediaIndex',
        fieldType: $pb.PbFieldType.OU3)
    ..aE<EmbyHlsResourceKind>(11, _omitFieldNames ? '' : 'resourceKind',
        enumValues: EmbyHlsResourceKind.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEmbyHlsResourceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEmbyHlsResourceRequest copyWith(
          void Function(GetEmbyHlsResourceRequest) updates) =>
      super.copyWith((message) => updates(message as GetEmbyHlsResourceRequest))
          as GetEmbyHlsResourceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetEmbyHlsResourceRequest() / GetEmbyHlsResourceRequest.new instead')
  static GetEmbyHlsResourceRequest create() => GetEmbyHlsResourceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetEmbyHlsResourceRequest._();
  @$core.override
  GetEmbyHlsResourceRequest createEmptyInstance() =>
      GetEmbyHlsResourceRequest._();
  @$core.pragma('dart2js:noInline')
  static GetEmbyHlsResourceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetEmbyHlsResourceRequest>(
          GetEmbyHlsResourceRequest.$_createMessage);
  static GetEmbyHlsResourceRequest? _defaultInstance;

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

  @$pb.TagNumber(9)
  $core.String get modeName => $_getSZ(8);
  @$pb.TagNumber(9)
  set modeName($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasModeName() => $_has(8);
  @$pb.TagNumber(9)
  void clearModeName() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get mediaIndex => $_getIZ(9);
  @$pb.TagNumber(10)
  set mediaIndex($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasMediaIndex() => $_has(9);
  @$pb.TagNumber(10)
  void clearMediaIndex() => $_clearField(10);

  @$pb.TagNumber(11)
  EmbyHlsResourceKind get resourceKind => $_getN(10);
  @$pb.TagNumber(11)
  set resourceKind(EmbyHlsResourceKind value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasResourceKind() => $_has(10);
  @$pb.TagNumber(11)
  void clearResourceKind() => $_clearField(11);
}

class EmbyHlsResourceResponse extends $pb.GeneratedMessage {
  factory EmbyHlsResourceResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = EmbyHlsResourceResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  EmbyHlsResourceResponse._();

  factory EmbyHlsResourceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmbyHlsResourceResponse()..mergeFromBuffer(data, registry);
  factory EmbyHlsResourceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmbyHlsResourceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmbyHlsResourceResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.emby'),
      createEmptyInstance: EmbyHlsResourceResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmbyHlsResourceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmbyHlsResourceResponse copyWith(
          void Function(EmbyHlsResourceResponse) updates) =>
      super.copyWith((message) => updates(message as EmbyHlsResourceResponse))
          as EmbyHlsResourceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EmbyHlsResourceResponse() / EmbyHlsResourceResponse.new instead')
  static EmbyHlsResourceResponse create() => EmbyHlsResourceResponse._();
  static $pb.GeneratedMessage $_createMessage() => EmbyHlsResourceResponse._();
  @$core.override
  EmbyHlsResourceResponse createEmptyInstance() => EmbyHlsResourceResponse._();
  @$core.pragma('dart2js:noInline')
  static EmbyHlsResourceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EmbyHlsResourceResponse>(
          EmbyHlsResourceResponse.$_createMessage);
  static EmbyHlsResourceResponse? _defaultInstance;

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

class GetEmbySubtitleRequest extends $pb.GeneratedMessage {
  factory GetEmbySubtitleRequest({
    $core.String? version,
    $core.String? modeName,
    $core.int? subtitleIndex,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
  }) {
    final result = GetEmbySubtitleRequest._();
    if (version != null) result.version = version;
    if (modeName != null) result.modeName = modeName;
    if (subtitleIndex != null) result.subtitleIndex = subtitleIndex;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    return result;
  }

  GetEmbySubtitleRequest._();

  factory GetEmbySubtitleRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetEmbySubtitleRequest()..mergeFromBuffer(data, registry);
  factory GetEmbySubtitleRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetEmbySubtitleRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetEmbySubtitleRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.emby'),
      createEmptyInstance: GetEmbySubtitleRequest.$_createMessage)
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
  GetEmbySubtitleRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEmbySubtitleRequest copyWith(
          void Function(GetEmbySubtitleRequest) updates) =>
      super.copyWith((message) => updates(message as GetEmbySubtitleRequest))
          as GetEmbySubtitleRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetEmbySubtitleRequest() / GetEmbySubtitleRequest.new instead')
  static GetEmbySubtitleRequest create() => GetEmbySubtitleRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetEmbySubtitleRequest._();
  @$core.override
  GetEmbySubtitleRequest createEmptyInstance() => GetEmbySubtitleRequest._();
  @$core.pragma('dart2js:noInline')
  static GetEmbySubtitleRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetEmbySubtitleRequest>(
          GetEmbySubtitleRequest.$_createMessage);
  static GetEmbySubtitleRequest? _defaultInstance;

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

class EmbySubtitleResponse extends $pb.GeneratedMessage {
  factory EmbySubtitleResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = EmbySubtitleResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  EmbySubtitleResponse._();

  factory EmbySubtitleResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmbySubtitleResponse()..mergeFromBuffer(data, registry);
  factory EmbySubtitleResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmbySubtitleResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmbySubtitleResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.emby'),
      createEmptyInstance: EmbySubtitleResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmbySubtitleResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmbySubtitleResponse copyWith(void Function(EmbySubtitleResponse) updates) =>
      super.copyWith((message) => updates(message as EmbySubtitleResponse))
          as EmbySubtitleResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EmbySubtitleResponse() / EmbySubtitleResponse.new instead')
  static EmbySubtitleResponse create() => EmbySubtitleResponse._();
  static $pb.GeneratedMessage $_createMessage() => EmbySubtitleResponse._();
  @$core.override
  EmbySubtitleResponse createEmptyInstance() => EmbySubtitleResponse._();
  @$core.pragma('dart2js:noInline')
  static EmbySubtitleResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EmbySubtitleResponse>(
          EmbySubtitleResponse.$_createMessage);
  static EmbySubtitleResponse? _defaultInstance;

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

class GetEmbyThumbnailResourceRequest extends $pb.GeneratedMessage {
  factory GetEmbyThumbnailResourceRequest({
    $core.String? itemId,
    $core.String? serverId,
    $core.String? credentialOwnerId,
    $core.int? maxHeight,
    $core.int? maxWidth,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
  }) {
    final result = GetEmbyThumbnailResourceRequest._();
    if (itemId != null) result.itemId = itemId;
    if (serverId != null) result.serverId = serverId;
    if (credentialOwnerId != null) result.credentialOwnerId = credentialOwnerId;
    if (maxHeight != null) result.maxHeight = maxHeight;
    if (maxWidth != null) result.maxWidth = maxWidth;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    return result;
  }

  GetEmbyThumbnailResourceRequest._();

  factory GetEmbyThumbnailResourceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetEmbyThumbnailResourceRequest()..mergeFromBuffer(data, registry);
  factory GetEmbyThumbnailResourceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetEmbyThumbnailResourceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetEmbyThumbnailResourceRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.emby'),
      createEmptyInstance: GetEmbyThumbnailResourceRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'itemId')
    ..aOS(2, _omitFieldNames ? '' : 'serverId')
    ..aOS(3, _omitFieldNames ? '' : 'credentialOwnerId')
    ..aI(4, _omitFieldNames ? '' : 'maxHeight', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'maxWidth', fieldType: $pb.PbFieldType.OU3)
    ..aOS(6, _omitFieldNames ? '' : 'sig')
    ..aOS(7, _omitFieldNames ? '' : 'uid')
    ..aOS(8, _omitFieldNames ? '' : 'rid')
    ..aInt64(9, _omitFieldNames ? '' : 'exp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEmbyThumbnailResourceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEmbyThumbnailResourceRequest copyWith(
          void Function(GetEmbyThumbnailResourceRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetEmbyThumbnailResourceRequest))
          as GetEmbyThumbnailResourceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetEmbyThumbnailResourceRequest() / GetEmbyThumbnailResourceRequest.new instead')
  static GetEmbyThumbnailResourceRequest create() =>
      GetEmbyThumbnailResourceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetEmbyThumbnailResourceRequest._();
  @$core.override
  GetEmbyThumbnailResourceRequest createEmptyInstance() =>
      GetEmbyThumbnailResourceRequest._();
  @$core.pragma('dart2js:noInline')
  static GetEmbyThumbnailResourceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetEmbyThumbnailResourceRequest>(
          GetEmbyThumbnailResourceRequest.$_createMessage);
  static GetEmbyThumbnailResourceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get itemId => $_getSZ(0);
  @$pb.TagNumber(1)
  set itemId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get serverId => $_getSZ(1);
  @$pb.TagNumber(2)
  set serverId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasServerId() => $_has(1);
  @$pb.TagNumber(2)
  void clearServerId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get credentialOwnerId => $_getSZ(2);
  @$pb.TagNumber(3)
  set credentialOwnerId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCredentialOwnerId() => $_has(2);
  @$pb.TagNumber(3)
  void clearCredentialOwnerId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get maxHeight => $_getIZ(3);
  @$pb.TagNumber(4)
  set maxHeight($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMaxHeight() => $_has(3);
  @$pb.TagNumber(4)
  void clearMaxHeight() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get maxWidth => $_getIZ(4);
  @$pb.TagNumber(5)
  set maxWidth($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMaxWidth() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaxWidth() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get sig => $_getSZ(5);
  @$pb.TagNumber(6)
  set sig($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSig() => $_has(5);
  @$pb.TagNumber(6)
  void clearSig() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get uid => $_getSZ(6);
  @$pb.TagNumber(7)
  set uid($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUid() => $_has(6);
  @$pb.TagNumber(7)
  void clearUid() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get rid => $_getSZ(7);
  @$pb.TagNumber(8)
  set rid($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRid() => $_has(7);
  @$pb.TagNumber(8)
  void clearRid() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get exp => $_getI64(8);
  @$pb.TagNumber(9)
  set exp($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasExp() => $_has(8);
  @$pb.TagNumber(9)
  void clearExp() => $_clearField(9);
}

class EmbyThumbnailResourceResponse extends $pb.GeneratedMessage {
  factory EmbyThumbnailResourceResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = EmbyThumbnailResourceResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  EmbyThumbnailResourceResponse._();

  factory EmbyThumbnailResourceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmbyThumbnailResourceResponse()..mergeFromBuffer(data, registry);
  factory EmbyThumbnailResourceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmbyThumbnailResourceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmbyThumbnailResourceResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.emby'),
      createEmptyInstance: EmbyThumbnailResourceResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmbyThumbnailResourceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmbyThumbnailResourceResponse copyWith(
          void Function(EmbyThumbnailResourceResponse) updates) =>
      super.copyWith(
              (message) => updates(message as EmbyThumbnailResourceResponse))
          as EmbyThumbnailResourceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EmbyThumbnailResourceResponse() / EmbyThumbnailResourceResponse.new instead')
  static EmbyThumbnailResourceResponse create() =>
      EmbyThumbnailResourceResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      EmbyThumbnailResourceResponse._();
  @$core.override
  EmbyThumbnailResourceResponse createEmptyInstance() =>
      EmbyThumbnailResourceResponse._();
  @$core.pragma('dart2js:noInline')
  static EmbyThumbnailResourceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EmbyThumbnailResourceResponse>(
          EmbyThumbnailResourceResponse.$_createMessage);
  static EmbyThumbnailResourceResponse? _defaultInstance;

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

class EmbyPlaybackProviderServiceApi {
  final $pb.RpcClient _client;

  EmbyPlaybackProviderServiceApi(this._client);

  $async.Future<EmbyMediaStreamResponse> getMediaStream(
          $pb.ClientContext? ctx, GetEmbyMediaStreamRequest request) =>
      _client.invoke<EmbyMediaStreamResponse>(
          ctx,
          'EmbyPlaybackProviderService',
          'GetMediaStream',
          request,
          EmbyMediaStreamResponse());
  $async.Future<EmbyHlsManifestResponse> getHlsManifest(
          $pb.ClientContext? ctx, GetEmbyHlsManifestRequest request) =>
      _client.invoke<EmbyHlsManifestResponse>(
          ctx,
          'EmbyPlaybackProviderService',
          'GetHlsManifest',
          request,
          EmbyHlsManifestResponse());
  $async.Future<EmbyHlsResourceResponse> getHlsResource(
          $pb.ClientContext? ctx, GetEmbyHlsResourceRequest request) =>
      _client.invoke<EmbyHlsResourceResponse>(
          ctx,
          'EmbyPlaybackProviderService',
          'GetHlsResource',
          request,
          EmbyHlsResourceResponse());
  $async.Future<EmbySubtitleResponse> getSubtitle(
          $pb.ClientContext? ctx, GetEmbySubtitleRequest request) =>
      _client.invoke<EmbySubtitleResponse>(ctx, 'EmbyPlaybackProviderService',
          'GetSubtitle', request, EmbySubtitleResponse());
  $async.Future<EmbyThumbnailResourceResponse> getThumbnailResource(
          $pb.ClientContext? ctx, GetEmbyThumbnailResourceRequest request) =>
      _client.invoke<EmbyThumbnailResourceResponse>(
          ctx,
          'EmbyPlaybackProviderService',
          'GetThumbnailResource',
          request,
          EmbyThumbnailResourceResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

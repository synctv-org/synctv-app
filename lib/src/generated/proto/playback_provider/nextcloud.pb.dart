// This is a generated file - do not edit.
//
// Generated from proto/playback_provider/nextcloud.proto.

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
import 'nextcloud.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'nextcloud.pbenum.dart';

class GetNextcloudResourceRequest extends $pb.GeneratedMessage {
  factory GetNextcloudResourceRequest({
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
    final result = GetNextcloudResourceRequest._();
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

  GetNextcloudResourceRequest._();

  factory GetNextcloudResourceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNextcloudResourceRequest()..mergeFromBuffer(data, registry);
  factory GetNextcloudResourceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNextcloudResourceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetNextcloudResourceRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.nextcloud'),
      createEmptyInstance: GetNextcloudResourceRequest.$_createMessage)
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
  GetNextcloudResourceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNextcloudResourceRequest copyWith(
          void Function(GetNextcloudResourceRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetNextcloudResourceRequest))
          as GetNextcloudResourceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetNextcloudResourceRequest() / GetNextcloudResourceRequest.new instead')
  static GetNextcloudResourceRequest create() =>
      GetNextcloudResourceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetNextcloudResourceRequest._();
  @$core.override
  GetNextcloudResourceRequest createEmptyInstance() =>
      GetNextcloudResourceRequest._();
  @$core.pragma('dart2js:noInline')
  static GetNextcloudResourceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetNextcloudResourceRequest>(
          GetNextcloudResourceRequest.$_createMessage);
  static GetNextcloudResourceRequest? _defaultInstance;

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

class NextcloudResourceResponse extends $pb.GeneratedMessage {
  factory NextcloudResourceResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = NextcloudResourceResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  NextcloudResourceResponse._();

  factory NextcloudResourceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NextcloudResourceResponse()..mergeFromBuffer(data, registry);
  factory NextcloudResourceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NextcloudResourceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NextcloudResourceResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.nextcloud'),
      createEmptyInstance: NextcloudResourceResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NextcloudResourceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NextcloudResourceResponse copyWith(
          void Function(NextcloudResourceResponse) updates) =>
      super.copyWith((message) => updates(message as NextcloudResourceResponse))
          as NextcloudResourceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NextcloudResourceResponse() / NextcloudResourceResponse.new instead')
  static NextcloudResourceResponse create() => NextcloudResourceResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      NextcloudResourceResponse._();
  @$core.override
  NextcloudResourceResponse createEmptyInstance() =>
      NextcloudResourceResponse._();
  @$core.pragma('dart2js:noInline')
  static NextcloudResourceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NextcloudResourceResponse>(
          NextcloudResourceResponse.$_createMessage);
  static NextcloudResourceResponse? _defaultInstance;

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

class GetNextcloudHlsManifestRequest extends $pb.GeneratedMessage {
  factory GetNextcloudHlsManifestRequest({
    $core.String? version,
    $core.String? modeName,
    $core.int? mediaIndex,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
    $core.bool? head,
  }) {
    final result = GetNextcloudHlsManifestRequest._();
    if (version != null) result.version = version;
    if (modeName != null) result.modeName = modeName;
    if (mediaIndex != null) result.mediaIndex = mediaIndex;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    if (head != null) result.head = head;
    return result;
  }

  GetNextcloudHlsManifestRequest._();

  factory GetNextcloudHlsManifestRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNextcloudHlsManifestRequest()..mergeFromBuffer(data, registry);
  factory GetNextcloudHlsManifestRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNextcloudHlsManifestRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetNextcloudHlsManifestRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.nextcloud'),
      createEmptyInstance: GetNextcloudHlsManifestRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..aOS(2, _omitFieldNames ? '' : 'modeName')
    ..aI(3, _omitFieldNames ? '' : 'mediaIndex', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'sig')
    ..aOS(5, _omitFieldNames ? '' : 'uid')
    ..aOS(6, _omitFieldNames ? '' : 'rid')
    ..aInt64(7, _omitFieldNames ? '' : 'exp')
    ..aOB(8, _omitFieldNames ? '' : 'head')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNextcloudHlsManifestRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNextcloudHlsManifestRequest copyWith(
          void Function(GetNextcloudHlsManifestRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetNextcloudHlsManifestRequest))
          as GetNextcloudHlsManifestRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetNextcloudHlsManifestRequest() / GetNextcloudHlsManifestRequest.new instead')
  static GetNextcloudHlsManifestRequest create() =>
      GetNextcloudHlsManifestRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetNextcloudHlsManifestRequest._();
  @$core.override
  GetNextcloudHlsManifestRequest createEmptyInstance() =>
      GetNextcloudHlsManifestRequest._();
  @$core.pragma('dart2js:noInline')
  static GetNextcloudHlsManifestRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetNextcloudHlsManifestRequest>(
          GetNextcloudHlsManifestRequest.$_createMessage);
  static GetNextcloudHlsManifestRequest? _defaultInstance;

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
  $core.bool get head => $_getBF(7);
  @$pb.TagNumber(8)
  set head($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHead() => $_has(7);
  @$pb.TagNumber(8)
  void clearHead() => $_clearField(8);
}

class NextcloudHlsManifestResponse extends $pb.GeneratedMessage {
  factory NextcloudHlsManifestResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = NextcloudHlsManifestResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  NextcloudHlsManifestResponse._();

  factory NextcloudHlsManifestResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NextcloudHlsManifestResponse()..mergeFromBuffer(data, registry);
  factory NextcloudHlsManifestResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NextcloudHlsManifestResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NextcloudHlsManifestResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.nextcloud'),
      createEmptyInstance: NextcloudHlsManifestResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NextcloudHlsManifestResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NextcloudHlsManifestResponse copyWith(
          void Function(NextcloudHlsManifestResponse) updates) =>
      super.copyWith(
              (message) => updates(message as NextcloudHlsManifestResponse))
          as NextcloudHlsManifestResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NextcloudHlsManifestResponse() / NextcloudHlsManifestResponse.new instead')
  static NextcloudHlsManifestResponse create() =>
      NextcloudHlsManifestResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      NextcloudHlsManifestResponse._();
  @$core.override
  NextcloudHlsManifestResponse createEmptyInstance() =>
      NextcloudHlsManifestResponse._();
  @$core.pragma('dart2js:noInline')
  static NextcloudHlsManifestResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NextcloudHlsManifestResponse>(
          NextcloudHlsManifestResponse.$_createMessage);
  static NextcloudHlsManifestResponse? _defaultInstance;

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

class GetNextcloudHlsResourceRequest extends $pb.GeneratedMessage {
  factory GetNextcloudHlsResourceRequest({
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
    NextcloudHlsResourceKind? resourceKind,
  }) {
    final result = GetNextcloudHlsResourceRequest._();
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

  GetNextcloudHlsResourceRequest._();

  factory GetNextcloudHlsResourceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNextcloudHlsResourceRequest()..mergeFromBuffer(data, registry);
  factory GetNextcloudHlsResourceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNextcloudHlsResourceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetNextcloudHlsResourceRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.nextcloud'),
      createEmptyInstance: GetNextcloudHlsResourceRequest.$_createMessage)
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
    ..aE<NextcloudHlsResourceKind>(11, _omitFieldNames ? '' : 'resourceKind',
        enumValues: NextcloudHlsResourceKind.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNextcloudHlsResourceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNextcloudHlsResourceRequest copyWith(
          void Function(GetNextcloudHlsResourceRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetNextcloudHlsResourceRequest))
          as GetNextcloudHlsResourceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetNextcloudHlsResourceRequest() / GetNextcloudHlsResourceRequest.new instead')
  static GetNextcloudHlsResourceRequest create() =>
      GetNextcloudHlsResourceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetNextcloudHlsResourceRequest._();
  @$core.override
  GetNextcloudHlsResourceRequest createEmptyInstance() =>
      GetNextcloudHlsResourceRequest._();
  @$core.pragma('dart2js:noInline')
  static GetNextcloudHlsResourceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetNextcloudHlsResourceRequest>(
          GetNextcloudHlsResourceRequest.$_createMessage);
  static GetNextcloudHlsResourceRequest? _defaultInstance;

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
  NextcloudHlsResourceKind get resourceKind => $_getN(10);
  @$pb.TagNumber(11)
  set resourceKind(NextcloudHlsResourceKind value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasResourceKind() => $_has(10);
  @$pb.TagNumber(11)
  void clearResourceKind() => $_clearField(11);
}

class NextcloudHlsResourceResponse extends $pb.GeneratedMessage {
  factory NextcloudHlsResourceResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = NextcloudHlsResourceResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  NextcloudHlsResourceResponse._();

  factory NextcloudHlsResourceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NextcloudHlsResourceResponse()..mergeFromBuffer(data, registry);
  factory NextcloudHlsResourceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NextcloudHlsResourceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NextcloudHlsResourceResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.nextcloud'),
      createEmptyInstance: NextcloudHlsResourceResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NextcloudHlsResourceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NextcloudHlsResourceResponse copyWith(
          void Function(NextcloudHlsResourceResponse) updates) =>
      super.copyWith(
              (message) => updates(message as NextcloudHlsResourceResponse))
          as NextcloudHlsResourceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NextcloudHlsResourceResponse() / NextcloudHlsResourceResponse.new instead')
  static NextcloudHlsResourceResponse create() =>
      NextcloudHlsResourceResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      NextcloudHlsResourceResponse._();
  @$core.override
  NextcloudHlsResourceResponse createEmptyInstance() =>
      NextcloudHlsResourceResponse._();
  @$core.pragma('dart2js:noInline')
  static NextcloudHlsResourceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NextcloudHlsResourceResponse>(
          NextcloudHlsResourceResponse.$_createMessage);
  static NextcloudHlsResourceResponse? _defaultInstance;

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

class GetNextcloudSubtitleRequest extends $pb.GeneratedMessage {
  factory GetNextcloudSubtitleRequest({
    $core.String? version,
    $core.String? modeName,
    $core.int? subtitleIndex,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
  }) {
    final result = GetNextcloudSubtitleRequest._();
    if (version != null) result.version = version;
    if (modeName != null) result.modeName = modeName;
    if (subtitleIndex != null) result.subtitleIndex = subtitleIndex;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    return result;
  }

  GetNextcloudSubtitleRequest._();

  factory GetNextcloudSubtitleRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNextcloudSubtitleRequest()..mergeFromBuffer(data, registry);
  factory GetNextcloudSubtitleRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNextcloudSubtitleRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetNextcloudSubtitleRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.nextcloud'),
      createEmptyInstance: GetNextcloudSubtitleRequest.$_createMessage)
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
  GetNextcloudSubtitleRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNextcloudSubtitleRequest copyWith(
          void Function(GetNextcloudSubtitleRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetNextcloudSubtitleRequest))
          as GetNextcloudSubtitleRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetNextcloudSubtitleRequest() / GetNextcloudSubtitleRequest.new instead')
  static GetNextcloudSubtitleRequest create() =>
      GetNextcloudSubtitleRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetNextcloudSubtitleRequest._();
  @$core.override
  GetNextcloudSubtitleRequest createEmptyInstance() =>
      GetNextcloudSubtitleRequest._();
  @$core.pragma('dart2js:noInline')
  static GetNextcloudSubtitleRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetNextcloudSubtitleRequest>(
          GetNextcloudSubtitleRequest.$_createMessage);
  static GetNextcloudSubtitleRequest? _defaultInstance;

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

class NextcloudSubtitleResponse extends $pb.GeneratedMessage {
  factory NextcloudSubtitleResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = NextcloudSubtitleResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  NextcloudSubtitleResponse._();

  factory NextcloudSubtitleResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NextcloudSubtitleResponse()..mergeFromBuffer(data, registry);
  factory NextcloudSubtitleResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NextcloudSubtitleResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NextcloudSubtitleResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.nextcloud'),
      createEmptyInstance: NextcloudSubtitleResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NextcloudSubtitleResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NextcloudSubtitleResponse copyWith(
          void Function(NextcloudSubtitleResponse) updates) =>
      super.copyWith((message) => updates(message as NextcloudSubtitleResponse))
          as NextcloudSubtitleResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NextcloudSubtitleResponse() / NextcloudSubtitleResponse.new instead')
  static NextcloudSubtitleResponse create() => NextcloudSubtitleResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      NextcloudSubtitleResponse._();
  @$core.override
  NextcloudSubtitleResponse createEmptyInstance() =>
      NextcloudSubtitleResponse._();
  @$core.pragma('dart2js:noInline')
  static NextcloudSubtitleResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NextcloudSubtitleResponse>(
          NextcloudSubtitleResponse.$_createMessage);
  static NextcloudSubtitleResponse? _defaultInstance;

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

class GetNextcloudPreviewResourceRequest extends $pb.GeneratedMessage {
  factory GetNextcloudPreviewResourceRequest({
    $core.String? serverId,
    $core.String? credentialOwnerId,
    $fixnum.Int64? fileId,
    $core.int? width,
    $core.int? height,
    $core.bool? crop,
    $core.String? sig,
    $core.String? uid,
    $core.String? rid,
    $fixnum.Int64? exp,
  }) {
    final result = GetNextcloudPreviewResourceRequest._();
    if (serverId != null) result.serverId = serverId;
    if (credentialOwnerId != null) result.credentialOwnerId = credentialOwnerId;
    if (fileId != null) result.fileId = fileId;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    if (crop != null) result.crop = crop;
    if (sig != null) result.sig = sig;
    if (uid != null) result.uid = uid;
    if (rid != null) result.rid = rid;
    if (exp != null) result.exp = exp;
    return result;
  }

  GetNextcloudPreviewResourceRequest._();

  factory GetNextcloudPreviewResourceRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNextcloudPreviewResourceRequest()..mergeFromBuffer(data, registry);
  factory GetNextcloudPreviewResourceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetNextcloudPreviewResourceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetNextcloudPreviewResourceRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.nextcloud'),
      createEmptyInstance: GetNextcloudPreviewResourceRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'serverId')
    ..aOS(2, _omitFieldNames ? '' : 'credentialOwnerId')
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'fileId', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(4, _omitFieldNames ? '' : 'width', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'height', fieldType: $pb.PbFieldType.OU3)
    ..aOB(6, _omitFieldNames ? '' : 'crop')
    ..aOS(7, _omitFieldNames ? '' : 'sig')
    ..aOS(8, _omitFieldNames ? '' : 'uid')
    ..aOS(9, _omitFieldNames ? '' : 'rid')
    ..aInt64(10, _omitFieldNames ? '' : 'exp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNextcloudPreviewResourceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetNextcloudPreviewResourceRequest copyWith(
          void Function(GetNextcloudPreviewResourceRequest) updates) =>
      super.copyWith((message) =>
              updates(message as GetNextcloudPreviewResourceRequest))
          as GetNextcloudPreviewResourceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetNextcloudPreviewResourceRequest() / GetNextcloudPreviewResourceRequest.new instead')
  static GetNextcloudPreviewResourceRequest create() =>
      GetNextcloudPreviewResourceRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetNextcloudPreviewResourceRequest._();
  @$core.override
  GetNextcloudPreviewResourceRequest createEmptyInstance() =>
      GetNextcloudPreviewResourceRequest._();
  @$core.pragma('dart2js:noInline')
  static GetNextcloudPreviewResourceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetNextcloudPreviewResourceRequest>(
          GetNextcloudPreviewResourceRequest.$_createMessage);
  static GetNextcloudPreviewResourceRequest? _defaultInstance;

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
  $fixnum.Int64 get fileId => $_getI64(2);
  @$pb.TagNumber(3)
  set fileId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFileId() => $_has(2);
  @$pb.TagNumber(3)
  void clearFileId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get width => $_getIZ(3);
  @$pb.TagNumber(4)
  set width($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWidth() => $_has(3);
  @$pb.TagNumber(4)
  void clearWidth() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get height => $_getIZ(4);
  @$pb.TagNumber(5)
  set height($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHeight() => $_has(4);
  @$pb.TagNumber(5)
  void clearHeight() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get crop => $_getBF(5);
  @$pb.TagNumber(6)
  set crop($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCrop() => $_has(5);
  @$pb.TagNumber(6)
  void clearCrop() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sig => $_getSZ(6);
  @$pb.TagNumber(7)
  set sig($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSig() => $_has(6);
  @$pb.TagNumber(7)
  void clearSig() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get uid => $_getSZ(7);
  @$pb.TagNumber(8)
  set uid($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasUid() => $_has(7);
  @$pb.TagNumber(8)
  void clearUid() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get rid => $_getSZ(8);
  @$pb.TagNumber(9)
  set rid($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasRid() => $_has(8);
  @$pb.TagNumber(9)
  void clearRid() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get exp => $_getI64(9);
  @$pb.TagNumber(10)
  set exp($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasExp() => $_has(9);
  @$pb.TagNumber(10)
  void clearExp() => $_clearField(10);
}

class NextcloudPreviewResourceResponse extends $pb.GeneratedMessage {
  factory NextcloudPreviewResourceResponse({
    $0.StreamChunk? chunk,
  }) {
    final result = NextcloudPreviewResourceResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  NextcloudPreviewResourceResponse._();

  factory NextcloudPreviewResourceResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NextcloudPreviewResourceResponse()..mergeFromBuffer(data, registry);
  factory NextcloudPreviewResourceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NextcloudPreviewResourceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NextcloudPreviewResourceResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.playback_provider.nextcloud'),
      createEmptyInstance: NextcloudPreviewResourceResponse.$_createMessage)
    ..aOM<$0.StreamChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: $0.StreamChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NextcloudPreviewResourceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NextcloudPreviewResourceResponse copyWith(
          void Function(NextcloudPreviewResourceResponse) updates) =>
      super.copyWith(
              (message) => updates(message as NextcloudPreviewResourceResponse))
          as NextcloudPreviewResourceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NextcloudPreviewResourceResponse() / NextcloudPreviewResourceResponse.new instead')
  static NextcloudPreviewResourceResponse create() =>
      NextcloudPreviewResourceResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      NextcloudPreviewResourceResponse._();
  @$core.override
  NextcloudPreviewResourceResponse createEmptyInstance() =>
      NextcloudPreviewResourceResponse._();
  @$core.pragma('dart2js:noInline')
  static NextcloudPreviewResourceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NextcloudPreviewResourceResponse>(
          NextcloudPreviewResourceResponse.$_createMessage);
  static NextcloudPreviewResourceResponse? _defaultInstance;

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

class NextcloudPlaybackProviderServiceApi {
  final $pb.RpcClient _client;

  NextcloudPlaybackProviderServiceApi(this._client);

  $async.Future<NextcloudResourceResponse> getResource(
          $pb.ClientContext? ctx, GetNextcloudResourceRequest request) =>
      _client.invoke<NextcloudResourceResponse>(
          ctx,
          'NextcloudPlaybackProviderService',
          'GetResource',
          request,
          NextcloudResourceResponse());
  $async.Future<NextcloudHlsManifestResponse> getHlsManifest(
          $pb.ClientContext? ctx, GetNextcloudHlsManifestRequest request) =>
      _client.invoke<NextcloudHlsManifestResponse>(
          ctx,
          'NextcloudPlaybackProviderService',
          'GetHlsManifest',
          request,
          NextcloudHlsManifestResponse());
  $async.Future<NextcloudHlsResourceResponse> getHlsResource(
          $pb.ClientContext? ctx, GetNextcloudHlsResourceRequest request) =>
      _client.invoke<NextcloudHlsResourceResponse>(
          ctx,
          'NextcloudPlaybackProviderService',
          'GetHlsResource',
          request,
          NextcloudHlsResourceResponse());
  $async.Future<NextcloudSubtitleResponse> getSubtitle(
          $pb.ClientContext? ctx, GetNextcloudSubtitleRequest request) =>
      _client.invoke<NextcloudSubtitleResponse>(
          ctx,
          'NextcloudPlaybackProviderService',
          'GetSubtitle',
          request,
          NextcloudSubtitleResponse());
  $async.Future<NextcloudPreviewResourceResponse> getPreviewResource(
          $pb.ClientContext? ctx, GetNextcloudPreviewResourceRequest request) =>
      _client.invoke<NextcloudPreviewResourceResponse>(
          ctx,
          'NextcloudPlaybackProviderService',
          'GetPreviewResource',
          request,
          NextcloudPreviewResourceResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

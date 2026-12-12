// This is a generated file - do not edit.
//
// Generated from proto/providers/tiktok.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'common.pb.dart' as $0;
import 'tiktok.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'tiktok.pbenum.dart';

class BindRequest extends $pb.GeneratedMessage {
  factory BindRequest({
    $core.String? label,
    $core.String? cookie,
    $core.String? instanceName,
  }) {
    final result = BindRequest._();
    if (label != null) result.label = label;
    if (cookie != null) result.cookie = cookie;
    if (instanceName != null) result.instanceName = instanceName;
    return result;
  }

  BindRequest._();

  factory BindRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BindRequest()..mergeFromBuffer(data, registry);
  factory BindRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BindRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BindRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: BindRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'label')
    ..aOS(2, _omitFieldNames ? '' : 'cookie')
    ..aOS(3, _omitFieldNames ? '' : 'instanceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BindRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BindRequest copyWith(void Function(BindRequest) updates) =>
      super.copyWith((message) => updates(message as BindRequest))
          as BindRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BindRequest() / BindRequest.new instead')
  static BindRequest create() => BindRequest._();
  static $pb.GeneratedMessage $_createMessage() => BindRequest._();
  @$core.override
  BindRequest createEmptyInstance() => BindRequest._();
  @$core.pragma('dart2js:noInline')
  static BindRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BindRequest>(
          BindRequest.$_createMessage);
  static BindRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get label => $_getSZ(0);
  @$pb.TagNumber(1)
  set label($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cookie => $_getSZ(1);
  @$pb.TagNumber(2)
  set cookie($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCookie() => $_has(1);
  @$pb.TagNumber(2)
  void clearCookie() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get instanceName => $_getSZ(2);
  @$pb.TagNumber(3)
  set instanceName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasInstanceName() => $_has(2);
  @$pb.TagNumber(3)
  void clearInstanceName() => $_clearField(3);
}

class BindResponse extends $pb.GeneratedMessage {
  factory BindResponse({
    $core.String? serverId,
  }) {
    final result = BindResponse._();
    if (serverId != null) result.serverId = serverId;
    return result;
  }

  BindResponse._();

  factory BindResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BindResponse()..mergeFromBuffer(data, registry);
  factory BindResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BindResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BindResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: BindResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'serverId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BindResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BindResponse copyWith(void Function(BindResponse) updates) =>
      super.copyWith((message) => updates(message as BindResponse))
          as BindResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BindResponse() / BindResponse.new instead')
  static BindResponse create() => BindResponse._();
  static $pb.GeneratedMessage $_createMessage() => BindResponse._();
  @$core.override
  BindResponse createEmptyInstance() => BindResponse._();
  @$core.pragma('dart2js:noInline')
  static BindResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BindResponse>(
          BindResponse.$_createMessage);
  static BindResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get serverId => $_getSZ(0);
  @$pb.TagNumber(1)
  set serverId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasServerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearServerId() => $_clearField(1);
}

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
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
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
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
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

class BindInfo extends $pb.GeneratedMessage {
  factory BindInfo({
    $core.String? id,
    $core.String? serverId,
    $core.String? label,
    $core.bool? hasCookie,
    $fixnum.Int64? createdAt,
    $core.String? providerInstanceName,
  }) {
    final result = BindInfo._();
    if (id != null) result.id = id;
    if (serverId != null) result.serverId = serverId;
    if (label != null) result.label = label;
    if (hasCookie != null) result.hasCookie = hasCookie;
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
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: BindInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'serverId')
    ..aOS(3, _omitFieldNames ? '' : 'label')
    ..aOB(4, _omitFieldNames ? '' : 'hasCookie')
    ..aInt64(5, _omitFieldNames ? '' : 'createdAt')
    ..aOS(6, _omitFieldNames ? '' : 'providerInstanceName')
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
  $core.String get label => $_getSZ(2);
  @$pb.TagNumber(3)
  set label($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get hasCookie => $_getBF(3);
  @$pb.TagNumber(4)
  set hasCookie($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHasCookie() => $_has(3);
  @$pb.TagNumber(4)
  void clearHasCookie() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get createdAt => $_getI64(4);
  @$pb.TagNumber(5)
  set createdAt($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCreatedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreatedAt() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get providerInstanceName => $_getSZ(5);
  @$pb.TagNumber(6)
  set providerInstanceName($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasProviderInstanceName() => $_has(5);
  @$pb.TagNumber(6)
  void clearProviderInstanceName() => $_clearField(6);
}

class UnbindRequest extends $pb.GeneratedMessage {
  factory UnbindRequest({
    $core.String? serverId,
  }) {
    final result = UnbindRequest._();
    if (serverId != null) result.serverId = serverId;
    return result;
  }

  UnbindRequest._();

  factory UnbindRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnbindRequest()..mergeFromBuffer(data, registry);
  factory UnbindRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnbindRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnbindRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: UnbindRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'serverId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnbindRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnbindRequest copyWith(void Function(UnbindRequest) updates) =>
      super.copyWith((message) => updates(message as UnbindRequest))
          as UnbindRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UnbindRequest() / UnbindRequest.new instead')
  static UnbindRequest create() => UnbindRequest._();
  static $pb.GeneratedMessage $_createMessage() => UnbindRequest._();
  @$core.override
  UnbindRequest createEmptyInstance() => UnbindRequest._();
  @$core.pragma('dart2js:noInline')
  static UnbindRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UnbindRequest>(
          UnbindRequest.$_createMessage);
  static UnbindRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get serverId => $_getSZ(0);
  @$pb.TagNumber(1)
  set serverId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasServerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearServerId() => $_clearField(1);
}

class UnbindResponse extends $pb.GeneratedMessage {
  factory UnbindResponse({
    $core.bool? removed,
  }) {
    final result = UnbindResponse._();
    if (removed != null) result.removed = removed;
    return result;
  }

  UnbindResponse._();

  factory UnbindResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnbindResponse()..mergeFromBuffer(data, registry);
  factory UnbindResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnbindResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnbindResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: UnbindResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'removed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnbindResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnbindResponse copyWith(void Function(UnbindResponse) updates) =>
      super.copyWith((message) => updates(message as UnbindResponse))
          as UnbindResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UnbindResponse() / UnbindResponse.new instead')
  static UnbindResponse create() => UnbindResponse._();
  static $pb.GeneratedMessage $_createMessage() => UnbindResponse._();
  @$core.override
  UnbindResponse createEmptyInstance() => UnbindResponse._();
  @$core.pragma('dart2js:noInline')
  static UnbindResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UnbindResponse>(
          UnbindResponse.$_createMessage);
  static UnbindResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get removed => $_getBF(0);
  @$pb.TagNumber(1)
  set removed($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRemoved() => $_has(0);
  @$pb.TagNumber(1)
  void clearRemoved() => $_clearField(1);
}

class ResolveRequest extends $pb.GeneratedMessage {
  factory ResolveRequest({
    $core.String? resource,
    $core.String? instanceName,
    $core.bool? shared,
  }) {
    final result = ResolveRequest._();
    if (resource != null) result.resource = resource;
    if (instanceName != null) result.instanceName = instanceName;
    if (shared != null) result.shared = shared;
    return result;
  }

  ResolveRequest._();

  factory ResolveRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveRequest()..mergeFromBuffer(data, registry);
  factory ResolveRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: ResolveRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'resource')
    ..aOS(2, _omitFieldNames ? '' : 'instanceName')
    ..aOB(3, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveRequest copyWith(void Function(ResolveRequest) updates) =>
      super.copyWith((message) => updates(message as ResolveRequest))
          as ResolveRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ResolveRequest() / ResolveRequest.new instead')
  static ResolveRequest create() => ResolveRequest._();
  static $pb.GeneratedMessage $_createMessage() => ResolveRequest._();
  @$core.override
  ResolveRequest createEmptyInstance() => ResolveRequest._();
  @$core.pragma('dart2js:noInline')
  static ResolveRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResolveRequest>(
          ResolveRequest.$_createMessage);
  static ResolveRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get resource => $_getSZ(0);
  @$pb.TagNumber(1)
  set resource($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasResource() => $_has(0);
  @$pb.TagNumber(1)
  void clearResource() => $_clearField(1);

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

class Image extends $pb.GeneratedMessage {
  factory Image({
    $core.String? url,
    $core.int? width,
    $core.int? height,
  }) {
    final result = Image._();
    if (url != null) result.url = url;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    return result;
  }

  Image._();

  factory Image.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Image()..mergeFromBuffer(data, registry);
  factory Image.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Image()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Image',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: Image.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'url')
    ..aI(2, _omitFieldNames ? '' : 'width', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'height', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Image clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Image copyWith(void Function(Image) updates) =>
      super.copyWith((message) => updates(message as Image)) as Image;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Image() / Image.new instead')
  static Image create() => Image._();
  static $pb.GeneratedMessage $_createMessage() => Image._();
  @$core.override
  Image createEmptyInstance() => Image._();
  @$core.pragma('dart2js:noInline')
  static Image getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Image>(Image.$_createMessage);
  static Image? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get url => $_getSZ(0);
  @$pb.TagNumber(1)
  set url($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearUrl() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get width => $_getIZ(1);
  @$pb.TagNumber(2)
  set width($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWidth() => $_has(1);
  @$pb.TagNumber(2)
  void clearWidth() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get height => $_getIZ(2);
  @$pb.TagNumber(3)
  set height($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHeight() => $_has(2);
  @$pb.TagNumber(3)
  void clearHeight() => $_clearField(3);
}

class Author extends $pb.GeneratedMessage {
  factory Author({
    $core.String? id,
    $core.String? secUid,
    $core.String? uniqueId,
    $core.String? nickname,
    Image? avatar,
  }) {
    final result = Author._();
    if (id != null) result.id = id;
    if (secUid != null) result.secUid = secUid;
    if (uniqueId != null) result.uniqueId = uniqueId;
    if (nickname != null) result.nickname = nickname;
    if (avatar != null) result.avatar = avatar;
    return result;
  }

  Author._();

  factory Author.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Author()..mergeFromBuffer(data, registry);
  factory Author.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Author()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Author',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: Author.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'secUid')
    ..aOS(3, _omitFieldNames ? '' : 'uniqueId')
    ..aOS(4, _omitFieldNames ? '' : 'nickname')
    ..aOM<Image>(5, _omitFieldNames ? '' : 'avatar',
        subBuilder: Image.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Author clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Author copyWith(void Function(Author) updates) =>
      super.copyWith((message) => updates(message as Author)) as Author;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Author() / Author.new instead')
  static Author create() => Author._();
  static $pb.GeneratedMessage $_createMessage() => Author._();
  @$core.override
  Author createEmptyInstance() => Author._();
  @$core.pragma('dart2js:noInline')
  static Author getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Author>(Author.$_createMessage);
  static Author? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get secUid => $_getSZ(1);
  @$pb.TagNumber(2)
  set secUid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSecUid() => $_has(1);
  @$pb.TagNumber(2)
  void clearSecUid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get uniqueId => $_getSZ(2);
  @$pb.TagNumber(3)
  set uniqueId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUniqueId() => $_has(2);
  @$pb.TagNumber(3)
  void clearUniqueId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get nickname => $_getSZ(3);
  @$pb.TagNumber(4)
  set nickname($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasNickname() => $_has(3);
  @$pb.TagNumber(4)
  void clearNickname() => $_clearField(4);

  @$pb.TagNumber(5)
  Image get avatar => $_getN(4);
  @$pb.TagNumber(5)
  set avatar(Image value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAvatar() => $_has(4);
  @$pb.TagNumber(5)
  void clearAvatar() => $_clearField(5);
  @$pb.TagNumber(5)
  Image ensureAvatar() => $_ensure(4);
}

class Metadata extends $pb.GeneratedMessage {
  factory Metadata({
    $core.String? id,
    MediaKind? kind,
    $core.String? title,
    $core.String? description,
    Author? author,
    Image? cover,
    Image? dynamicCover,
    $fixnum.Int64? durationMs,
    $fixnum.Int64? createdAt,
    $core.bool? isLive,
    $fixnum.Int64? viewCount,
    $fixnum.Int64? likeCount,
    $fixnum.Int64? commentCount,
    $fixnum.Int64? shareCount,
    $fixnum.Int64? collectCount,
    $fixnum.Int64? concurrentViewers,
    $core.String? musicTitle,
    $core.String? musicAuthor,
    $core.int? subtitleCount,
  }) {
    final result = Metadata._();
    if (id != null) result.id = id;
    if (kind != null) result.kind = kind;
    if (title != null) result.title = title;
    if (description != null) result.description = description;
    if (author != null) result.author = author;
    if (cover != null) result.cover = cover;
    if (dynamicCover != null) result.dynamicCover = dynamicCover;
    if (durationMs != null) result.durationMs = durationMs;
    if (createdAt != null) result.createdAt = createdAt;
    if (isLive != null) result.isLive = isLive;
    if (viewCount != null) result.viewCount = viewCount;
    if (likeCount != null) result.likeCount = likeCount;
    if (commentCount != null) result.commentCount = commentCount;
    if (shareCount != null) result.shareCount = shareCount;
    if (collectCount != null) result.collectCount = collectCount;
    if (concurrentViewers != null) result.concurrentViewers = concurrentViewers;
    if (musicTitle != null) result.musicTitle = musicTitle;
    if (musicAuthor != null) result.musicAuthor = musicAuthor;
    if (subtitleCount != null) result.subtitleCount = subtitleCount;
    return result;
  }

  Metadata._();

  factory Metadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Metadata()..mergeFromBuffer(data, registry);
  factory Metadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Metadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Metadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: Metadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aE<MediaKind>(2, _omitFieldNames ? '' : 'kind',
        enumValues: MediaKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aOM<Author>(5, _omitFieldNames ? '' : 'author',
        subBuilder: Author.$_createMessage)
    ..aOM<Image>(6, _omitFieldNames ? '' : 'cover',
        subBuilder: Image.$_createMessage)
    ..aOM<Image>(7, _omitFieldNames ? '' : 'dynamicCover',
        subBuilder: Image.$_createMessage)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'durationMs', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(9, _omitFieldNames ? '' : 'createdAt')
    ..aOB(10, _omitFieldNames ? '' : 'isLive')
    ..a<$fixnum.Int64>(
        11, _omitFieldNames ? '' : 'viewCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        12, _omitFieldNames ? '' : 'likeCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        13, _omitFieldNames ? '' : 'commentCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        14, _omitFieldNames ? '' : 'shareCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        15, _omitFieldNames ? '' : 'collectCount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        16, _omitFieldNames ? '' : 'concurrentViewers', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(17, _omitFieldNames ? '' : 'musicTitle')
    ..aOS(18, _omitFieldNames ? '' : 'musicAuthor')
    ..aI(19, _omitFieldNames ? '' : 'subtitleCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Metadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Metadata copyWith(void Function(Metadata) updates) =>
      super.copyWith((message) => updates(message as Metadata)) as Metadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Metadata() / Metadata.new instead')
  static Metadata create() => Metadata._();
  static $pb.GeneratedMessage $_createMessage() => Metadata._();
  @$core.override
  Metadata createEmptyInstance() => Metadata._();
  @$core.pragma('dart2js:noInline')
  static Metadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Metadata>(Metadata.$_createMessage);
  static Metadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  MediaKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(MediaKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  Author get author => $_getN(4);
  @$pb.TagNumber(5)
  set author(Author value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAuthor() => $_has(4);
  @$pb.TagNumber(5)
  void clearAuthor() => $_clearField(5);
  @$pb.TagNumber(5)
  Author ensureAuthor() => $_ensure(4);

  @$pb.TagNumber(6)
  Image get cover => $_getN(5);
  @$pb.TagNumber(6)
  set cover(Image value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCover() => $_has(5);
  @$pb.TagNumber(6)
  void clearCover() => $_clearField(6);
  @$pb.TagNumber(6)
  Image ensureCover() => $_ensure(5);

  @$pb.TagNumber(7)
  Image get dynamicCover => $_getN(6);
  @$pb.TagNumber(7)
  set dynamicCover(Image value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasDynamicCover() => $_has(6);
  @$pb.TagNumber(7)
  void clearDynamicCover() => $_clearField(7);
  @$pb.TagNumber(7)
  Image ensureDynamicCover() => $_ensure(6);

  @$pb.TagNumber(8)
  $fixnum.Int64 get durationMs => $_getI64(7);
  @$pb.TagNumber(8)
  set durationMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDurationMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearDurationMs() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get createdAt => $_getI64(8);
  @$pb.TagNumber(9)
  set createdAt($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCreatedAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreatedAt() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get isLive => $_getBF(9);
  @$pb.TagNumber(10)
  set isLive($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasIsLive() => $_has(9);
  @$pb.TagNumber(10)
  void clearIsLive() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get viewCount => $_getI64(10);
  @$pb.TagNumber(11)
  set viewCount($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasViewCount() => $_has(10);
  @$pb.TagNumber(11)
  void clearViewCount() => $_clearField(11);

  @$pb.TagNumber(12)
  $fixnum.Int64 get likeCount => $_getI64(11);
  @$pb.TagNumber(12)
  set likeCount($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasLikeCount() => $_has(11);
  @$pb.TagNumber(12)
  void clearLikeCount() => $_clearField(12);

  @$pb.TagNumber(13)
  $fixnum.Int64 get commentCount => $_getI64(12);
  @$pb.TagNumber(13)
  set commentCount($fixnum.Int64 value) => $_setInt64(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCommentCount() => $_has(12);
  @$pb.TagNumber(13)
  void clearCommentCount() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get shareCount => $_getI64(13);
  @$pb.TagNumber(14)
  set shareCount($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasShareCount() => $_has(13);
  @$pb.TagNumber(14)
  void clearShareCount() => $_clearField(14);

  @$pb.TagNumber(15)
  $fixnum.Int64 get collectCount => $_getI64(14);
  @$pb.TagNumber(15)
  set collectCount($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(15)
  $core.bool hasCollectCount() => $_has(14);
  @$pb.TagNumber(15)
  void clearCollectCount() => $_clearField(15);

  @$pb.TagNumber(16)
  $fixnum.Int64 get concurrentViewers => $_getI64(15);
  @$pb.TagNumber(16)
  set concurrentViewers($fixnum.Int64 value) => $_setInt64(15, value);
  @$pb.TagNumber(16)
  $core.bool hasConcurrentViewers() => $_has(15);
  @$pb.TagNumber(16)
  void clearConcurrentViewers() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get musicTitle => $_getSZ(16);
  @$pb.TagNumber(17)
  set musicTitle($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasMusicTitle() => $_has(16);
  @$pb.TagNumber(17)
  void clearMusicTitle() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get musicAuthor => $_getSZ(17);
  @$pb.TagNumber(18)
  set musicAuthor($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasMusicAuthor() => $_has(17);
  @$pb.TagNumber(18)
  void clearMusicAuthor() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.int get subtitleCount => $_getIZ(18);
  @$pb.TagNumber(19)
  set subtitleCount($core.int value) => $_setUnsignedInt32(18, value);
  @$pb.TagNumber(19)
  $core.bool hasSubtitleCount() => $_has(18);
  @$pb.TagNumber(19)
  void clearSubtitleCount() => $_clearField(19);
}

class Variant extends $pb.GeneratedMessage {
  factory Variant({
    StreamFormat? format,
    $core.String? quality,
    $core.String? codec,
    $core.int? width,
    $core.int? height,
    $fixnum.Int64? bitrate,
    $core.bool? audioOnly,
    $core.bool? watermarked,
    $core.bool? headersRequired,
  }) {
    final result = Variant._();
    if (format != null) result.format = format;
    if (quality != null) result.quality = quality;
    if (codec != null) result.codec = codec;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    if (bitrate != null) result.bitrate = bitrate;
    if (audioOnly != null) result.audioOnly = audioOnly;
    if (watermarked != null) result.watermarked = watermarked;
    if (headersRequired != null) result.headersRequired = headersRequired;
    return result;
  }

  Variant._();

  factory Variant.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Variant()..mergeFromBuffer(data, registry);
  factory Variant.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Variant()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Variant',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: Variant.$_createMessage)
    ..aE<StreamFormat>(1, _omitFieldNames ? '' : 'format',
        enumValues: StreamFormat.values)
    ..aOS(2, _omitFieldNames ? '' : 'quality')
    ..aOS(3, _omitFieldNames ? '' : 'codec')
    ..aI(4, _omitFieldNames ? '' : 'width', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'height', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(6, _omitFieldNames ? '' : 'bitrate', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(7, _omitFieldNames ? '' : 'audioOnly')
    ..aOB(8, _omitFieldNames ? '' : 'watermarked')
    ..aOB(9, _omitFieldNames ? '' : 'headersRequired')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Variant clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Variant copyWith(void Function(Variant) updates) =>
      super.copyWith((message) => updates(message as Variant)) as Variant;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Variant() / Variant.new instead')
  static Variant create() => Variant._();
  static $pb.GeneratedMessage $_createMessage() => Variant._();
  @$core.override
  Variant createEmptyInstance() => Variant._();
  @$core.pragma('dart2js:noInline')
  static Variant getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Variant>(Variant.$_createMessage);
  static Variant? _defaultInstance;

  @$pb.TagNumber(1)
  StreamFormat get format => $_getN(0);
  @$pb.TagNumber(1)
  set format(StreamFormat value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFormat() => $_has(0);
  @$pb.TagNumber(1)
  void clearFormat() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get quality => $_getSZ(1);
  @$pb.TagNumber(2)
  set quality($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasQuality() => $_has(1);
  @$pb.TagNumber(2)
  void clearQuality() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get codec => $_getSZ(2);
  @$pb.TagNumber(3)
  set codec($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCodec() => $_has(2);
  @$pb.TagNumber(3)
  void clearCodec() => $_clearField(3);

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
  $fixnum.Int64 get bitrate => $_getI64(5);
  @$pb.TagNumber(6)
  set bitrate($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBitrate() => $_has(5);
  @$pb.TagNumber(6)
  void clearBitrate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get audioOnly => $_getBF(6);
  @$pb.TagNumber(7)
  set audioOnly($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAudioOnly() => $_has(6);
  @$pb.TagNumber(7)
  void clearAudioOnly() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get watermarked => $_getBF(7);
  @$pb.TagNumber(8)
  set watermarked($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasWatermarked() => $_has(7);
  @$pb.TagNumber(8)
  void clearWatermarked() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get headersRequired => $_getBF(8);
  @$pb.TagNumber(9)
  set headersRequired($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasHeadersRequired() => $_has(8);
  @$pb.TagNumber(9)
  void clearHeadersRequired() => $_clearField(9);
}

class ResolveResponse extends $pb.GeneratedMessage {
  factory ResolveResponse({
    Metadata? metadata,
    $core.Iterable<Variant>? variants,
    $0.DiscoveredSource? source,
  }) {
    final result = ResolveResponse._();
    if (metadata != null) result.metadata = metadata;
    if (variants != null) result.variants.addAll(variants);
    if (source != null) result.source = source;
    return result;
  }

  ResolveResponse._();

  factory ResolveResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveResponse()..mergeFromBuffer(data, registry);
  factory ResolveResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: ResolveResponse.$_createMessage)
    ..aOM<Metadata>(1, _omitFieldNames ? '' : 'metadata',
        subBuilder: Metadata.$_createMessage)
    ..pPM<Variant>(2, _omitFieldNames ? '' : 'variants',
        subBuilder: Variant.$_createMessage)
    ..aOM<$0.DiscoveredSource>(3, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveResponse copyWith(void Function(ResolveResponse) updates) =>
      super.copyWith((message) => updates(message as ResolveResponse))
          as ResolveResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ResolveResponse() / ResolveResponse.new instead')
  static ResolveResponse create() => ResolveResponse._();
  static $pb.GeneratedMessage $_createMessage() => ResolveResponse._();
  @$core.override
  ResolveResponse createEmptyInstance() => ResolveResponse._();
  @$core.pragma('dart2js:noInline')
  static ResolveResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResolveResponse>(
          ResolveResponse.$_createMessage);
  static ResolveResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Metadata get metadata => $_getN(0);
  @$pb.TagNumber(1)
  set metadata(Metadata value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMetadata() => $_has(0);
  @$pb.TagNumber(1)
  void clearMetadata() => $_clearField(1);
  @$pb.TagNumber(1)
  Metadata ensureMetadata() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<Variant> get variants => $_getList(1);

  @$pb.TagNumber(3)
  $0.DiscoveredSource get source => $_getN(2);
  @$pb.TagNumber(3)
  set source($0.DiscoveredSource value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSource() => $_has(2);
  @$pb.TagNumber(3)
  void clearSource() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.DiscoveredSource ensureSource() => $_ensure(2);
}

class GetUserRequest extends $pb.GeneratedMessage {
  factory GetUserRequest({
    $core.String? resource,
    $core.String? instanceName,
    $core.bool? shared,
  }) {
    final result = GetUserRequest._();
    if (resource != null) result.resource = resource;
    if (instanceName != null) result.instanceName = instanceName;
    if (shared != null) result.shared = shared;
    return result;
  }

  GetUserRequest._();

  factory GetUserRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUserRequest()..mergeFromBuffer(data, registry);
  factory GetUserRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUserRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUserRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: GetUserRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'resource')
    ..aOS(2, _omitFieldNames ? '' : 'instanceName')
    ..aOB(3, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUserRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUserRequest copyWith(void Function(GetUserRequest) updates) =>
      super.copyWith((message) => updates(message as GetUserRequest))
          as GetUserRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetUserRequest() / GetUserRequest.new instead')
  static GetUserRequest create() => GetUserRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetUserRequest._();
  @$core.override
  GetUserRequest createEmptyInstance() => GetUserRequest._();
  @$core.pragma('dart2js:noInline')
  static GetUserRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetUserRequest>(
          GetUserRequest.$_createMessage);
  static GetUserRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get resource => $_getSZ(0);
  @$pb.TagNumber(1)
  set resource($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasResource() => $_has(0);
  @$pb.TagNumber(1)
  void clearResource() => $_clearField(1);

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

class GetUserResponse extends $pb.GeneratedMessage {
  factory GetUserResponse({
    $core.String? secUid,
    $0.DiscoveredSource? source,
  }) {
    final result = GetUserResponse._();
    if (secUid != null) result.secUid = secUid;
    if (source != null) result.source = source;
    return result;
  }

  GetUserResponse._();

  factory GetUserResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUserResponse()..mergeFromBuffer(data, registry);
  factory GetUserResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUserResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUserResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: GetUserResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'secUid')
    ..aOM<$0.DiscoveredSource>(2, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUserResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUserResponse copyWith(void Function(GetUserResponse) updates) =>
      super.copyWith((message) => updates(message as GetUserResponse))
          as GetUserResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetUserResponse() / GetUserResponse.new instead')
  static GetUserResponse create() => GetUserResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetUserResponse._();
  @$core.override
  GetUserResponse createEmptyInstance() => GetUserResponse._();
  @$core.pragma('dart2js:noInline')
  static GetUserResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetUserResponse>(
          GetUserResponse.$_createMessage);
  static GetUserResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get secUid => $_getSZ(0);
  @$pb.TagNumber(1)
  set secUid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSecUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearSecUid() => $_clearField(1);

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

class ListUserPostsRequest extends $pb.GeneratedMessage {
  factory ListUserPostsRequest({
    $core.String? secUid,
    $core.String? cursor,
    $core.int? pageSize,
    $core.String? instanceName,
    $core.bool? shared,
  }) {
    final result = ListUserPostsRequest._();
    if (secUid != null) result.secUid = secUid;
    if (cursor != null) result.cursor = cursor;
    if (pageSize != null) result.pageSize = pageSize;
    if (instanceName != null) result.instanceName = instanceName;
    if (shared != null) result.shared = shared;
    return result;
  }

  ListUserPostsRequest._();

  factory ListUserPostsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUserPostsRequest()..mergeFromBuffer(data, registry);
  factory ListUserPostsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUserPostsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListUserPostsRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: ListUserPostsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'secUid')
    ..aOS(2, _omitFieldNames ? '' : 'cursor')
    ..aI(3, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'instanceName')
    ..aOB(5, _omitFieldNames ? '' : 'shared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUserPostsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUserPostsRequest copyWith(void Function(ListUserPostsRequest) updates) =>
      super.copyWith((message) => updates(message as ListUserPostsRequest))
          as ListUserPostsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListUserPostsRequest() / ListUserPostsRequest.new instead')
  static ListUserPostsRequest create() => ListUserPostsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListUserPostsRequest._();
  @$core.override
  ListUserPostsRequest createEmptyInstance() => ListUserPostsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListUserPostsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListUserPostsRequest>(
          ListUserPostsRequest.$_createMessage);
  static ListUserPostsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get secUid => $_getSZ(0);
  @$pb.TagNumber(1)
  set secUid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSecUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearSecUid() => $_clearField(1);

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

class ListItem extends $pb.GeneratedMessage {
  factory ListItem({
    $core.String? videoId,
    $core.String? title,
    Author? author,
    Image? cover,
    $fixnum.Int64? durationMs,
    $fixnum.Int64? createdAt,
    $0.DiscoveredSource? source,
  }) {
    final result = ListItem._();
    if (videoId != null) result.videoId = videoId;
    if (title != null) result.title = title;
    if (author != null) result.author = author;
    if (cover != null) result.cover = cover;
    if (durationMs != null) result.durationMs = durationMs;
    if (createdAt != null) result.createdAt = createdAt;
    if (source != null) result.source = source;
    return result;
  }

  ListItem._();

  factory ListItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListItem()..mergeFromBuffer(data, registry);
  factory ListItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListItem',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: ListItem.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'videoId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOM<Author>(3, _omitFieldNames ? '' : 'author',
        subBuilder: Author.$_createMessage)
    ..aOM<Image>(4, _omitFieldNames ? '' : 'cover',
        subBuilder: Image.$_createMessage)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'durationMs', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(6, _omitFieldNames ? '' : 'createdAt')
    ..aOM<$0.DiscoveredSource>(7, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListItem copyWith(void Function(ListItem) updates) =>
      super.copyWith((message) => updates(message as ListItem)) as ListItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListItem() / ListItem.new instead')
  static ListItem create() => ListItem._();
  static $pb.GeneratedMessage $_createMessage() => ListItem._();
  @$core.override
  ListItem createEmptyInstance() => ListItem._();
  @$core.pragma('dart2js:noInline')
  static ListItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListItem>(ListItem.$_createMessage);
  static ListItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get videoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set videoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVideoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearVideoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  Author get author => $_getN(2);
  @$pb.TagNumber(3)
  set author(Author value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasAuthor() => $_has(2);
  @$pb.TagNumber(3)
  void clearAuthor() => $_clearField(3);
  @$pb.TagNumber(3)
  Author ensureAuthor() => $_ensure(2);

  @$pb.TagNumber(4)
  Image get cover => $_getN(3);
  @$pb.TagNumber(4)
  set cover(Image value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCover() => $_has(3);
  @$pb.TagNumber(4)
  void clearCover() => $_clearField(4);
  @$pb.TagNumber(4)
  Image ensureCover() => $_ensure(3);

  @$pb.TagNumber(5)
  $fixnum.Int64 get durationMs => $_getI64(4);
  @$pb.TagNumber(5)
  set durationMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDurationMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearDurationMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get createdAt => $_getI64(5);
  @$pb.TagNumber(6)
  set createdAt($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedAt() => $_clearField(6);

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

class ListUserPostsResponse extends $pb.GeneratedMessage {
  factory ListUserPostsResponse({
    $core.Iterable<ListItem>? items,
    $core.String? cursor,
    $core.bool? hasMore,
    $0.DiscoveredSource? source,
  }) {
    final result = ListUserPostsResponse._();
    if (items != null) result.items.addAll(items);
    if (cursor != null) result.cursor = cursor;
    if (hasMore != null) result.hasMore = hasMore;
    if (source != null) result.source = source;
    return result;
  }

  ListUserPostsResponse._();

  factory ListUserPostsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUserPostsResponse()..mergeFromBuffer(data, registry);
  factory ListUserPostsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUserPostsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListUserPostsResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'synctv.provider.tiktok'),
      createEmptyInstance: ListUserPostsResponse.$_createMessage)
    ..pPM<ListItem>(1, _omitFieldNames ? '' : 'items',
        subBuilder: ListItem.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'cursor')
    ..aOB(3, _omitFieldNames ? '' : 'hasMore')
    ..aOM<$0.DiscoveredSource>(4, _omitFieldNames ? '' : 'source',
        subBuilder: $0.DiscoveredSource.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUserPostsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUserPostsResponse copyWith(
          void Function(ListUserPostsResponse) updates) =>
      super.copyWith((message) => updates(message as ListUserPostsResponse))
          as ListUserPostsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListUserPostsResponse() / ListUserPostsResponse.new instead')
  static ListUserPostsResponse create() => ListUserPostsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListUserPostsResponse._();
  @$core.override
  ListUserPostsResponse createEmptyInstance() => ListUserPostsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListUserPostsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListUserPostsResponse>(
          ListUserPostsResponse.$_createMessage);
  static ListUserPostsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ListItem> get items => $_getList(0);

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

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

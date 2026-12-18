// This is a generated file - do not edit.
//
// Generated from proto/playback_provider/cloudreve.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class CloudreveHlsResourceKind extends $pb.ProtobufEnum {
  static const CloudreveHlsResourceKind
      CLOUDREVE_HLS_RESOURCE_KIND_UNSPECIFIED = CloudreveHlsResourceKind._(
          0, _omitEnumNames ? '' : 'CLOUDREVE_HLS_RESOURCE_KIND_UNSPECIFIED');
  static const CloudreveHlsResourceKind CLOUDREVE_HLS_RESOURCE_KIND_MEDIA =
      CloudreveHlsResourceKind._(
          1, _omitEnumNames ? '' : 'CLOUDREVE_HLS_RESOURCE_KIND_MEDIA');
  static const CloudreveHlsResourceKind CLOUDREVE_HLS_RESOURCE_KIND_MANIFEST =
      CloudreveHlsResourceKind._(
          2, _omitEnumNames ? '' : 'CLOUDREVE_HLS_RESOURCE_KIND_MANIFEST');

  static const $core.List<CloudreveHlsResourceKind> values =
      <CloudreveHlsResourceKind>[
    CLOUDREVE_HLS_RESOURCE_KIND_UNSPECIFIED,
    CLOUDREVE_HLS_RESOURCE_KIND_MEDIA,
    CLOUDREVE_HLS_RESOURCE_KIND_MANIFEST,
  ];

  static final $core.List<CloudreveHlsResourceKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CloudreveHlsResourceKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CloudreveHlsResourceKind._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');

// This is a generated file - do not edit.
//
// Generated from proto/playback_provider/cloudreve.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

import 'common.pbjson.dart' as $0;

@$core.Deprecated('Use cloudreveHlsResourceKindDescriptor instead')
const CloudreveHlsResourceKind$json = {
  '1': 'CloudreveHlsResourceKind',
  '2': [
    {'1': 'CLOUDREVE_HLS_RESOURCE_KIND_UNSPECIFIED', '2': 0},
    {'1': 'CLOUDREVE_HLS_RESOURCE_KIND_MEDIA', '2': 1},
    {'1': 'CLOUDREVE_HLS_RESOURCE_KIND_MANIFEST', '2': 2},
  ],
};

/// Descriptor for `CloudreveHlsResourceKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List cloudreveHlsResourceKindDescriptor = $convert.base64Decode(
    'ChhDbG91ZHJldmVIbHNSZXNvdXJjZUtpbmQSKwonQ0xPVURSRVZFX0hMU19SRVNPVVJDRV9LSU'
    '5EX1VOU1BFQ0lGSUVEEAASJQohQ0xPVURSRVZFX0hMU19SRVNPVVJDRV9LSU5EX01FRElBEAES'
    'KAokQ0xPVURSRVZFX0hMU19SRVNPVVJDRV9LSU5EX01BTklGRVNUEAI=');

@$core.Deprecated('Use getCloudreveResourceRequestDescriptor instead')
const GetCloudreveResourceRequest$json = {
  '1': 'GetCloudreveResourceRequest',
  '2': [
    {'1': 'version', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'version'},
    {'1': 'mode_name', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'modeName'},
    {'1': 'media_index', '3': 3, '4': 1, '5': 13, '10': 'mediaIndex'},
    {'1': 'sig', '3': 4, '4': 1, '5': 9, '8': {}, '10': 'sig'},
    {'1': 'uid', '3': 5, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'rid', '3': 6, '4': 1, '5': 9, '8': {}, '10': 'rid'},
    {'1': 'exp', '3': 7, '4': 1, '5': 3, '10': 'exp'},
    {'1': 'range', '3': 8, '4': 1, '5': 9, '9': 0, '10': 'range', '17': true},
    {'1': 'head', '3': 9, '4': 1, '5': 8, '10': 'head'},
  ],
  '8': [
    {'1': '_range'},
  ],
};

/// Descriptor for `GetCloudreveResourceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCloudreveResourceRequestDescriptor = $convert.base64Decode(
    'ChtHZXRDbG91ZHJldmVSZXNvdXJjZVJlcXVlc3QSIQoHdmVyc2lvbhgBIAEoCUIHukgEcgIQAV'
    'IHdmVyc2lvbhIkCgltb2RlX25hbWUYAiABKAlCB7pIBHICEAFSCG1vZGVOYW1lEh8KC21lZGlh'
    'X2luZGV4GAMgASgNUgptZWRpYUluZGV4EhkKA3NpZxgEIAEoCUIHukgEcgIQAVIDc2lnEhkKA3'
    'VpZBgFIAEoCUIHukgEcgIQAVIDdWlkEhkKA3JpZBgGIAEoCUIHukgEcgIQAVIDcmlkEhAKA2V4'
    'cBgHIAEoA1IDZXhwEhkKBXJhbmdlGAggASgJSABSBXJhbmdliAEBEhIKBGhlYWQYCSABKAhSBG'
    'hlYWRCCAoGX3Jhbmdl');

@$core.Deprecated('Use cloudreveResourceResponseDescriptor instead')
const CloudreveResourceResponse$json = {
  '1': 'CloudreveResourceResponse',
  '2': [
    {
      '1': 'chunk',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.synctv.playback_provider.common.StreamChunk',
      '10': 'chunk'
    },
  ],
};

/// Descriptor for `CloudreveResourceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cloudreveResourceResponseDescriptor =
    $convert.base64Decode(
        'ChlDbG91ZHJldmVSZXNvdXJjZVJlc3BvbnNlEkIKBWNodW5rGAEgASgLMiwuc3luY3R2LnBsYX'
        'liYWNrX3Byb3ZpZGVyLmNvbW1vbi5TdHJlYW1DaHVua1IFY2h1bms=');

@$core.Deprecated('Use getCloudreveHlsManifestRequestDescriptor instead')
const GetCloudreveHlsManifestRequest$json = {
  '1': 'GetCloudreveHlsManifestRequest',
  '2': [
    {'1': 'version', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'version'},
    {'1': 'mode_name', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'modeName'},
    {'1': 'media_index', '3': 3, '4': 1, '5': 13, '10': 'mediaIndex'},
    {'1': 'sig', '3': 4, '4': 1, '5': 9, '8': {}, '10': 'sig'},
    {'1': 'uid', '3': 5, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'rid', '3': 6, '4': 1, '5': 9, '8': {}, '10': 'rid'},
    {'1': 'exp', '3': 7, '4': 1, '5': 3, '10': 'exp'},
    {'1': 'head', '3': 8, '4': 1, '5': 8, '10': 'head'},
  ],
};

/// Descriptor for `GetCloudreveHlsManifestRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCloudreveHlsManifestRequestDescriptor = $convert.base64Decode(
    'Ch5HZXRDbG91ZHJldmVIbHNNYW5pZmVzdFJlcXVlc3QSIQoHdmVyc2lvbhgBIAEoCUIHukgEcg'
    'IQAVIHdmVyc2lvbhIkCgltb2RlX25hbWUYAiABKAlCB7pIBHICEAFSCG1vZGVOYW1lEh8KC21l'
    'ZGlhX2luZGV4GAMgASgNUgptZWRpYUluZGV4EhkKA3NpZxgEIAEoCUIHukgEcgIQAVIDc2lnEh'
    'kKA3VpZBgFIAEoCUIHukgEcgIQAVIDdWlkEhkKA3JpZBgGIAEoCUIHukgEcgIQAVIDcmlkEhAK'
    'A2V4cBgHIAEoA1IDZXhwEhIKBGhlYWQYCCABKAhSBGhlYWQ=');

@$core.Deprecated('Use cloudreveHlsManifestResponseDescriptor instead')
const CloudreveHlsManifestResponse$json = {
  '1': 'CloudreveHlsManifestResponse',
  '2': [
    {
      '1': 'chunk',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.synctv.playback_provider.common.StreamChunk',
      '10': 'chunk'
    },
  ],
};

/// Descriptor for `CloudreveHlsManifestResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cloudreveHlsManifestResponseDescriptor =
    $convert.base64Decode(
        'ChxDbG91ZHJldmVIbHNNYW5pZmVzdFJlc3BvbnNlEkIKBWNodW5rGAEgASgLMiwuc3luY3R2Ln'
        'BsYXliYWNrX3Byb3ZpZGVyLmNvbW1vbi5TdHJlYW1DaHVua1IFY2h1bms=');

@$core.Deprecated('Use getCloudreveHlsResourceRequestDescriptor instead')
const GetCloudreveHlsResourceRequest$json = {
  '1': 'GetCloudreveHlsResourceRequest',
  '2': [
    {'1': 'version', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'version'},
    {'1': 'target_url', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'targetUrl'},
    {'1': 'sig', '3': 3, '4': 1, '5': 9, '8': {}, '10': 'sig'},
    {'1': 'uid', '3': 4, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'rid', '3': 5, '4': 1, '5': 9, '8': {}, '10': 'rid'},
    {'1': 'exp', '3': 6, '4': 1, '5': 3, '10': 'exp'},
    {'1': 'range', '3': 7, '4': 1, '5': 9, '9': 0, '10': 'range', '17': true},
    {'1': 'head', '3': 8, '4': 1, '5': 8, '10': 'head'},
    {'1': 'mode_name', '3': 9, '4': 1, '5': 9, '8': {}, '10': 'modeName'},
    {'1': 'media_index', '3': 10, '4': 1, '5': 13, '10': 'mediaIndex'},
    {
      '1': 'resource_kind',
      '3': 11,
      '4': 1,
      '5': 14,
      '6': '.synctv.playback_provider.cloudreve.CloudreveHlsResourceKind',
      '8': {},
      '10': 'resourceKind'
    },
  ],
  '8': [
    {'1': '_range'},
  ],
};

/// Descriptor for `GetCloudreveHlsResourceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCloudreveHlsResourceRequestDescriptor = $convert.base64Decode(
    'Ch5HZXRDbG91ZHJldmVIbHNSZXNvdXJjZVJlcXVlc3QSIQoHdmVyc2lvbhgBIAEoCUIHukgEcg'
    'IQAVIHdmVyc2lvbhImCgp0YXJnZXRfdXJsGAIgASgJQge6SARyAhABUgl0YXJnZXRVcmwSGQoD'
    'c2lnGAMgASgJQge6SARyAhABUgNzaWcSGQoDdWlkGAQgASgJQge6SARyAhABUgN1aWQSGQoDcm'
    'lkGAUgASgJQge6SARyAhABUgNyaWQSEAoDZXhwGAYgASgDUgNleHASGQoFcmFuZ2UYByABKAlI'
    'AFIFcmFuZ2WIAQESEgoEaGVhZBgIIAEoCFIEaGVhZBIkCgltb2RlX25hbWUYCSABKAlCB7pIBH'
    'ICEAFSCG1vZGVOYW1lEh8KC21lZGlhX2luZGV4GAogASgNUgptZWRpYUluZGV4EmsKDXJlc291'
    'cmNlX2tpbmQYCyABKA4yPC5zeW5jdHYucGxheWJhY2tfcHJvdmlkZXIuY2xvdWRyZXZlLkNsb3'
    'VkcmV2ZUhsc1Jlc291cmNlS2luZEIIukgFggECEAFSDHJlc291cmNlS2luZEIICgZfcmFuZ2U=');

@$core.Deprecated('Use cloudreveHlsResourceResponseDescriptor instead')
const CloudreveHlsResourceResponse$json = {
  '1': 'CloudreveHlsResourceResponse',
  '2': [
    {
      '1': 'chunk',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.synctv.playback_provider.common.StreamChunk',
      '10': 'chunk'
    },
  ],
};

/// Descriptor for `CloudreveHlsResourceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cloudreveHlsResourceResponseDescriptor =
    $convert.base64Decode(
        'ChxDbG91ZHJldmVIbHNSZXNvdXJjZVJlc3BvbnNlEkIKBWNodW5rGAEgASgLMiwuc3luY3R2Ln'
        'BsYXliYWNrX3Byb3ZpZGVyLmNvbW1vbi5TdHJlYW1DaHVua1IFY2h1bms=');

@$core.Deprecated('Use getCloudreveSubtitleRequestDescriptor instead')
const GetCloudreveSubtitleRequest$json = {
  '1': 'GetCloudreveSubtitleRequest',
  '2': [
    {'1': 'version', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'version'},
    {'1': 'mode_name', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'modeName'},
    {'1': 'subtitle_index', '3': 3, '4': 1, '5': 13, '10': 'subtitleIndex'},
    {'1': 'sig', '3': 4, '4': 1, '5': 9, '8': {}, '10': 'sig'},
    {'1': 'uid', '3': 5, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'rid', '3': 6, '4': 1, '5': 9, '8': {}, '10': 'rid'},
    {'1': 'exp', '3': 7, '4': 1, '5': 3, '10': 'exp'},
  ],
};

/// Descriptor for `GetCloudreveSubtitleRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCloudreveSubtitleRequestDescriptor = $convert.base64Decode(
    'ChtHZXRDbG91ZHJldmVTdWJ0aXRsZVJlcXVlc3QSIQoHdmVyc2lvbhgBIAEoCUIHukgEcgIQAV'
    'IHdmVyc2lvbhIkCgltb2RlX25hbWUYAiABKAlCB7pIBHICEAFSCG1vZGVOYW1lEiUKDnN1YnRp'
    'dGxlX2luZGV4GAMgASgNUg1zdWJ0aXRsZUluZGV4EhkKA3NpZxgEIAEoCUIHukgEcgIQAVIDc2'
    'lnEhkKA3VpZBgFIAEoCUIHukgEcgIQAVIDdWlkEhkKA3JpZBgGIAEoCUIHukgEcgIQAVIDcmlk'
    'EhAKA2V4cBgHIAEoA1IDZXhw');

@$core.Deprecated('Use cloudreveSubtitleResponseDescriptor instead')
const CloudreveSubtitleResponse$json = {
  '1': 'CloudreveSubtitleResponse',
  '2': [
    {
      '1': 'chunk',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.synctv.playback_provider.common.StreamChunk',
      '10': 'chunk'
    },
  ],
};

/// Descriptor for `CloudreveSubtitleResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cloudreveSubtitleResponseDescriptor =
    $convert.base64Decode(
        'ChlDbG91ZHJldmVTdWJ0aXRsZVJlc3BvbnNlEkIKBWNodW5rGAEgASgLMiwuc3luY3R2LnBsYX'
        'liYWNrX3Byb3ZpZGVyLmNvbW1vbi5TdHJlYW1DaHVua1IFY2h1bms=');

const $core.Map<$core.String, $core.dynamic>
    CloudrevePlaybackProviderServiceBase$json = {
  '1': 'CloudrevePlaybackProviderService',
  '2': [
    {
      '1': 'GetResource',
      '2': '.synctv.playback_provider.cloudreve.GetCloudreveResourceRequest',
      '3': '.synctv.playback_provider.cloudreve.CloudreveResourceResponse',
      '6': true
    },
    {
      '1': 'GetHlsManifest',
      '2': '.synctv.playback_provider.cloudreve.GetCloudreveHlsManifestRequest',
      '3': '.synctv.playback_provider.cloudreve.CloudreveHlsManifestResponse',
      '6': true
    },
    {
      '1': 'GetHlsResource',
      '2': '.synctv.playback_provider.cloudreve.GetCloudreveHlsResourceRequest',
      '3': '.synctv.playback_provider.cloudreve.CloudreveHlsResourceResponse',
      '6': true
    },
    {
      '1': 'GetSubtitle',
      '2': '.synctv.playback_provider.cloudreve.GetCloudreveSubtitleRequest',
      '3': '.synctv.playback_provider.cloudreve.CloudreveSubtitleResponse',
      '6': true
    },
  ],
};

@$core.Deprecated('Use cloudrevePlaybackProviderServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    CloudrevePlaybackProviderServiceBase$messageJson = {
  '.synctv.playback_provider.cloudreve.GetCloudreveResourceRequest':
      GetCloudreveResourceRequest$json,
  '.synctv.playback_provider.cloudreve.CloudreveResourceResponse':
      CloudreveResourceResponse$json,
  '.synctv.playback_provider.common.StreamChunk': $0.StreamChunk$json,
  '.synctv.playback_provider.cloudreve.GetCloudreveHlsManifestRequest':
      GetCloudreveHlsManifestRequest$json,
  '.synctv.playback_provider.cloudreve.CloudreveHlsManifestResponse':
      CloudreveHlsManifestResponse$json,
  '.synctv.playback_provider.cloudreve.GetCloudreveHlsResourceRequest':
      GetCloudreveHlsResourceRequest$json,
  '.synctv.playback_provider.cloudreve.CloudreveHlsResourceResponse':
      CloudreveHlsResourceResponse$json,
  '.synctv.playback_provider.cloudreve.GetCloudreveSubtitleRequest':
      GetCloudreveSubtitleRequest$json,
  '.synctv.playback_provider.cloudreve.CloudreveSubtitleResponse':
      CloudreveSubtitleResponse$json,
};

/// Descriptor for `CloudrevePlaybackProviderService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List cloudrevePlaybackProviderServiceDescriptor = $convert.base64Decode(
    'CiBDbG91ZHJldmVQbGF5YmFja1Byb3ZpZGVyU2VydmljZRKPAQoLR2V0UmVzb3VyY2USPy5zeW'
    '5jdHYucGxheWJhY2tfcHJvdmlkZXIuY2xvdWRyZXZlLkdldENsb3VkcmV2ZVJlc291cmNlUmVx'
    'dWVzdBo9LnN5bmN0di5wbGF5YmFja19wcm92aWRlci5jbG91ZHJldmUuQ2xvdWRyZXZlUmVzb3'
    'VyY2VSZXNwb25zZTABEpgBCg5HZXRIbHNNYW5pZmVzdBJCLnN5bmN0di5wbGF5YmFja19wcm92'
    'aWRlci5jbG91ZHJldmUuR2V0Q2xvdWRyZXZlSGxzTWFuaWZlc3RSZXF1ZXN0GkAuc3luY3R2Ln'
    'BsYXliYWNrX3Byb3ZpZGVyLmNsb3VkcmV2ZS5DbG91ZHJldmVIbHNNYW5pZmVzdFJlc3BvbnNl'
    'MAESmAEKDkdldEhsc1Jlc291cmNlEkIuc3luY3R2LnBsYXliYWNrX3Byb3ZpZGVyLmNsb3Vkcm'
    'V2ZS5HZXRDbG91ZHJldmVIbHNSZXNvdXJjZVJlcXVlc3QaQC5zeW5jdHYucGxheWJhY2tfcHJv'
    'dmlkZXIuY2xvdWRyZXZlLkNsb3VkcmV2ZUhsc1Jlc291cmNlUmVzcG9uc2UwARKPAQoLR2V0U3'
    'VidGl0bGUSPy5zeW5jdHYucGxheWJhY2tfcHJvdmlkZXIuY2xvdWRyZXZlLkdldENsb3VkcmV2'
    'ZVN1YnRpdGxlUmVxdWVzdBo9LnN5bmN0di5wbGF5YmFja19wcm92aWRlci5jbG91ZHJldmUuQ2'
    'xvdWRyZXZlU3VidGl0bGVSZXNwb25zZTAB');

// This is a generated file - do not edit.
//
// Generated from traffic.proto.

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

@$core.Deprecated('Use trafficSnapshotDescriptor instead')
const TrafficSnapshot$json = {
  '1': 'TrafficSnapshot',
  '2': [
    {'1': 'total_bytes', '3': 1, '4': 1, '5': 3, '10': 'totalBytes'},
    {'1': 'total_packets', '3': 2, '4': 1, '5': 3, '10': 'totalPackets'},
    {
      '1': 'speed_bytes_per_second',
      '3': 3,
      '4': 1,
      '5': 5,
      '10': 'speedBytesPerSecond'
    },
  ],
};

/// Descriptor for `TrafficSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trafficSnapshotDescriptor = $convert.base64Decode(
    'Cg9UcmFmZmljU25hcHNob3QSHwoLdG90YWxfYnl0ZXMYASABKANSCnRvdGFsQnl0ZXMSIwoNdG'
    '90YWxfcGFja2V0cxgCIAEoA1IMdG90YWxQYWNrZXRzEjMKFnNwZWVkX2J5dGVzX3Blcl9zZWNv'
    'bmQYAyABKAVSE3NwZWVkQnl0ZXNQZXJTZWNvbmQ=');

@$core.Deprecated('Use trafficRecordDescriptor instead')
const TrafficRecord$json = {
  '1': 'TrafficRecord',
  '2': [
    {'1': 'total_bytes', '3': 1, '4': 1, '5': 3, '10': 'totalBytes'},
    {'1': 'total_packets', '3': 2, '4': 1, '5': 3, '10': 'totalPackets'},
  ],
};

/// Descriptor for `TrafficRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trafficRecordDescriptor = $convert.base64Decode(
    'Cg1UcmFmZmljUmVjb3JkEh8KC3RvdGFsX2J5dGVzGAEgASgDUgp0b3RhbEJ5dGVzEiMKDXRvdG'
    'FsX3BhY2tldHMYAiABKANSDHRvdGFsUGFja2V0cw==');

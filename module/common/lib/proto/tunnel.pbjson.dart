// This is a generated file - do not edit.
//
// Generated from tunnel.proto.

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

@$core.Deprecated('Use protocolTypeDescriptor instead')
const ProtocolType$json = {
  '1': 'ProtocolType',
  '2': [
    {'1': 'TCP', '2': 0},
    {'1': 'UDP', '2': 1},
  ],
};

/// Descriptor for `ProtocolType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List protocolTypeDescriptor =
    $convert.base64Decode('CgxQcm90b2NvbFR5cGUSBwoDVENQEAASBwoDVURQEAE=');

@$core.Deprecated('Use bridgeExitReasonDescriptor instead')
const BridgeExitReason$json = {
  '1': 'BridgeExitReason',
  '2': [
    {'1': 'HOST_DISCONNECTED', '2': 0},
    {'1': 'GUEST_DISCONNECTED', '2': 1},
    {'1': 'BRIDGE_ERROR', '2': 2},
    {'1': 'TUNNEL_CLOSED', '2': 3},
    {'1': 'UDP_IDLE_TIMEOUT', '2': 4},
    {'1': 'HOST_MANUAL', '2': 5},
  ],
};

/// Descriptor for `BridgeExitReason`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List bridgeExitReasonDescriptor = $convert.base64Decode(
    'ChBCcmlkZ2VFeGl0UmVhc29uEhUKEUhPU1RfRElTQ09OTkVDVEVEEAASFgoSR1VFU1RfRElTQ0'
    '9OTkVDVEVEEAESEAoMQlJJREdFX0VSUk9SEAISEQoNVFVOTkVMX0NMT1NFRBADEhQKEFVEUF9J'
    'RExFX1RJTUVPVVQQBBIPCgtIT1NUX01BTlVBTBAF');

@$core.Deprecated('Use bridgeExitDataDescriptor instead')
const BridgeExitData$json = {
  '1': 'BridgeExitData',
  '2': [
    {'1': 'timestamp', '3': 1, '4': 1, '5': 3, '10': 'timestamp'},
    {
      '1': 'reason',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.tunnel.BridgeExitReason',
      '10': 'reason'
    },
  ],
};

/// Descriptor for `BridgeExitData`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bridgeExitDataDescriptor = $convert.base64Decode(
    'Cg5CcmlkZ2VFeGl0RGF0YRIcCgl0aW1lc3RhbXAYASABKANSCXRpbWVzdGFtcBIwCgZyZWFzb2'
    '4YAiABKA4yGC50dW5uZWwuQnJpZGdlRXhpdFJlYXNvblIGcmVhc29u');

@$core.Deprecated('Use bridgeSnapshotDescriptor instead')
const BridgeSnapshot$json = {
  '1': 'BridgeSnapshot',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'start_time', '3': 2, '4': 1, '5': 3, '10': 'startTime'},
    {
      '1': 'protocol_type',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.tunnel.ProtocolType',
      '10': 'protocolType'
    },
    {
      '1': 'exit_data',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.tunnel.BridgeExitData',
      '9': 0,
      '10': 'exitData',
      '17': true
    },
    {
      '1': 'host_endpoint',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.address.Address',
      '10': 'hostEndpoint'
    },
    {
      '1': 'guest_endpoint',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.address.Address',
      '10': 'guestEndpoint'
    },
    {
      '1': 'host_to_guest_traffic',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.traffic.TrafficSnapshot',
      '10': 'hostToGuestTraffic'
    },
    {
      '1': 'guest_to_host_traffic',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.traffic.TrafficSnapshot',
      '10': 'guestToHostTraffic'
    },
  ],
  '8': [
    {'1': '_exit_data'},
  ],
};

/// Descriptor for `BridgeSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bridgeSnapshotDescriptor = $convert.base64Decode(
    'Cg5CcmlkZ2VTbmFwc2hvdBIOCgJpZBgBIAEoBVICaWQSHQoKc3RhcnRfdGltZRgCIAEoA1IJc3'
    'RhcnRUaW1lEjkKDXByb3RvY29sX3R5cGUYAyABKA4yFC50dW5uZWwuUHJvdG9jb2xUeXBlUgxw'
    'cm90b2NvbFR5cGUSOAoJZXhpdF9kYXRhGAQgASgLMhYudHVubmVsLkJyaWRnZUV4aXREYXRhSA'
    'BSCGV4aXREYXRhiAEBEjUKDWhvc3RfZW5kcG9pbnQYCCABKAsyEC5hZGRyZXNzLkFkZHJlc3NS'
    'DGhvc3RFbmRwb2ludBI3Cg5ndWVzdF9lbmRwb2ludBgJIAEoCzIQLmFkZHJlc3MuQWRkcmVzc1'
    'INZ3Vlc3RFbmRwb2ludBJLChVob3N0X3RvX2d1ZXN0X3RyYWZmaWMYCiABKAsyGC50cmFmZmlj'
    'LlRyYWZmaWNTbmFwc2hvdFISaG9zdFRvR3Vlc3RUcmFmZmljEksKFWd1ZXN0X3RvX2hvc3RfdH'
    'JhZmZpYxgLIAEoCzIYLnRyYWZmaWMuVHJhZmZpY1NuYXBzaG90UhJndWVzdFRvSG9zdFRyYWZm'
    'aWNCDAoKX2V4aXRfZGF0YQ==');

@$core.Deprecated('Use tunnelTrafficRecordDescriptor instead')
const TunnelTrafficRecord$json = {
  '1': 'TunnelTrafficRecord',
  '2': [
    {
      '1': 'records',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.tunnel.TunnelTrafficPeriodRecord',
      '10': 'records'
    },
  ],
};

/// Descriptor for `TunnelTrafficRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelTrafficRecordDescriptor = $convert.base64Decode(
    'ChNUdW5uZWxUcmFmZmljUmVjb3JkEjsKB3JlY29yZHMYASADKAsyIS50dW5uZWwuVHVubmVsVH'
    'JhZmZpY1BlcmlvZFJlY29yZFIHcmVjb3Jkcw==');

@$core.Deprecated('Use tunnelTrafficPeriodRecordDescriptor instead')
const TunnelTrafficPeriodRecord$json = {
  '1': 'TunnelTrafficPeriodRecord',
  '2': [
    {'1': 'period_index', '3': 1, '4': 1, '5': 5, '10': 'periodIndex'},
    {'1': 'start_time', '3': 2, '4': 1, '5': 3, '10': 'startTime'},
    {'1': 'end_time', '3': 3, '4': 1, '5': 3, '10': 'endTime'},
    {
      '1': 'relay_to_host_traffic',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.traffic.TrafficRecord',
      '10': 'relayToHostTraffic'
    },
    {
      '1': 'host_to_relay_traffic',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.traffic.TrafficRecord',
      '10': 'hostToRelayTraffic'
    },
    {
      '1': 'bridge_traffic_records',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.tunnel.BridgeTrafficRecord',
      '10': 'bridgeTrafficRecords'
    },
  ],
};

/// Descriptor for `TunnelTrafficPeriodRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelTrafficPeriodRecordDescriptor = $convert.base64Decode(
    'ChlUdW5uZWxUcmFmZmljUGVyaW9kUmVjb3JkEiEKDHBlcmlvZF9pbmRleBgBIAEoBVILcGVyaW'
    '9kSW5kZXgSHQoKc3RhcnRfdGltZRgCIAEoA1IJc3RhcnRUaW1lEhkKCGVuZF90aW1lGAMgASgD'
    'UgdlbmRUaW1lEkkKFXJlbGF5X3RvX2hvc3RfdHJhZmZpYxgKIAEoCzIWLnRyYWZmaWMuVHJhZm'
    'ZpY1JlY29yZFIScmVsYXlUb0hvc3RUcmFmZmljEkkKFWhvc3RfdG9fcmVsYXlfdHJhZmZpYxgL'
    'IAEoCzIWLnRyYWZmaWMuVHJhZmZpY1JlY29yZFISaG9zdFRvUmVsYXlUcmFmZmljElEKFmJyaW'
    'RnZV90cmFmZmljX3JlY29yZHMYDiADKAsyGy50dW5uZWwuQnJpZGdlVHJhZmZpY1JlY29yZFIU'
    'YnJpZGdlVHJhZmZpY1JlY29yZHM=');

@$core.Deprecated('Use bridgeTrafficRecordDescriptor instead')
const BridgeTrafficRecord$json = {
  '1': 'BridgeTrafficRecord',
  '2': [
    {'1': 'id', '3': 2, '4': 1, '5': 5, '10': 'id'},
    {
      '1': 'guest_endpoint',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.address.Address',
      '10': 'guestEndpoint'
    },
    {
      '1': 'start_time',
      '3': 4,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'startTime',
      '17': true
    },
    {
      '1': 'end_time',
      '3': 5,
      '4': 1,
      '5': 3,
      '9': 1,
      '10': 'endTime',
      '17': true
    },
    {
      '1': 'host_to_guest_traffic',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.traffic.TrafficRecord',
      '10': 'hostToGuestTraffic'
    },
    {
      '1': 'guest_to_host_traffic',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.traffic.TrafficRecord',
      '10': 'guestToHostTraffic'
    },
  ],
  '8': [
    {'1': '_start_time'},
    {'1': '_end_time'},
  ],
};

/// Descriptor for `BridgeTrafficRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bridgeTrafficRecordDescriptor = $convert.base64Decode(
    'ChNCcmlkZ2VUcmFmZmljUmVjb3JkEg4KAmlkGAIgASgFUgJpZBI3Cg5ndWVzdF9lbmRwb2ludB'
    'gDIAEoCzIQLmFkZHJlc3MuQWRkcmVzc1INZ3Vlc3RFbmRwb2ludBIiCgpzdGFydF90aW1lGAQg'
    'ASgDSABSCXN0YXJ0VGltZYgBARIeCghlbmRfdGltZRgFIAEoA0gBUgdlbmRUaW1liAEBEkkKFW'
    'hvc3RfdG9fZ3Vlc3RfdHJhZmZpYxgKIAEoCzIWLnRyYWZmaWMuVHJhZmZpY1JlY29yZFISaG9z'
    'dFRvR3Vlc3RUcmFmZmljEkkKFWd1ZXN0X3RvX2hvc3RfdHJhZmZpYxgLIAEoCzIWLnRyYWZmaW'
    'MuVHJhZmZpY1JlY29yZFISZ3Vlc3RUb0hvc3RUcmFmZmljQg0KC19zdGFydF90aW1lQgsKCV9l'
    'bmRfdGltZQ==');

@$core.Deprecated('Use tunnelStatusSnapshotDescriptor instead')
const TunnelStatusSnapshot$json = {
  '1': 'TunnelStatusSnapshot',
  '2': [
    {'1': 'timestamp', '3': 5, '4': 1, '5': 3, '10': 'timestamp'},
    {
      '1': 'control_client_endpoint',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.address.Address',
      '9': 0,
      '10': 'controlClientEndpoint',
      '17': true
    },
    {
      '1': 'relay_to_host_traffic',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.traffic.TrafficSnapshot',
      '10': 'relayToHostTraffic'
    },
    {
      '1': 'host_to_relay_traffic',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.traffic.TrafficSnapshot',
      '10': 'hostToRelayTraffic'
    },
    {
      '1': 'bridges',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.tunnel.BridgeSnapshot',
      '10': 'bridges'
    },
    {
      '1': 'inactive_bridges',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.tunnel.BridgeSnapshot',
      '10': 'inactiveBridges'
    },
    {
      '1': 'end_data',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.tunnel.TunnelEndData',
      '9': 1,
      '10': 'endData',
      '17': true
    },
  ],
  '8': [
    {'1': '_control_client_endpoint'},
    {'1': '_end_data'},
  ],
};

/// Descriptor for `TunnelStatusSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelStatusSnapshotDescriptor = $convert.base64Decode(
    'ChRUdW5uZWxTdGF0dXNTbmFwc2hvdBIcCgl0aW1lc3RhbXAYBSABKANSCXRpbWVzdGFtcBJNCh'
    'djb250cm9sX2NsaWVudF9lbmRwb2ludBgHIAEoCzIQLmFkZHJlc3MuQWRkcmVzc0gAUhVjb250'
    'cm9sQ2xpZW50RW5kcG9pbnSIAQESSwoVcmVsYXlfdG9faG9zdF90cmFmZmljGAggASgLMhgudH'
    'JhZmZpYy5UcmFmZmljU25hcHNob3RSEnJlbGF5VG9Ib3N0VHJhZmZpYxJLChVob3N0X3RvX3Jl'
    'bGF5X3RyYWZmaWMYCSABKAsyGC50cmFmZmljLlRyYWZmaWNTbmFwc2hvdFISaG9zdFRvUmVsYX'
    'lUcmFmZmljEjAKB2JyaWRnZXMYCiADKAsyFi50dW5uZWwuQnJpZGdlU25hcHNob3RSB2JyaWRn'
    'ZXMSQQoQaW5hY3RpdmVfYnJpZGdlcxgLIAMoCzIWLnR1bm5lbC5CcmlkZ2VTbmFwc2hvdFIPaW'
    '5hY3RpdmVCcmlkZ2VzEjUKCGVuZF9kYXRhGBQgASgLMhUudHVubmVsLlR1bm5lbEVuZERhdGFI'
    'AVIHZW5kRGF0YYgBAUIaChhfY29udHJvbF9jbGllbnRfZW5kcG9pbnRCCwoJX2VuZF9kYXRh');

@$core.Deprecated('Use tunnelEndDataDescriptor instead')
const TunnelEndData$json = {
  '1': 'TunnelEndData',
  '2': [
    {'1': 'timestamp', '3': 1, '4': 1, '5': 3, '10': 'timestamp'},
    {'1': 'reason', '3': 2, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'disposing', '3': 3, '4': 1, '5': 8, '10': 'disposing'},
  ],
};

/// Descriptor for `TunnelEndData`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelEndDataDescriptor = $convert.base64Decode(
    'Cg1UdW5uZWxFbmREYXRhEhwKCXRpbWVzdGFtcBgBIAEoA1IJdGltZXN0YW1wEhYKBnJlYXNvbh'
    'gCIAEoCVIGcmVhc29uEhwKCWRpc3Bvc2luZxgDIAEoCFIJZGlzcG9zaW5n');

@$core.Deprecated('Use tunnelSummaryDescriptor instead')
const TunnelSummary$json = {
  '1': 'TunnelSummary',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'id', '3': 2, '4': 1, '5': 5, '10': 'id'},
    {'1': 'create_time', '3': 3, '4': 1, '5': 3, '10': 'createTime'},
    {'1': 'guest_port', '3': 12, '4': 1, '5': 5, '10': 'guestPort'},
    {'1': 'has_custom_data', '3': 13, '4': 1, '5': 8, '10': 'hasCustomData'},
    {
      '1': 'relay_to_host_traffic',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.traffic.TrafficSnapshot',
      '10': 'relayToHostTraffic'
    },
    {
      '1': 'host_to_relay_traffic',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.traffic.TrafficSnapshot',
      '10': 'hostToRelayTraffic'
    },
    {
      '1': 'bridges',
      '3': 30,
      '4': 3,
      '5': 11,
      '6': '.tunnel.BridgeSnapshot',
      '10': 'bridges'
    },
    {
      '1': 'end_data',
      '3': 40,
      '4': 1,
      '5': 11,
      '6': '.tunnel.TunnelEndData',
      '9': 0,
      '10': 'endData',
      '17': true
    },
  ],
  '8': [
    {'1': '_end_data'},
  ],
};

/// Descriptor for `TunnelSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelSummaryDescriptor = $convert.base64Decode(
    'Cg1UdW5uZWxTdW1tYXJ5EhAKA2tleRgBIAEoCVIDa2V5Eg4KAmlkGAIgASgFUgJpZBIfCgtjcm'
    'VhdGVfdGltZRgDIAEoA1IKY3JlYXRlVGltZRIdCgpndWVzdF9wb3J0GAwgASgFUglndWVzdFBv'
    'cnQSJgoPaGFzX2N1c3RvbV9kYXRhGA0gASgIUg1oYXNDdXN0b21EYXRhEksKFXJlbGF5X3RvX2'
    'hvc3RfdHJhZmZpYxgUIAEoCzIYLnRyYWZmaWMuVHJhZmZpY1NuYXBzaG90UhJyZWxheVRvSG9z'
    'dFRyYWZmaWMSSwoVaG9zdF90b19yZWxheV90cmFmZmljGBUgASgLMhgudHJhZmZpYy5UcmFmZm'
    'ljU25hcHNob3RSEmhvc3RUb1JlbGF5VHJhZmZpYxIwCgdicmlkZ2VzGB4gAygLMhYudHVubmVs'
    'LkJyaWRnZVNuYXBzaG90UgdicmlkZ2VzEjUKCGVuZF9kYXRhGCggASgLMhUudHVubmVsLlR1bm'
    '5lbEVuZERhdGFIAFIHZW5kRGF0YYgBAUILCglfZW5kX2RhdGE=');

@$core.Deprecated('Use tunnelSummaryListDescriptor instead')
const TunnelSummaryList$json = {
  '1': 'TunnelSummaryList',
  '2': [
    {
      '1': 'tunnels',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.tunnel.TunnelSummary',
      '10': 'tunnels'
    },
  ],
};

/// Descriptor for `TunnelSummaryList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelSummaryListDescriptor = $convert.base64Decode(
    'ChFUdW5uZWxTdW1tYXJ5TGlzdBIvCgd0dW5uZWxzGAEgAygLMhUudHVubmVsLlR1bm5lbFN1bW'
    '1hcnlSB3R1bm5lbHM=');

@$core.Deprecated('Use tunnelInfoListDescriptor instead')
const TunnelInfoList$json = {
  '1': 'TunnelInfoList',
  '2': [
    {
      '1': 'tunnels',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.tunnel.TunnelInfo',
      '10': 'tunnels'
    },
  ],
};

/// Descriptor for `TunnelInfoList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelInfoListDescriptor = $convert.base64Decode(
    'Cg5UdW5uZWxJbmZvTGlzdBIsCgd0dW5uZWxzGAEgAygLMhIudHVubmVsLlR1bm5lbEluZm9SB3'
    'R1bm5lbHM=');

@$core.Deprecated('Use tunnelInfoDescriptor instead')
const TunnelInfo$json = {
  '1': 'TunnelInfo',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'id', '3': 2, '4': 1, '5': 5, '10': 'id'},
    {'1': 'create_time', '3': 3, '4': 1, '5': 3, '10': 'createTime'},
    {'1': 'password', '3': 4, '4': 1, '5': 9, '10': 'password'},
    {'1': 'callback_address', '3': 5, '4': 1, '5': 9, '10': 'callbackAddress'},
    {'1': 'callback_token', '3': 6, '4': 1, '5': 9, '10': 'callbackToken'},
    {'1': 'host_address', '3': 8, '4': 1, '5': 9, '10': 'hostAddress'},
    {'1': 'control_port', '3': 10, '4': 1, '5': 5, '10': 'controlPort'},
    {'1': 'host_port', '3': 11, '4': 1, '5': 5, '10': 'hostPort'},
    {'1': 'guest_port', '3': 12, '4': 1, '5': 5, '10': 'guestPort'},
    {
      '1': 'custom_data',
      '3': 13,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'customData',
      '17': true
    },
    {
      '1': 'protocol_types',
      '3': 14,
      '4': 3,
      '5': 14,
      '6': '.tunnel.ProtocolType',
      '10': 'protocolTypes'
    },
    {
      '1': 'status_snapshot',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.tunnel.TunnelStatusSnapshot',
      '10': 'statusSnapshot'
    },
    {
      '1': 'traffic_record',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.tunnel.TunnelTrafficRecord',
      '10': 'trafficRecord'
    },
    {
      '1': 'end_data',
      '3': 30,
      '4': 1,
      '5': 11,
      '6': '.tunnel.TunnelEndData',
      '9': 1,
      '10': 'endData',
      '17': true
    },
  ],
  '8': [
    {'1': '_custom_data'},
    {'1': '_end_data'},
  ],
};

/// Descriptor for `TunnelInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelInfoDescriptor = $convert.base64Decode(
    'CgpUdW5uZWxJbmZvEhAKA2tleRgBIAEoCVIDa2V5Eg4KAmlkGAIgASgFUgJpZBIfCgtjcmVhdG'
    'VfdGltZRgDIAEoA1IKY3JlYXRlVGltZRIaCghwYXNzd29yZBgEIAEoCVIIcGFzc3dvcmQSKQoQ'
    'Y2FsbGJhY2tfYWRkcmVzcxgFIAEoCVIPY2FsbGJhY2tBZGRyZXNzEiUKDmNhbGxiYWNrX3Rva2'
    'VuGAYgASgJUg1jYWxsYmFja1Rva2VuEiEKDGhvc3RfYWRkcmVzcxgIIAEoCVILaG9zdEFkZHJl'
    'c3MSIQoMY29udHJvbF9wb3J0GAogASgFUgtjb250cm9sUG9ydBIbCglob3N0X3BvcnQYCyABKA'
    'VSCGhvc3RQb3J0Eh0KCmd1ZXN0X3BvcnQYDCABKAVSCWd1ZXN0UG9ydBIkCgtjdXN0b21fZGF0'
    'YRgNIAEoCUgAUgpjdXN0b21EYXRhiAEBEjsKDnByb3RvY29sX3R5cGVzGA4gAygOMhQudHVubm'
    'VsLlByb3RvY29sVHlwZVINcHJvdG9jb2xUeXBlcxJFCg9zdGF0dXNfc25hcHNob3QYFCABKAsy'
    'HC50dW5uZWwuVHVubmVsU3RhdHVzU25hcHNob3RSDnN0YXR1c1NuYXBzaG90EkIKDnRyYWZmaW'
    'NfcmVjb3JkGBUgASgLMhsudHVubmVsLlR1bm5lbFRyYWZmaWNSZWNvcmRSDXRyYWZmaWNSZWNv'
    'cmQSNQoIZW5kX2RhdGEYHiABKAsyFS50dW5uZWwuVHVubmVsRW5kRGF0YUgBUgdlbmREYXRhiA'
    'EBQg4KDF9jdXN0b21fZGF0YUILCglfZW5kX2RhdGE=');

@$core.Deprecated('Use tunnelSecurityConfigDescriptor instead')
const TunnelSecurityConfig$json = {
  '1': 'TunnelSecurityConfig',
  '2': [
    {
      '1': 'block_simultaneous_same_host',
      '3': 1,
      '4': 1,
      '5': 8,
      '10': 'blockSimultaneousSameHost'
    },
    {
      '1': 'allow_whitelist_only',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'allowWhitelistOnly'
    },
    {'1': 'whitelist', '3': 10, '4': 3, '5': 9, '10': 'whitelist'},
    {'1': 'blacklist', '3': 11, '4': 3, '5': 9, '10': 'blacklist'},
  ],
};

/// Descriptor for `TunnelSecurityConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelSecurityConfigDescriptor = $convert.base64Decode(
    'ChRUdW5uZWxTZWN1cml0eUNvbmZpZxI/ChxibG9ja19zaW11bHRhbmVvdXNfc2FtZV9ob3N0GA'
    'EgASgIUhlibG9ja1NpbXVsdGFuZW91c1NhbWVIb3N0EjAKFGFsbG93X3doaXRlbGlzdF9vbmx5'
    'GAIgASgIUhJhbGxvd1doaXRlbGlzdE9ubHkSHAoJd2hpdGVsaXN0GAogAygJUgl3aGl0ZWxpc3'
    'QSHAoJYmxhY2tsaXN0GAsgAygJUglibGFja2xpc3Q=');

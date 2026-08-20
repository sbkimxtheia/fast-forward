// This is a generated file - do not edit.
//
// Generated from message_h2r.proto.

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

@$core.Deprecated('Use h2RControlSocketVerifyPacketDescriptor instead')
const H2RControlSocketVerifyPacket$json = {
  '1': 'H2RControlSocketVerifyPacket',
  '2': [
    {'1': 'client', '3': 1, '4': 1, '5': 9, '10': 'client'},
    {'1': 'session_key', '3': 2, '4': 1, '5': 9, '10': 'sessionKey'},
    {'1': 'password', '3': 3, '4': 1, '5': 9, '10': 'password'},
  ],
};

/// Descriptor for `H2RControlSocketVerifyPacket`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List h2RControlSocketVerifyPacketDescriptor =
    $convert.base64Decode(
        'ChxIMlJDb250cm9sU29ja2V0VmVyaWZ5UGFja2V0EhYKBmNsaWVudBgBIAEoCVIGY2xpZW50Eh'
        '8KC3Nlc3Npb25fa2V5GAIgASgJUgpzZXNzaW9uS2V5EhoKCHBhc3N3b3JkGAMgASgJUghwYXNz'
        'd29yZA==');

@$core.Deprecated('Use h2RHostSocketVerifyPacketDescriptor instead')
const H2RHostSocketVerifyPacket$json = {
  '1': 'H2RHostSocketVerifyPacket',
  '2': [
    {'1': 'paring_code', '3': 1, '4': 1, '5': 9, '10': 'paringCode'},
    {
      '1': 'protocol_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.tunnel.ProtocolType',
      '10': 'protocolType'
    },
    {'1': 'bridge_id', '3': 3, '4': 1, '5': 5, '10': 'bridgeId'},
  ],
};

/// Descriptor for `H2RHostSocketVerifyPacket`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List h2RHostSocketVerifyPacketDescriptor = $convert.base64Decode(
    'ChlIMlJIb3N0U29ja2V0VmVyaWZ5UGFja2V0Eh8KC3BhcmluZ19jb2RlGAEgASgJUgpwYXJpbm'
    'dDb2RlEjkKDXByb3RvY29sX3R5cGUYAiABKA4yFC50dW5uZWwuUHJvdG9jb2xUeXBlUgxwcm90'
    'b2NvbFR5cGUSGwoJYnJpZGdlX2lkGAMgASgFUghicmlkZ2VJZA==');

@$core.Deprecated('Use h2RTunnelControlMessageDescriptor instead')
const H2RTunnelControlMessage$json = {
  '1': 'H2RTunnelControlMessage',
  '2': [
    {'1': 'client', '3': 1, '4': 1, '5': 9, '10': 'client'},
    {'1': 'session_key', '3': 2, '4': 1, '5': 9, '10': 'sessionKey'},
    {'1': 'password', '3': 3, '4': 1, '5': 9, '10': 'password'},
    {'1': 'key', '3': 4, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'tunnel_bridge_stop',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.message_h2r.TunnelBridgeStopPayload',
      '9': 0,
      '10': 'tunnelBridgeStop'
    },
    {
      '1': 'tunnel_stop',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.message_h2r.TunnelStopPayload',
      '9': 0,
      '10': 'tunnelStop'
    },
    {
      '1': 'tunnel_security_config_update',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.message_h2r.TunnelSecurityConfigUpdatePayload',
      '9': 0,
      '10': 'tunnelSecurityConfigUpdate'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `H2RTunnelControlMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List h2RTunnelControlMessageDescriptor = $convert.base64Decode(
    'ChdIMlJUdW5uZWxDb250cm9sTWVzc2FnZRIWCgZjbGllbnQYASABKAlSBmNsaWVudBIfCgtzZX'
    'NzaW9uX2tleRgCIAEoCVIKc2Vzc2lvbktleRIaCghwYXNzd29yZBgDIAEoCVIIcGFzc3dvcmQS'
    'EAoDa2V5GAQgASgJUgNrZXkSVAoSdHVubmVsX2JyaWRnZV9zdG9wGAggASgLMiQubWVzc2FnZV'
    '9oMnIuVHVubmVsQnJpZGdlU3RvcFBheWxvYWRIAFIQdHVubmVsQnJpZGdlU3RvcBJBCgt0dW5u'
    'ZWxfc3RvcBgJIAEoCzIeLm1lc3NhZ2VfaDJyLlR1bm5lbFN0b3BQYXlsb2FkSABSCnR1bm5lbF'
    'N0b3AScwoddHVubmVsX3NlY3VyaXR5X2NvbmZpZ191cGRhdGUYCiABKAsyLi5tZXNzYWdlX2gy'
    'ci5UdW5uZWxTZWN1cml0eUNvbmZpZ1VwZGF0ZVBheWxvYWRIAFIadHVubmVsU2VjdXJpdHlDb2'
    '5maWdVcGRhdGVCCQoHcGF5bG9hZA==');

@$core.Deprecated('Use tunnelStopPayloadDescriptor instead')
const TunnelStopPayload$json = {
  '1': 'TunnelStopPayload',
};

/// Descriptor for `TunnelStopPayload`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelStopPayloadDescriptor =
    $convert.base64Decode('ChFUdW5uZWxTdG9wUGF5bG9hZA==');

@$core.Deprecated('Use tunnelBridgeStopPayloadDescriptor instead')
const TunnelBridgeStopPayload$json = {
  '1': 'TunnelBridgeStopPayload',
  '2': [
    {'1': 'bridge_id', '3': 1, '4': 1, '5': 5, '10': 'bridgeId'},
    {'1': 'ban_host_also', '3': 2, '4': 1, '5': 8, '10': 'banHostAlso'},
  ],
};

/// Descriptor for `TunnelBridgeStopPayload`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelBridgeStopPayloadDescriptor =
    $convert.base64Decode(
        'ChdUdW5uZWxCcmlkZ2VTdG9wUGF5bG9hZBIbCglicmlkZ2VfaWQYASABKAVSCGJyaWRnZUlkEi'
        'IKDWJhbl9ob3N0X2Fsc28YAiABKAhSC2Jhbkhvc3RBbHNv');

@$core.Deprecated('Use tunnelSecurityConfigUpdatePayloadDescriptor instead')
const TunnelSecurityConfigUpdatePayload$json = {
  '1': 'TunnelSecurityConfigUpdatePayload',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'config',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.tunnel.TunnelSecurityConfig',
      '10': 'config'
    },
  ],
};

/// Descriptor for `TunnelSecurityConfigUpdatePayload`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelSecurityConfigUpdatePayloadDescriptor =
    $convert.base64Decode(
        'CiFUdW5uZWxTZWN1cml0eUNvbmZpZ1VwZGF0ZVBheWxvYWQSEAoDa2V5GAEgASgJUgNrZXkSNA'
        'oGY29uZmlnGAIgASgLMhwudHVubmVsLlR1bm5lbFNlY3VyaXR5Q29uZmlnUgZjb25maWc=');

// This is a generated file - do not edit.
//
// Generated from message_r2h.proto.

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

@$core.Deprecated('Use newConnectionRejectionReasonDescriptor instead')
const NewConnectionRejectionReason$json = {
  '1': 'NewConnectionRejectionReason',
  '2': [
    {'1': 'BLACKLISTED', '2': 0},
    {'1': 'NOT_WHITELISTED', '2': 1},
    {'1': 'UNSUPPORTED_PROTOCOL', '2': 2},
    {'1': 'UNKNOWN', '2': 3},
  ],
};

/// Descriptor for `NewConnectionRejectionReason`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List newConnectionRejectionReasonDescriptor =
    $convert.base64Decode(
        'ChxOZXdDb25uZWN0aW9uUmVqZWN0aW9uUmVhc29uEg8KC0JMQUNLTElTVEVEEAASEwoPTk9UX1'
        'dISVRFTElTVEVEEAESGAoUVU5TVVBQT1JURURfUFJPVE9DT0wQAhILCgdVTktOT1dOEAM=');

@$core.Deprecated('Use r2HHostSocketVerifiedPacketDescriptor instead')
const R2HHostSocketVerifiedPacket$json = {
  '1': 'R2HHostSocketVerifiedPacket',
  '2': [
    {'1': 'bridge_id', '3': 1, '4': 1, '5': 5, '10': 'bridgeId'},
  ],
};

/// Descriptor for `R2HHostSocketVerifiedPacket`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List r2HHostSocketVerifiedPacketDescriptor =
    $convert.base64Decode(
        'ChtSMkhIb3N0U29ja2V0VmVyaWZpZWRQYWNrZXQSGwoJYnJpZGdlX2lkGAEgASgFUghicmlkZ2'
        'VJZA==');

@$core.Deprecated('Use r2HControlSocketVerifiedPayloadDescriptor instead')
const R2HControlSocketVerifiedPayload$json = {
  '1': 'R2HControlSocketVerifiedPayload',
  '2': [
    {'1': 'control_port', '3': 1, '4': 1, '5': 13, '10': 'controlPort'},
    {'1': 'host_port', '3': 2, '4': 1, '5': 13, '10': 'hostPort'},
    {'1': 'guest_port', '3': 3, '4': 1, '5': 13, '10': 'guestPort'},
    {
      '1': 'status_snapshot',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.tunnel.TunnelStatusSnapshot',
      '10': 'statusSnapshot'
    },
    {
      '1': 'security_config',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.tunnel.TunnelSecurityConfig',
      '10': 'securityConfig'
    },
  ],
};

/// Descriptor for `R2HControlSocketVerifiedPayload`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List r2HControlSocketVerifiedPayloadDescriptor = $convert.base64Decode(
    'Ch9SMkhDb250cm9sU29ja2V0VmVyaWZpZWRQYXlsb2FkEiEKDGNvbnRyb2xfcG9ydBgBIAEoDV'
    'ILY29udHJvbFBvcnQSGwoJaG9zdF9wb3J0GAIgASgNUghob3N0UG9ydBIdCgpndWVzdF9wb3J0'
    'GAMgASgNUglndWVzdFBvcnQSRQoPc3RhdHVzX3NuYXBzaG90GAUgASgLMhwudHVubmVsLlR1bm'
    '5lbFN0YXR1c1NuYXBzaG90Ug5zdGF0dXNTbmFwc2hvdBJFCg9zZWN1cml0eV9jb25maWcYBiAB'
    'KAsyHC50dW5uZWwuVHVubmVsU2VjdXJpdHlDb25maWdSDnNlY3VyaXR5Q29uZmln');

@$core.Deprecated('Use r2HControlMessageDescriptor instead')
const R2HControlMessage$json = {
  '1': 'R2HControlMessage',
  '2': [
    {
      '1': 'tunnel_status_sync',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.message_r2h.TunnelStatusSyncPayload',
      '9': 0,
      '10': 'tunnelStatusSync'
    },
    {
      '1': 'tunnel_security_config_updated',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.message_r2h.TunnelSecurityConfigUpdatedPayload',
      '9': 0,
      '10': 'tunnelSecurityConfigUpdated'
    },
    {
      '1': 'new_guest_socket',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.message_r2h.NewGuestSocketPayload',
      '9': 0,
      '10': 'newGuestSocket'
    },
    {
      '1': 'new_connection_rejected',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.message_r2h.NewConnectionRejectedPayload',
      '9': 0,
      '10': 'newConnectionRejected'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `R2HControlMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List r2HControlMessageDescriptor = $convert.base64Decode(
    'ChFSMkhDb250cm9sTWVzc2FnZRJUChJ0dW5uZWxfc3RhdHVzX3N5bmMYBSABKAsyJC5tZXNzYW'
    'dlX3IyaC5UdW5uZWxTdGF0dXNTeW5jUGF5bG9hZEgAUhB0dW5uZWxTdGF0dXNTeW5jEnYKHnR1'
    'bm5lbF9zZWN1cml0eV9jb25maWdfdXBkYXRlZBgIIAEoCzIvLm1lc3NhZ2VfcjJoLlR1bm5lbF'
    'NlY3VyaXR5Q29uZmlnVXBkYXRlZFBheWxvYWRIAFIbdHVubmVsU2VjdXJpdHlDb25maWdVcGRh'
    'dGVkEk4KEG5ld19ndWVzdF9zb2NrZXQYCSABKAsyIi5tZXNzYWdlX3IyaC5OZXdHdWVzdFNvY2'
    'tldFBheWxvYWRIAFIObmV3R3Vlc3RTb2NrZXQSYwoXbmV3X2Nvbm5lY3Rpb25fcmVqZWN0ZWQY'
    'CiABKAsyKS5tZXNzYWdlX3IyaC5OZXdDb25uZWN0aW9uUmVqZWN0ZWRQYXlsb2FkSABSFW5ld0'
    'Nvbm5lY3Rpb25SZWplY3RlZEIJCgdwYXlsb2Fk');

@$core.Deprecated('Use tunnelSecurityConfigUpdatedPayloadDescriptor instead')
const TunnelSecurityConfigUpdatedPayload$json = {
  '1': 'TunnelSecurityConfigUpdatedPayload',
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

/// Descriptor for `TunnelSecurityConfigUpdatedPayload`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelSecurityConfigUpdatedPayloadDescriptor =
    $convert.base64Decode(
        'CiJUdW5uZWxTZWN1cml0eUNvbmZpZ1VwZGF0ZWRQYXlsb2FkEhAKA2tleRgBIAEoCVIDa2V5Ej'
        'QKBmNvbmZpZxgCIAEoCzIcLnR1bm5lbC5UdW5uZWxTZWN1cml0eUNvbmZpZ1IGY29uZmln');

@$core.Deprecated('Use newGuestSocketPayloadDescriptor instead')
const NewGuestSocketPayload$json = {
  '1': 'NewGuestSocketPayload',
  '2': [
    {'1': 'pairing_code', '3': 1, '4': 1, '5': 9, '10': 'pairingCode'},
    {
      '1': 'protocol_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.tunnel.ProtocolType',
      '10': 'protocolType'
    },
    {
      '1': 'remote_address',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.address.Address',
      '10': 'remoteAddress'
    },
    {'1': 'bridgeId', '3': 4, '4': 1, '5': 5, '10': 'bridgeId'},
  ],
};

/// Descriptor for `NewGuestSocketPayload`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List newGuestSocketPayloadDescriptor = $convert.base64Decode(
    'ChVOZXdHdWVzdFNvY2tldFBheWxvYWQSIQoMcGFpcmluZ19jb2RlGAEgASgJUgtwYWlyaW5nQ2'
    '9kZRI5Cg1wcm90b2NvbF90eXBlGAIgASgOMhQudHVubmVsLlByb3RvY29sVHlwZVIMcHJvdG9j'
    'b2xUeXBlEjcKDnJlbW90ZV9hZGRyZXNzGAMgASgLMhAuYWRkcmVzcy5BZGRyZXNzUg1yZW1vdG'
    'VBZGRyZXNzEhoKCGJyaWRnZUlkGAQgASgFUghicmlkZ2VJZA==');

@$core.Deprecated('Use tunnelStatusSyncPayloadDescriptor instead')
const TunnelStatusSyncPayload$json = {
  '1': 'TunnelStatusSyncPayload',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.tunnel.TunnelStatusSnapshot',
      '10': 'status'
    },
  ],
};

/// Descriptor for `TunnelStatusSyncPayload`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tunnelStatusSyncPayloadDescriptor =
    $convert.base64Decode(
        'ChdUdW5uZWxTdGF0dXNTeW5jUGF5bG9hZBIQCgNrZXkYASABKAlSA2tleRI0CgZzdGF0dXMYAi'
        'ABKAsyHC50dW5uZWwuVHVubmVsU3RhdHVzU25hcHNob3RSBnN0YXR1cw==');

@$core.Deprecated('Use newConnectionRejectedPayloadDescriptor instead')
const NewConnectionRejectedPayload$json = {
  '1': 'NewConnectionRejectedPayload',
  '2': [
    {
      '1': 'remote_address',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.address.Address',
      '10': 'remoteAddress'
    },
    {
      '1': 'reason',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.message_r2h.NewConnectionRejectionReason',
      '10': 'reason'
    },
    {'1': 'timestamp', '3': 3, '4': 1, '5': 4, '10': 'timestamp'},
  ],
};

/// Descriptor for `NewConnectionRejectedPayload`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List newConnectionRejectedPayloadDescriptor = $convert.base64Decode(
    'ChxOZXdDb25uZWN0aW9uUmVqZWN0ZWRQYXlsb2FkEjcKDnJlbW90ZV9hZGRyZXNzGAEgASgLMh'
    'AuYWRkcmVzcy5BZGRyZXNzUg1yZW1vdGVBZGRyZXNzEkEKBnJlYXNvbhgCIAEoDjIpLm1lc3Nh'
    'Z2VfcjJoLk5ld0Nvbm5lY3Rpb25SZWplY3Rpb25SZWFzb25SBnJlYXNvbhIcCgl0aW1lc3RhbX'
    'AYAyABKARSCXRpbWVzdGFtcA==');

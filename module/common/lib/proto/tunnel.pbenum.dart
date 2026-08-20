// This is a generated file - do not edit.
//
// Generated from tunnel.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class ProtocolType extends $pb.ProtobufEnum {
  static const ProtocolType TCP =
      ProtocolType._(0, _omitEnumNames ? '' : 'TCP');
  static const ProtocolType UDP =
      ProtocolType._(1, _omitEnumNames ? '' : 'UDP');

  static const $core.List<ProtocolType> values = <ProtocolType>[
    TCP,
    UDP,
  ];

  static final $core.List<ProtocolType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ProtocolType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ProtocolType._(super.value, super.name);
}

class BridgeExitReason extends $pb.ProtobufEnum {
  static const BridgeExitReason HOST_DISCONNECTED =
      BridgeExitReason._(0, _omitEnumNames ? '' : 'HOST_DISCONNECTED');
  static const BridgeExitReason GUEST_DISCONNECTED =
      BridgeExitReason._(1, _omitEnumNames ? '' : 'GUEST_DISCONNECTED');
  static const BridgeExitReason BRIDGE_ERROR =
      BridgeExitReason._(2, _omitEnumNames ? '' : 'BRIDGE_ERROR');
  static const BridgeExitReason TUNNEL_CLOSED =
      BridgeExitReason._(3, _omitEnumNames ? '' : 'TUNNEL_CLOSED');
  static const BridgeExitReason UDP_IDLE_TIMEOUT =
      BridgeExitReason._(4, _omitEnumNames ? '' : 'UDP_IDLE_TIMEOUT');
  static const BridgeExitReason HOST_MANUAL =
      BridgeExitReason._(5, _omitEnumNames ? '' : 'HOST_MANUAL');

  static const $core.List<BridgeExitReason> values = <BridgeExitReason>[
    HOST_DISCONNECTED,
    GUEST_DISCONNECTED,
    BRIDGE_ERROR,
    TUNNEL_CLOSED,
    UDP_IDLE_TIMEOUT,
    HOST_MANUAL,
  ];

  static final $core.List<BridgeExitReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static BridgeExitReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BridgeExitReason._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');

// This is a generated file - do not edit.
//
// Generated from message_r2h.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'address.pb.dart' as $1;
import 'message_r2h.pbenum.dart';
import 'tunnel.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'message_r2h.pbenum.dart';

class R2HHostSocketVerifiedPacket extends $pb.GeneratedMessage {
  factory R2HHostSocketVerifiedPacket({
    $core.int? bridgeId,
  }) {
    final result = create();
    if (bridgeId != null) result.bridgeId = bridgeId;
    return result;
  }

  R2HHostSocketVerifiedPacket._();

  factory R2HHostSocketVerifiedPacket.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory R2HHostSocketVerifiedPacket.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'R2HHostSocketVerifiedPacket',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_r2h'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'bridgeId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  R2HHostSocketVerifiedPacket clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  R2HHostSocketVerifiedPacket copyWith(
          void Function(R2HHostSocketVerifiedPacket) updates) =>
      super.copyWith(
              (message) => updates(message as R2HHostSocketVerifiedPacket))
          as R2HHostSocketVerifiedPacket;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static R2HHostSocketVerifiedPacket create() =>
      R2HHostSocketVerifiedPacket._();
  @$core.override
  R2HHostSocketVerifiedPacket createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static R2HHostSocketVerifiedPacket getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<R2HHostSocketVerifiedPacket>(create);
  static R2HHostSocketVerifiedPacket? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get bridgeId => $_getIZ(0);
  @$pb.TagNumber(1)
  set bridgeId($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBridgeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearBridgeId() => $_clearField(1);
}

class R2HControlSocketVerifiedPayload extends $pb.GeneratedMessage {
  factory R2HControlSocketVerifiedPayload({
    $core.int? controlPort,
    $core.int? hostPort,
    $core.int? guestPort,
    $0.TunnelStatusSnapshot? statusSnapshot,
    $0.TunnelSecurityConfig? securityConfig,
  }) {
    final result = create();
    if (controlPort != null) result.controlPort = controlPort;
    if (hostPort != null) result.hostPort = hostPort;
    if (guestPort != null) result.guestPort = guestPort;
    if (statusSnapshot != null) result.statusSnapshot = statusSnapshot;
    if (securityConfig != null) result.securityConfig = securityConfig;
    return result;
  }

  R2HControlSocketVerifiedPayload._();

  factory R2HControlSocketVerifiedPayload.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory R2HControlSocketVerifiedPayload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'R2HControlSocketVerifiedPayload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_r2h'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'controlPort',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'hostPort', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'guestPort', fieldType: $pb.PbFieldType.OU3)
    ..aOM<$0.TunnelStatusSnapshot>(5, _omitFieldNames ? '' : 'statusSnapshot',
        subBuilder: $0.TunnelStatusSnapshot.create)
    ..aOM<$0.TunnelSecurityConfig>(6, _omitFieldNames ? '' : 'securityConfig',
        subBuilder: $0.TunnelSecurityConfig.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  R2HControlSocketVerifiedPayload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  R2HControlSocketVerifiedPayload copyWith(
          void Function(R2HControlSocketVerifiedPayload) updates) =>
      super.copyWith(
              (message) => updates(message as R2HControlSocketVerifiedPayload))
          as R2HControlSocketVerifiedPayload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static R2HControlSocketVerifiedPayload create() =>
      R2HControlSocketVerifiedPayload._();
  @$core.override
  R2HControlSocketVerifiedPayload createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static R2HControlSocketVerifiedPayload getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<R2HControlSocketVerifiedPayload>(
          create);
  static R2HControlSocketVerifiedPayload? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get controlPort => $_getIZ(0);
  @$pb.TagNumber(1)
  set controlPort($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasControlPort() => $_has(0);
  @$pb.TagNumber(1)
  void clearControlPort() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get hostPort => $_getIZ(1);
  @$pb.TagNumber(2)
  set hostPort($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHostPort() => $_has(1);
  @$pb.TagNumber(2)
  void clearHostPort() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get guestPort => $_getIZ(2);
  @$pb.TagNumber(3)
  set guestPort($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGuestPort() => $_has(2);
  @$pb.TagNumber(3)
  void clearGuestPort() => $_clearField(3);

  @$pb.TagNumber(5)
  $0.TunnelStatusSnapshot get statusSnapshot => $_getN(3);
  @$pb.TagNumber(5)
  set statusSnapshot($0.TunnelStatusSnapshot value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasStatusSnapshot() => $_has(3);
  @$pb.TagNumber(5)
  void clearStatusSnapshot() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.TunnelStatusSnapshot ensureStatusSnapshot() => $_ensure(3);

  @$pb.TagNumber(6)
  $0.TunnelSecurityConfig get securityConfig => $_getN(4);
  @$pb.TagNumber(6)
  set securityConfig($0.TunnelSecurityConfig value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSecurityConfig() => $_has(4);
  @$pb.TagNumber(6)
  void clearSecurityConfig() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.TunnelSecurityConfig ensureSecurityConfig() => $_ensure(4);
}

enum R2HControlMessage_Payload {
  tunnelStatusSync,
  tunnelSecurityConfigUpdated,
  newGuestSocket,
  newConnectionRejected,
  notSet
}

class R2HControlMessage extends $pb.GeneratedMessage {
  factory R2HControlMessage({
    TunnelStatusSyncPayload? tunnelStatusSync,
    TunnelSecurityConfigUpdatedPayload? tunnelSecurityConfigUpdated,
    NewGuestSocketPayload? newGuestSocket,
    NewConnectionRejectedPayload? newConnectionRejected,
  }) {
    final result = create();
    if (tunnelStatusSync != null) result.tunnelStatusSync = tunnelStatusSync;
    if (tunnelSecurityConfigUpdated != null)
      result.tunnelSecurityConfigUpdated = tunnelSecurityConfigUpdated;
    if (newGuestSocket != null) result.newGuestSocket = newGuestSocket;
    if (newConnectionRejected != null)
      result.newConnectionRejected = newConnectionRejected;
    return result;
  }

  R2HControlMessage._();

  factory R2HControlMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory R2HControlMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, R2HControlMessage_Payload>
      _R2HControlMessage_PayloadByTag = {
    5: R2HControlMessage_Payload.tunnelStatusSync,
    8: R2HControlMessage_Payload.tunnelSecurityConfigUpdated,
    9: R2HControlMessage_Payload.newGuestSocket,
    10: R2HControlMessage_Payload.newConnectionRejected,
    0: R2HControlMessage_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'R2HControlMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_r2h'),
      createEmptyInstance: create)
    ..oo(0, [5, 8, 9, 10])
    ..aOM<TunnelStatusSyncPayload>(5, _omitFieldNames ? '' : 'tunnelStatusSync',
        subBuilder: TunnelStatusSyncPayload.create)
    ..aOM<TunnelSecurityConfigUpdatedPayload>(
        8, _omitFieldNames ? '' : 'tunnelSecurityConfigUpdated',
        subBuilder: TunnelSecurityConfigUpdatedPayload.create)
    ..aOM<NewGuestSocketPayload>(9, _omitFieldNames ? '' : 'newGuestSocket',
        subBuilder: NewGuestSocketPayload.create)
    ..aOM<NewConnectionRejectedPayload>(
        10, _omitFieldNames ? '' : 'newConnectionRejected',
        subBuilder: NewConnectionRejectedPayload.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  R2HControlMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  R2HControlMessage copyWith(void Function(R2HControlMessage) updates) =>
      super.copyWith((message) => updates(message as R2HControlMessage))
          as R2HControlMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static R2HControlMessage create() => R2HControlMessage._();
  @$core.override
  R2HControlMessage createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static R2HControlMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<R2HControlMessage>(create);
  static R2HControlMessage? _defaultInstance;

  @$pb.TagNumber(5)
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  @$pb.TagNumber(10)
  R2HControlMessage_Payload whichPayload() =>
      _R2HControlMessage_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(5)
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  @$pb.TagNumber(10)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(5)
  TunnelStatusSyncPayload get tunnelStatusSync => $_getN(0);
  @$pb.TagNumber(5)
  set tunnelStatusSync(TunnelStatusSyncPayload value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasTunnelStatusSync() => $_has(0);
  @$pb.TagNumber(5)
  void clearTunnelStatusSync() => $_clearField(5);
  @$pb.TagNumber(5)
  TunnelStatusSyncPayload ensureTunnelStatusSync() => $_ensure(0);

  @$pb.TagNumber(8)
  TunnelSecurityConfigUpdatedPayload get tunnelSecurityConfigUpdated =>
      $_getN(1);
  @$pb.TagNumber(8)
  set tunnelSecurityConfigUpdated(TunnelSecurityConfigUpdatedPayload value) =>
      $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasTunnelSecurityConfigUpdated() => $_has(1);
  @$pb.TagNumber(8)
  void clearTunnelSecurityConfigUpdated() => $_clearField(8);
  @$pb.TagNumber(8)
  TunnelSecurityConfigUpdatedPayload ensureTunnelSecurityConfigUpdated() =>
      $_ensure(1);

  @$pb.TagNumber(9)
  NewGuestSocketPayload get newGuestSocket => $_getN(2);
  @$pb.TagNumber(9)
  set newGuestSocket(NewGuestSocketPayload value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasNewGuestSocket() => $_has(2);
  @$pb.TagNumber(9)
  void clearNewGuestSocket() => $_clearField(9);
  @$pb.TagNumber(9)
  NewGuestSocketPayload ensureNewGuestSocket() => $_ensure(2);

  @$pb.TagNumber(10)
  NewConnectionRejectedPayload get newConnectionRejected => $_getN(3);
  @$pb.TagNumber(10)
  set newConnectionRejected(NewConnectionRejectedPayload value) =>
      $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasNewConnectionRejected() => $_has(3);
  @$pb.TagNumber(10)
  void clearNewConnectionRejected() => $_clearField(10);
  @$pb.TagNumber(10)
  NewConnectionRejectedPayload ensureNewConnectionRejected() => $_ensure(3);
}

class TunnelSecurityConfigUpdatedPayload extends $pb.GeneratedMessage {
  factory TunnelSecurityConfigUpdatedPayload({
    $core.String? key,
    $0.TunnelSecurityConfig? config,
  }) {
    final result = create();
    if (key != null) result.key = key;
    if (config != null) result.config = config;
    return result;
  }

  TunnelSecurityConfigUpdatedPayload._();

  factory TunnelSecurityConfigUpdatedPayload.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelSecurityConfigUpdatedPayload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelSecurityConfigUpdatedPayload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_r2h'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOM<$0.TunnelSecurityConfig>(2, _omitFieldNames ? '' : 'config',
        subBuilder: $0.TunnelSecurityConfig.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelSecurityConfigUpdatedPayload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelSecurityConfigUpdatedPayload copyWith(
          void Function(TunnelSecurityConfigUpdatedPayload) updates) =>
      super.copyWith((message) =>
              updates(message as TunnelSecurityConfigUpdatedPayload))
          as TunnelSecurityConfigUpdatedPayload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelSecurityConfigUpdatedPayload create() =>
      TunnelSecurityConfigUpdatedPayload._();
  @$core.override
  TunnelSecurityConfigUpdatedPayload createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelSecurityConfigUpdatedPayload getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelSecurityConfigUpdatedPayload>(
          create);
  static TunnelSecurityConfigUpdatedPayload? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.TunnelSecurityConfig get config => $_getN(1);
  @$pb.TagNumber(2)
  set config($0.TunnelSecurityConfig value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConfig() => $_has(1);
  @$pb.TagNumber(2)
  void clearConfig() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.TunnelSecurityConfig ensureConfig() => $_ensure(1);
}

class NewGuestSocketPayload extends $pb.GeneratedMessage {
  factory NewGuestSocketPayload({
    $core.String? pairingCode,
    $0.ProtocolType? protocolType,
    $1.Address? remoteAddress,
    $core.int? bridgeId,
  }) {
    final result = create();
    if (pairingCode != null) result.pairingCode = pairingCode;
    if (protocolType != null) result.protocolType = protocolType;
    if (remoteAddress != null) result.remoteAddress = remoteAddress;
    if (bridgeId != null) result.bridgeId = bridgeId;
    return result;
  }

  NewGuestSocketPayload._();

  factory NewGuestSocketPayload.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NewGuestSocketPayload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NewGuestSocketPayload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_r2h'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'pairingCode')
    ..aE<$0.ProtocolType>(2, _omitFieldNames ? '' : 'protocolType',
        enumValues: $0.ProtocolType.values)
    ..aOM<$1.Address>(3, _omitFieldNames ? '' : 'remoteAddress',
        subBuilder: $1.Address.create)
    ..aI(4, _omitFieldNames ? '' : 'bridgeId', protoName: 'bridgeId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NewGuestSocketPayload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NewGuestSocketPayload copyWith(
          void Function(NewGuestSocketPayload) updates) =>
      super.copyWith((message) => updates(message as NewGuestSocketPayload))
          as NewGuestSocketPayload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NewGuestSocketPayload create() => NewGuestSocketPayload._();
  @$core.override
  NewGuestSocketPayload createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static NewGuestSocketPayload getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NewGuestSocketPayload>(create);
  static NewGuestSocketPayload? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pairingCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set pairingCode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPairingCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearPairingCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.ProtocolType get protocolType => $_getN(1);
  @$pb.TagNumber(2)
  set protocolType($0.ProtocolType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasProtocolType() => $_has(1);
  @$pb.TagNumber(2)
  void clearProtocolType() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.Address get remoteAddress => $_getN(2);
  @$pb.TagNumber(3)
  set remoteAddress($1.Address value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasRemoteAddress() => $_has(2);
  @$pb.TagNumber(3)
  void clearRemoteAddress() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Address ensureRemoteAddress() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.int get bridgeId => $_getIZ(3);
  @$pb.TagNumber(4)
  set bridgeId($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBridgeId() => $_has(3);
  @$pb.TagNumber(4)
  void clearBridgeId() => $_clearField(4);
}

class TunnelStatusSyncPayload extends $pb.GeneratedMessage {
  factory TunnelStatusSyncPayload({
    $core.String? key,
    $0.TunnelStatusSnapshot? status,
  }) {
    final result = create();
    if (key != null) result.key = key;
    if (status != null) result.status = status;
    return result;
  }

  TunnelStatusSyncPayload._();

  factory TunnelStatusSyncPayload.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelStatusSyncPayload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelStatusSyncPayload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_r2h'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOM<$0.TunnelStatusSnapshot>(2, _omitFieldNames ? '' : 'status',
        subBuilder: $0.TunnelStatusSnapshot.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelStatusSyncPayload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelStatusSyncPayload copyWith(
          void Function(TunnelStatusSyncPayload) updates) =>
      super.copyWith((message) => updates(message as TunnelStatusSyncPayload))
          as TunnelStatusSyncPayload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelStatusSyncPayload create() => TunnelStatusSyncPayload._();
  @$core.override
  TunnelStatusSyncPayload createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelStatusSyncPayload getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelStatusSyncPayload>(create);
  static TunnelStatusSyncPayload? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.TunnelStatusSnapshot get status => $_getN(1);
  @$pb.TagNumber(2)
  set status($0.TunnelStatusSnapshot value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.TunnelStatusSnapshot ensureStatus() => $_ensure(1);
}

class NewConnectionRejectedPayload extends $pb.GeneratedMessage {
  factory NewConnectionRejectedPayload({
    $1.Address? remoteAddress,
    NewConnectionRejectionReason? reason,
    $fixnum.Int64? timestamp,
  }) {
    final result = create();
    if (remoteAddress != null) result.remoteAddress = remoteAddress;
    if (reason != null) result.reason = reason;
    if (timestamp != null) result.timestamp = timestamp;
    return result;
  }

  NewConnectionRejectedPayload._();

  factory NewConnectionRejectedPayload.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NewConnectionRejectedPayload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NewConnectionRejectedPayload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_r2h'),
      createEmptyInstance: create)
    ..aOM<$1.Address>(1, _omitFieldNames ? '' : 'remoteAddress',
        subBuilder: $1.Address.create)
    ..aE<NewConnectionRejectionReason>(2, _omitFieldNames ? '' : 'reason',
        enumValues: NewConnectionRejectionReason.values)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'timestamp', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NewConnectionRejectedPayload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NewConnectionRejectedPayload copyWith(
          void Function(NewConnectionRejectedPayload) updates) =>
      super.copyWith(
              (message) => updates(message as NewConnectionRejectedPayload))
          as NewConnectionRejectedPayload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NewConnectionRejectedPayload create() =>
      NewConnectionRejectedPayload._();
  @$core.override
  NewConnectionRejectedPayload createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static NewConnectionRejectedPayload getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NewConnectionRejectedPayload>(create);
  static NewConnectionRejectedPayload? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Address get remoteAddress => $_getN(0);
  @$pb.TagNumber(1)
  set remoteAddress($1.Address value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRemoteAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearRemoteAddress() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Address ensureRemoteAddress() => $_ensure(0);

  @$pb.TagNumber(2)
  NewConnectionRejectionReason get reason => $_getN(1);
  @$pb.TagNumber(2)
  set reason(NewConnectionRejectionReason value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get timestamp => $_getI64(2);
  @$pb.TagNumber(3)
  set timestamp($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimestamp() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimestamp() => $_clearField(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

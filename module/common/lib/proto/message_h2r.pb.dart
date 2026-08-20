// This is a generated file - do not edit.
//
// Generated from message_h2r.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'tunnel.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class H2RControlSocketVerifyPacket extends $pb.GeneratedMessage {
  factory H2RControlSocketVerifyPacket({
    $core.String? client,
    $core.String? sessionKey,
    $core.String? password,
  }) {
    final result = create();
    if (client != null) result.client = client;
    if (sessionKey != null) result.sessionKey = sessionKey;
    if (password != null) result.password = password;
    return result;
  }

  H2RControlSocketVerifyPacket._();

  factory H2RControlSocketVerifyPacket.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory H2RControlSocketVerifyPacket.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'H2RControlSocketVerifyPacket',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_h2r'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'client')
    ..aOS(2, _omitFieldNames ? '' : 'sessionKey')
    ..aOS(3, _omitFieldNames ? '' : 'password')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  H2RControlSocketVerifyPacket clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  H2RControlSocketVerifyPacket copyWith(
          void Function(H2RControlSocketVerifyPacket) updates) =>
      super.copyWith(
              (message) => updates(message as H2RControlSocketVerifyPacket))
          as H2RControlSocketVerifyPacket;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static H2RControlSocketVerifyPacket create() =>
      H2RControlSocketVerifyPacket._();
  @$core.override
  H2RControlSocketVerifyPacket createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static H2RControlSocketVerifyPacket getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<H2RControlSocketVerifyPacket>(create);
  static H2RControlSocketVerifyPacket? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get client => $_getSZ(0);
  @$pb.TagNumber(1)
  set client($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClient() => $_has(0);
  @$pb.TagNumber(1)
  void clearClient() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get password => $_getSZ(2);
  @$pb.TagNumber(3)
  set password($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPassword() => $_has(2);
  @$pb.TagNumber(3)
  void clearPassword() => $_clearField(3);
}

class H2RHostSocketVerifyPacket extends $pb.GeneratedMessage {
  factory H2RHostSocketVerifyPacket({
    $core.String? paringCode,
    $0.ProtocolType? protocolType,
    $core.int? bridgeId,
  }) {
    final result = create();
    if (paringCode != null) result.paringCode = paringCode;
    if (protocolType != null) result.protocolType = protocolType;
    if (bridgeId != null) result.bridgeId = bridgeId;
    return result;
  }

  H2RHostSocketVerifyPacket._();

  factory H2RHostSocketVerifyPacket.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory H2RHostSocketVerifyPacket.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'H2RHostSocketVerifyPacket',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_h2r'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'paringCode')
    ..aE<$0.ProtocolType>(2, _omitFieldNames ? '' : 'protocolType',
        enumValues: $0.ProtocolType.values)
    ..aI(3, _omitFieldNames ? '' : 'bridgeId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  H2RHostSocketVerifyPacket clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  H2RHostSocketVerifyPacket copyWith(
          void Function(H2RHostSocketVerifyPacket) updates) =>
      super.copyWith((message) => updates(message as H2RHostSocketVerifyPacket))
          as H2RHostSocketVerifyPacket;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static H2RHostSocketVerifyPacket create() => H2RHostSocketVerifyPacket._();
  @$core.override
  H2RHostSocketVerifyPacket createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static H2RHostSocketVerifyPacket getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<H2RHostSocketVerifyPacket>(create);
  static H2RHostSocketVerifyPacket? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get paringCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set paringCode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasParingCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearParingCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.ProtocolType get protocolType => $_getN(1);
  @$pb.TagNumber(2)
  set protocolType($0.ProtocolType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasProtocolType() => $_has(1);
  @$pb.TagNumber(2)
  void clearProtocolType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get bridgeId => $_getIZ(2);
  @$pb.TagNumber(3)
  set bridgeId($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBridgeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearBridgeId() => $_clearField(3);
}

enum H2RTunnelControlMessage_Payload {
  tunnelBridgeStop,
  tunnelStop,
  tunnelSecurityConfigUpdate,
  notSet
}

class H2RTunnelControlMessage extends $pb.GeneratedMessage {
  factory H2RTunnelControlMessage({
    $core.String? client,
    $core.String? sessionKey,
    $core.String? password,
    $core.String? key,
    TunnelBridgeStopPayload? tunnelBridgeStop,
    TunnelStopPayload? tunnelStop,
    TunnelSecurityConfigUpdatePayload? tunnelSecurityConfigUpdate,
  }) {
    final result = create();
    if (client != null) result.client = client;
    if (sessionKey != null) result.sessionKey = sessionKey;
    if (password != null) result.password = password;
    if (key != null) result.key = key;
    if (tunnelBridgeStop != null) result.tunnelBridgeStop = tunnelBridgeStop;
    if (tunnelStop != null) result.tunnelStop = tunnelStop;
    if (tunnelSecurityConfigUpdate != null)
      result.tunnelSecurityConfigUpdate = tunnelSecurityConfigUpdate;
    return result;
  }

  H2RTunnelControlMessage._();

  factory H2RTunnelControlMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory H2RTunnelControlMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, H2RTunnelControlMessage_Payload>
      _H2RTunnelControlMessage_PayloadByTag = {
    8: H2RTunnelControlMessage_Payload.tunnelBridgeStop,
    9: H2RTunnelControlMessage_Payload.tunnelStop,
    10: H2RTunnelControlMessage_Payload.tunnelSecurityConfigUpdate,
    0: H2RTunnelControlMessage_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'H2RTunnelControlMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_h2r'),
      createEmptyInstance: create)
    ..oo(0, [8, 9, 10])
    ..aOS(1, _omitFieldNames ? '' : 'client')
    ..aOS(2, _omitFieldNames ? '' : 'sessionKey')
    ..aOS(3, _omitFieldNames ? '' : 'password')
    ..aOS(4, _omitFieldNames ? '' : 'key')
    ..aOM<TunnelBridgeStopPayload>(8, _omitFieldNames ? '' : 'tunnelBridgeStop',
        subBuilder: TunnelBridgeStopPayload.create)
    ..aOM<TunnelStopPayload>(9, _omitFieldNames ? '' : 'tunnelStop',
        subBuilder: TunnelStopPayload.create)
    ..aOM<TunnelSecurityConfigUpdatePayload>(
        10, _omitFieldNames ? '' : 'tunnelSecurityConfigUpdate',
        subBuilder: TunnelSecurityConfigUpdatePayload.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  H2RTunnelControlMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  H2RTunnelControlMessage copyWith(
          void Function(H2RTunnelControlMessage) updates) =>
      super.copyWith((message) => updates(message as H2RTunnelControlMessage))
          as H2RTunnelControlMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static H2RTunnelControlMessage create() => H2RTunnelControlMessage._();
  @$core.override
  H2RTunnelControlMessage createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static H2RTunnelControlMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<H2RTunnelControlMessage>(create);
  static H2RTunnelControlMessage? _defaultInstance;

  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  @$pb.TagNumber(10)
  H2RTunnelControlMessage_Payload whichPayload() =>
      _H2RTunnelControlMessage_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  @$pb.TagNumber(10)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get client => $_getSZ(0);
  @$pb.TagNumber(1)
  set client($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClient() => $_has(0);
  @$pb.TagNumber(1)
  void clearClient() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sessionKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set sessionKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get password => $_getSZ(2);
  @$pb.TagNumber(3)
  set password($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPassword() => $_has(2);
  @$pb.TagNumber(3)
  void clearPassword() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get key => $_getSZ(3);
  @$pb.TagNumber(4)
  set key($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearKey() => $_clearField(4);

  @$pb.TagNumber(8)
  TunnelBridgeStopPayload get tunnelBridgeStop => $_getN(4);
  @$pb.TagNumber(8)
  set tunnelBridgeStop(TunnelBridgeStopPayload value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasTunnelBridgeStop() => $_has(4);
  @$pb.TagNumber(8)
  void clearTunnelBridgeStop() => $_clearField(8);
  @$pb.TagNumber(8)
  TunnelBridgeStopPayload ensureTunnelBridgeStop() => $_ensure(4);

  @$pb.TagNumber(9)
  TunnelStopPayload get tunnelStop => $_getN(5);
  @$pb.TagNumber(9)
  set tunnelStop(TunnelStopPayload value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasTunnelStop() => $_has(5);
  @$pb.TagNumber(9)
  void clearTunnelStop() => $_clearField(9);
  @$pb.TagNumber(9)
  TunnelStopPayload ensureTunnelStop() => $_ensure(5);

  @$pb.TagNumber(10)
  TunnelSecurityConfigUpdatePayload get tunnelSecurityConfigUpdate => $_getN(6);
  @$pb.TagNumber(10)
  set tunnelSecurityConfigUpdate(TunnelSecurityConfigUpdatePayload value) =>
      $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasTunnelSecurityConfigUpdate() => $_has(6);
  @$pb.TagNumber(10)
  void clearTunnelSecurityConfigUpdate() => $_clearField(10);
  @$pb.TagNumber(10)
  TunnelSecurityConfigUpdatePayload ensureTunnelSecurityConfigUpdate() =>
      $_ensure(6);
}

class TunnelStopPayload extends $pb.GeneratedMessage {
  factory TunnelStopPayload() => create();

  TunnelStopPayload._();

  factory TunnelStopPayload.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelStopPayload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelStopPayload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_h2r'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelStopPayload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelStopPayload copyWith(void Function(TunnelStopPayload) updates) =>
      super.copyWith((message) => updates(message as TunnelStopPayload))
          as TunnelStopPayload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelStopPayload create() => TunnelStopPayload._();
  @$core.override
  TunnelStopPayload createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelStopPayload getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelStopPayload>(create);
  static TunnelStopPayload? _defaultInstance;
}

class TunnelBridgeStopPayload extends $pb.GeneratedMessage {
  factory TunnelBridgeStopPayload({
    $core.int? bridgeId,
    $core.bool? banHostAlso,
  }) {
    final result = create();
    if (bridgeId != null) result.bridgeId = bridgeId;
    if (banHostAlso != null) result.banHostAlso = banHostAlso;
    return result;
  }

  TunnelBridgeStopPayload._();

  factory TunnelBridgeStopPayload.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelBridgeStopPayload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelBridgeStopPayload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_h2r'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'bridgeId')
    ..aOB(2, _omitFieldNames ? '' : 'banHostAlso')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelBridgeStopPayload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelBridgeStopPayload copyWith(
          void Function(TunnelBridgeStopPayload) updates) =>
      super.copyWith((message) => updates(message as TunnelBridgeStopPayload))
          as TunnelBridgeStopPayload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelBridgeStopPayload create() => TunnelBridgeStopPayload._();
  @$core.override
  TunnelBridgeStopPayload createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelBridgeStopPayload getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelBridgeStopPayload>(create);
  static TunnelBridgeStopPayload? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get bridgeId => $_getIZ(0);
  @$pb.TagNumber(1)
  set bridgeId($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBridgeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearBridgeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get banHostAlso => $_getBF(1);
  @$pb.TagNumber(2)
  set banHostAlso($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBanHostAlso() => $_has(1);
  @$pb.TagNumber(2)
  void clearBanHostAlso() => $_clearField(2);
}

class TunnelSecurityConfigUpdatePayload extends $pb.GeneratedMessage {
  factory TunnelSecurityConfigUpdatePayload({
    $core.String? key,
    $0.TunnelSecurityConfig? config,
  }) {
    final result = create();
    if (key != null) result.key = key;
    if (config != null) result.config = config;
    return result;
  }

  TunnelSecurityConfigUpdatePayload._();

  factory TunnelSecurityConfigUpdatePayload.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelSecurityConfigUpdatePayload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelSecurityConfigUpdatePayload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'message_h2r'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOM<$0.TunnelSecurityConfig>(2, _omitFieldNames ? '' : 'config',
        subBuilder: $0.TunnelSecurityConfig.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelSecurityConfigUpdatePayload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelSecurityConfigUpdatePayload copyWith(
          void Function(TunnelSecurityConfigUpdatePayload) updates) =>
      super.copyWith((message) =>
              updates(message as TunnelSecurityConfigUpdatePayload))
          as TunnelSecurityConfigUpdatePayload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelSecurityConfigUpdatePayload create() =>
      TunnelSecurityConfigUpdatePayload._();
  @$core.override
  TunnelSecurityConfigUpdatePayload createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelSecurityConfigUpdatePayload getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelSecurityConfigUpdatePayload>(
          create);
  static TunnelSecurityConfigUpdatePayload? _defaultInstance;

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

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

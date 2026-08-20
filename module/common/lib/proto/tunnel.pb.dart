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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'address.pb.dart' as $0;
import 'traffic.pb.dart' as $1;
import 'tunnel.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'tunnel.pbenum.dart';

class BridgeExitData extends $pb.GeneratedMessage {
  factory BridgeExitData({
    $fixnum.Int64? timestamp,
    BridgeExitReason? reason,
  }) {
    final result = create();
    if (timestamp != null) result.timestamp = timestamp;
    if (reason != null) result.reason = reason;
    return result;
  }

  BridgeExitData._();

  factory BridgeExitData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BridgeExitData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BridgeExitData',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'timestamp')
    ..aE<BridgeExitReason>(2, _omitFieldNames ? '' : 'reason',
        enumValues: BridgeExitReason.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeExitData clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeExitData copyWith(void Function(BridgeExitData) updates) =>
      super.copyWith((message) => updates(message as BridgeExitData))
          as BridgeExitData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BridgeExitData create() => BridgeExitData._();
  @$core.override
  BridgeExitData createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BridgeExitData getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BridgeExitData>(create);
  static BridgeExitData? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get timestamp => $_getI64(0);
  @$pb.TagNumber(1)
  set timestamp($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimestamp() => $_clearField(1);

  @$pb.TagNumber(2)
  BridgeExitReason get reason => $_getN(1);
  @$pb.TagNumber(2)
  set reason(BridgeExitReason value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => $_clearField(2);
}

class BridgeSnapshot extends $pb.GeneratedMessage {
  factory BridgeSnapshot({
    $core.int? id,
    $fixnum.Int64? startTime,
    ProtocolType? protocolType,
    BridgeExitData? exitData,
    $0.Address? hostEndpoint,
    $0.Address? guestEndpoint,
    $1.TrafficSnapshot? hostToGuestTraffic,
    $1.TrafficSnapshot? guestToHostTraffic,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (startTime != null) result.startTime = startTime;
    if (protocolType != null) result.protocolType = protocolType;
    if (exitData != null) result.exitData = exitData;
    if (hostEndpoint != null) result.hostEndpoint = hostEndpoint;
    if (guestEndpoint != null) result.guestEndpoint = guestEndpoint;
    if (hostToGuestTraffic != null)
      result.hostToGuestTraffic = hostToGuestTraffic;
    if (guestToHostTraffic != null)
      result.guestToHostTraffic = guestToHostTraffic;
    return result;
  }

  BridgeSnapshot._();

  factory BridgeSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BridgeSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BridgeSnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'startTime')
    ..aE<ProtocolType>(3, _omitFieldNames ? '' : 'protocolType',
        enumValues: ProtocolType.values)
    ..aOM<BridgeExitData>(4, _omitFieldNames ? '' : 'exitData',
        subBuilder: BridgeExitData.create)
    ..aOM<$0.Address>(8, _omitFieldNames ? '' : 'hostEndpoint',
        subBuilder: $0.Address.create)
    ..aOM<$0.Address>(9, _omitFieldNames ? '' : 'guestEndpoint',
        subBuilder: $0.Address.create)
    ..aOM<$1.TrafficSnapshot>(10, _omitFieldNames ? '' : 'hostToGuestTraffic',
        subBuilder: $1.TrafficSnapshot.create)
    ..aOM<$1.TrafficSnapshot>(11, _omitFieldNames ? '' : 'guestToHostTraffic',
        subBuilder: $1.TrafficSnapshot.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeSnapshot copyWith(void Function(BridgeSnapshot) updates) =>
      super.copyWith((message) => updates(message as BridgeSnapshot))
          as BridgeSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BridgeSnapshot create() => BridgeSnapshot._();
  @$core.override
  BridgeSnapshot createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BridgeSnapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BridgeSnapshot>(create);
  static BridgeSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get startTime => $_getI64(1);
  @$pb.TagNumber(2)
  set startTime($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartTime() => $_clearField(2);

  @$pb.TagNumber(3)
  ProtocolType get protocolType => $_getN(2);
  @$pb.TagNumber(3)
  set protocolType(ProtocolType value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasProtocolType() => $_has(2);
  @$pb.TagNumber(3)
  void clearProtocolType() => $_clearField(3);

  @$pb.TagNumber(4)
  BridgeExitData get exitData => $_getN(3);
  @$pb.TagNumber(4)
  set exitData(BridgeExitData value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasExitData() => $_has(3);
  @$pb.TagNumber(4)
  void clearExitData() => $_clearField(4);
  @$pb.TagNumber(4)
  BridgeExitData ensureExitData() => $_ensure(3);

  @$pb.TagNumber(8)
  $0.Address get hostEndpoint => $_getN(4);
  @$pb.TagNumber(8)
  set hostEndpoint($0.Address value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasHostEndpoint() => $_has(4);
  @$pb.TagNumber(8)
  void clearHostEndpoint() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Address ensureHostEndpoint() => $_ensure(4);

  @$pb.TagNumber(9)
  $0.Address get guestEndpoint => $_getN(5);
  @$pb.TagNumber(9)
  set guestEndpoint($0.Address value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasGuestEndpoint() => $_has(5);
  @$pb.TagNumber(9)
  void clearGuestEndpoint() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Address ensureGuestEndpoint() => $_ensure(5);

  @$pb.TagNumber(10)
  $1.TrafficSnapshot get hostToGuestTraffic => $_getN(6);
  @$pb.TagNumber(10)
  set hostToGuestTraffic($1.TrafficSnapshot value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasHostToGuestTraffic() => $_has(6);
  @$pb.TagNumber(10)
  void clearHostToGuestTraffic() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.TrafficSnapshot ensureHostToGuestTraffic() => $_ensure(6);

  @$pb.TagNumber(11)
  $1.TrafficSnapshot get guestToHostTraffic => $_getN(7);
  @$pb.TagNumber(11)
  set guestToHostTraffic($1.TrafficSnapshot value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasGuestToHostTraffic() => $_has(7);
  @$pb.TagNumber(11)
  void clearGuestToHostTraffic() => $_clearField(11);
  @$pb.TagNumber(11)
  $1.TrafficSnapshot ensureGuestToHostTraffic() => $_ensure(7);
}

class TunnelTrafficRecord extends $pb.GeneratedMessage {
  factory TunnelTrafficRecord({
    $core.Iterable<TunnelTrafficPeriodRecord>? records,
  }) {
    final result = create();
    if (records != null) result.records.addAll(records);
    return result;
  }

  TunnelTrafficRecord._();

  factory TunnelTrafficRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelTrafficRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelTrafficRecord',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..pPM<TunnelTrafficPeriodRecord>(1, _omitFieldNames ? '' : 'records',
        subBuilder: TunnelTrafficPeriodRecord.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelTrafficRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelTrafficRecord copyWith(void Function(TunnelTrafficRecord) updates) =>
      super.copyWith((message) => updates(message as TunnelTrafficRecord))
          as TunnelTrafficRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelTrafficRecord create() => TunnelTrafficRecord._();
  @$core.override
  TunnelTrafficRecord createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelTrafficRecord getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelTrafficRecord>(create);
  static TunnelTrafficRecord? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<TunnelTrafficPeriodRecord> get records => $_getList(0);
}

class TunnelTrafficPeriodRecord extends $pb.GeneratedMessage {
  factory TunnelTrafficPeriodRecord({
    $core.int? periodIndex,
    $fixnum.Int64? startTime,
    $fixnum.Int64? endTime,
    $1.TrafficRecord? relayToHostTraffic,
    $1.TrafficRecord? hostToRelayTraffic,
    $core.Iterable<BridgeTrafficRecord>? bridgeTrafficRecords,
  }) {
    final result = create();
    if (periodIndex != null) result.periodIndex = periodIndex;
    if (startTime != null) result.startTime = startTime;
    if (endTime != null) result.endTime = endTime;
    if (relayToHostTraffic != null)
      result.relayToHostTraffic = relayToHostTraffic;
    if (hostToRelayTraffic != null)
      result.hostToRelayTraffic = hostToRelayTraffic;
    if (bridgeTrafficRecords != null)
      result.bridgeTrafficRecords.addAll(bridgeTrafficRecords);
    return result;
  }

  TunnelTrafficPeriodRecord._();

  factory TunnelTrafficPeriodRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelTrafficPeriodRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelTrafficPeriodRecord',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'periodIndex')
    ..aInt64(2, _omitFieldNames ? '' : 'startTime')
    ..aInt64(3, _omitFieldNames ? '' : 'endTime')
    ..aOM<$1.TrafficRecord>(10, _omitFieldNames ? '' : 'relayToHostTraffic',
        subBuilder: $1.TrafficRecord.create)
    ..aOM<$1.TrafficRecord>(11, _omitFieldNames ? '' : 'hostToRelayTraffic',
        subBuilder: $1.TrafficRecord.create)
    ..pPM<BridgeTrafficRecord>(
        14, _omitFieldNames ? '' : 'bridgeTrafficRecords',
        subBuilder: BridgeTrafficRecord.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelTrafficPeriodRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelTrafficPeriodRecord copyWith(
          void Function(TunnelTrafficPeriodRecord) updates) =>
      super.copyWith((message) => updates(message as TunnelTrafficPeriodRecord))
          as TunnelTrafficPeriodRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelTrafficPeriodRecord create() => TunnelTrafficPeriodRecord._();
  @$core.override
  TunnelTrafficPeriodRecord createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelTrafficPeriodRecord getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelTrafficPeriodRecord>(create);
  static TunnelTrafficPeriodRecord? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get periodIndex => $_getIZ(0);
  @$pb.TagNumber(1)
  set periodIndex($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPeriodIndex() => $_has(0);
  @$pb.TagNumber(1)
  void clearPeriodIndex() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get startTime => $_getI64(1);
  @$pb.TagNumber(2)
  set startTime($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartTime() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get endTime => $_getI64(2);
  @$pb.TagNumber(3)
  set endTime($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEndTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndTime() => $_clearField(3);

  @$pb.TagNumber(10)
  $1.TrafficRecord get relayToHostTraffic => $_getN(3);
  @$pb.TagNumber(10)
  set relayToHostTraffic($1.TrafficRecord value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasRelayToHostTraffic() => $_has(3);
  @$pb.TagNumber(10)
  void clearRelayToHostTraffic() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.TrafficRecord ensureRelayToHostTraffic() => $_ensure(3);

  @$pb.TagNumber(11)
  $1.TrafficRecord get hostToRelayTraffic => $_getN(4);
  @$pb.TagNumber(11)
  set hostToRelayTraffic($1.TrafficRecord value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasHostToRelayTraffic() => $_has(4);
  @$pb.TagNumber(11)
  void clearHostToRelayTraffic() => $_clearField(11);
  @$pb.TagNumber(11)
  $1.TrafficRecord ensureHostToRelayTraffic() => $_ensure(4);

  @$pb.TagNumber(14)
  $pb.PbList<BridgeTrafficRecord> get bridgeTrafficRecords => $_getList(5);
}

class BridgeTrafficRecord extends $pb.GeneratedMessage {
  factory BridgeTrafficRecord({
    $core.int? id,
    $0.Address? guestEndpoint,
    $fixnum.Int64? startTime,
    $fixnum.Int64? endTime,
    $1.TrafficRecord? hostToGuestTraffic,
    $1.TrafficRecord? guestToHostTraffic,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (guestEndpoint != null) result.guestEndpoint = guestEndpoint;
    if (startTime != null) result.startTime = startTime;
    if (endTime != null) result.endTime = endTime;
    if (hostToGuestTraffic != null)
      result.hostToGuestTraffic = hostToGuestTraffic;
    if (guestToHostTraffic != null)
      result.guestToHostTraffic = guestToHostTraffic;
    return result;
  }

  BridgeTrafficRecord._();

  factory BridgeTrafficRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BridgeTrafficRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BridgeTrafficRecord',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..aI(2, _omitFieldNames ? '' : 'id')
    ..aOM<$0.Address>(3, _omitFieldNames ? '' : 'guestEndpoint',
        subBuilder: $0.Address.create)
    ..aInt64(4, _omitFieldNames ? '' : 'startTime')
    ..aInt64(5, _omitFieldNames ? '' : 'endTime')
    ..aOM<$1.TrafficRecord>(10, _omitFieldNames ? '' : 'hostToGuestTraffic',
        subBuilder: $1.TrafficRecord.create)
    ..aOM<$1.TrafficRecord>(11, _omitFieldNames ? '' : 'guestToHostTraffic',
        subBuilder: $1.TrafficRecord.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeTrafficRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeTrafficRecord copyWith(void Function(BridgeTrafficRecord) updates) =>
      super.copyWith((message) => updates(message as BridgeTrafficRecord))
          as BridgeTrafficRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BridgeTrafficRecord create() => BridgeTrafficRecord._();
  @$core.override
  BridgeTrafficRecord createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BridgeTrafficRecord getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BridgeTrafficRecord>(create);
  static BridgeTrafficRecord? _defaultInstance;

  @$pb.TagNumber(2)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(2)
  set id($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Address get guestEndpoint => $_getN(1);
  @$pb.TagNumber(3)
  set guestEndpoint($0.Address value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasGuestEndpoint() => $_has(1);
  @$pb.TagNumber(3)
  void clearGuestEndpoint() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Address ensureGuestEndpoint() => $_ensure(1);

  @$pb.TagNumber(4)
  $fixnum.Int64 get startTime => $_getI64(2);
  @$pb.TagNumber(4)
  set startTime($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(4)
  $core.bool hasStartTime() => $_has(2);
  @$pb.TagNumber(4)
  void clearStartTime() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get endTime => $_getI64(3);
  @$pb.TagNumber(5)
  set endTime($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(5)
  $core.bool hasEndTime() => $_has(3);
  @$pb.TagNumber(5)
  void clearEndTime() => $_clearField(5);

  @$pb.TagNumber(10)
  $1.TrafficRecord get hostToGuestTraffic => $_getN(4);
  @$pb.TagNumber(10)
  set hostToGuestTraffic($1.TrafficRecord value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasHostToGuestTraffic() => $_has(4);
  @$pb.TagNumber(10)
  void clearHostToGuestTraffic() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.TrafficRecord ensureHostToGuestTraffic() => $_ensure(4);

  @$pb.TagNumber(11)
  $1.TrafficRecord get guestToHostTraffic => $_getN(5);
  @$pb.TagNumber(11)
  set guestToHostTraffic($1.TrafficRecord value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasGuestToHostTraffic() => $_has(5);
  @$pb.TagNumber(11)
  void clearGuestToHostTraffic() => $_clearField(11);
  @$pb.TagNumber(11)
  $1.TrafficRecord ensureGuestToHostTraffic() => $_ensure(5);
}

class TunnelStatusSnapshot extends $pb.GeneratedMessage {
  factory TunnelStatusSnapshot({
    $fixnum.Int64? timestamp,
    $0.Address? controlClientEndpoint,
    $1.TrafficSnapshot? relayToHostTraffic,
    $1.TrafficSnapshot? hostToRelayTraffic,
    $core.Iterable<BridgeSnapshot>? bridges,
    $core.Iterable<BridgeSnapshot>? inactiveBridges,
    TunnelEndData? endData,
  }) {
    final result = create();
    if (timestamp != null) result.timestamp = timestamp;
    if (controlClientEndpoint != null)
      result.controlClientEndpoint = controlClientEndpoint;
    if (relayToHostTraffic != null)
      result.relayToHostTraffic = relayToHostTraffic;
    if (hostToRelayTraffic != null)
      result.hostToRelayTraffic = hostToRelayTraffic;
    if (bridges != null) result.bridges.addAll(bridges);
    if (inactiveBridges != null) result.inactiveBridges.addAll(inactiveBridges);
    if (endData != null) result.endData = endData;
    return result;
  }

  TunnelStatusSnapshot._();

  factory TunnelStatusSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelStatusSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelStatusSnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..aInt64(5, _omitFieldNames ? '' : 'timestamp')
    ..aOM<$0.Address>(7, _omitFieldNames ? '' : 'controlClientEndpoint',
        subBuilder: $0.Address.create)
    ..aOM<$1.TrafficSnapshot>(8, _omitFieldNames ? '' : 'relayToHostTraffic',
        subBuilder: $1.TrafficSnapshot.create)
    ..aOM<$1.TrafficSnapshot>(9, _omitFieldNames ? '' : 'hostToRelayTraffic',
        subBuilder: $1.TrafficSnapshot.create)
    ..pPM<BridgeSnapshot>(10, _omitFieldNames ? '' : 'bridges',
        subBuilder: BridgeSnapshot.create)
    ..pPM<BridgeSnapshot>(11, _omitFieldNames ? '' : 'inactiveBridges',
        subBuilder: BridgeSnapshot.create)
    ..aOM<TunnelEndData>(20, _omitFieldNames ? '' : 'endData',
        subBuilder: TunnelEndData.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelStatusSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelStatusSnapshot copyWith(void Function(TunnelStatusSnapshot) updates) =>
      super.copyWith((message) => updates(message as TunnelStatusSnapshot))
          as TunnelStatusSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelStatusSnapshot create() => TunnelStatusSnapshot._();
  @$core.override
  TunnelStatusSnapshot createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelStatusSnapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelStatusSnapshot>(create);
  static TunnelStatusSnapshot? _defaultInstance;

  @$pb.TagNumber(5)
  $fixnum.Int64 get timestamp => $_getI64(0);
  @$pb.TagNumber(5)
  set timestamp($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(5)
  $core.bool hasTimestamp() => $_has(0);
  @$pb.TagNumber(5)
  void clearTimestamp() => $_clearField(5);

  @$pb.TagNumber(7)
  $0.Address get controlClientEndpoint => $_getN(1);
  @$pb.TagNumber(7)
  set controlClientEndpoint($0.Address value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasControlClientEndpoint() => $_has(1);
  @$pb.TagNumber(7)
  void clearControlClientEndpoint() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Address ensureControlClientEndpoint() => $_ensure(1);

  @$pb.TagNumber(8)
  $1.TrafficSnapshot get relayToHostTraffic => $_getN(2);
  @$pb.TagNumber(8)
  set relayToHostTraffic($1.TrafficSnapshot value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasRelayToHostTraffic() => $_has(2);
  @$pb.TagNumber(8)
  void clearRelayToHostTraffic() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.TrafficSnapshot ensureRelayToHostTraffic() => $_ensure(2);

  @$pb.TagNumber(9)
  $1.TrafficSnapshot get hostToRelayTraffic => $_getN(3);
  @$pb.TagNumber(9)
  set hostToRelayTraffic($1.TrafficSnapshot value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasHostToRelayTraffic() => $_has(3);
  @$pb.TagNumber(9)
  void clearHostToRelayTraffic() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.TrafficSnapshot ensureHostToRelayTraffic() => $_ensure(3);

  @$pb.TagNumber(10)
  $pb.PbList<BridgeSnapshot> get bridges => $_getList(4);

  @$pb.TagNumber(11)
  $pb.PbList<BridgeSnapshot> get inactiveBridges => $_getList(5);

  @$pb.TagNumber(20)
  TunnelEndData get endData => $_getN(6);
  @$pb.TagNumber(20)
  set endData(TunnelEndData value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasEndData() => $_has(6);
  @$pb.TagNumber(20)
  void clearEndData() => $_clearField(20);
  @$pb.TagNumber(20)
  TunnelEndData ensureEndData() => $_ensure(6);
}

class TunnelEndData extends $pb.GeneratedMessage {
  factory TunnelEndData({
    $fixnum.Int64? timestamp,
    $core.String? reason,
    $core.bool? disposing,
  }) {
    final result = create();
    if (timestamp != null) result.timestamp = timestamp;
    if (reason != null) result.reason = reason;
    if (disposing != null) result.disposing = disposing;
    return result;
  }

  TunnelEndData._();

  factory TunnelEndData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelEndData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelEndData',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'timestamp')
    ..aOS(2, _omitFieldNames ? '' : 'reason')
    ..aOB(3, _omitFieldNames ? '' : 'disposing')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelEndData clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelEndData copyWith(void Function(TunnelEndData) updates) =>
      super.copyWith((message) => updates(message as TunnelEndData))
          as TunnelEndData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelEndData create() => TunnelEndData._();
  @$core.override
  TunnelEndData createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelEndData getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelEndData>(create);
  static TunnelEndData? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get timestamp => $_getI64(0);
  @$pb.TagNumber(1)
  set timestamp($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimestamp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get reason => $_getSZ(1);
  @$pb.TagNumber(2)
  set reason($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get disposing => $_getBF(2);
  @$pb.TagNumber(3)
  set disposing($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDisposing() => $_has(2);
  @$pb.TagNumber(3)
  void clearDisposing() => $_clearField(3);
}

class TunnelSummary extends $pb.GeneratedMessage {
  factory TunnelSummary({
    $core.String? key,
    $core.int? id,
    $fixnum.Int64? createTime,
    $core.int? guestPort,
    $core.bool? hasCustomData,
    $1.TrafficSnapshot? relayToHostTraffic,
    $1.TrafficSnapshot? hostToRelayTraffic,
    $core.Iterable<BridgeSnapshot>? bridges,
    TunnelEndData? endData,
  }) {
    final result = create();
    if (key != null) result.key = key;
    if (id != null) result.id = id;
    if (createTime != null) result.createTime = createTime;
    if (guestPort != null) result.guestPort = guestPort;
    if (hasCustomData != null) result.hasCustomData = hasCustomData;
    if (relayToHostTraffic != null)
      result.relayToHostTraffic = relayToHostTraffic;
    if (hostToRelayTraffic != null)
      result.hostToRelayTraffic = hostToRelayTraffic;
    if (bridges != null) result.bridges.addAll(bridges);
    if (endData != null) result.endData = endData;
    return result;
  }

  TunnelSummary._();

  factory TunnelSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aI(2, _omitFieldNames ? '' : 'id')
    ..aInt64(3, _omitFieldNames ? '' : 'createTime')
    ..aI(12, _omitFieldNames ? '' : 'guestPort')
    ..aOB(13, _omitFieldNames ? '' : 'hasCustomData')
    ..aOM<$1.TrafficSnapshot>(20, _omitFieldNames ? '' : 'relayToHostTraffic',
        subBuilder: $1.TrafficSnapshot.create)
    ..aOM<$1.TrafficSnapshot>(21, _omitFieldNames ? '' : 'hostToRelayTraffic',
        subBuilder: $1.TrafficSnapshot.create)
    ..pPM<BridgeSnapshot>(30, _omitFieldNames ? '' : 'bridges',
        subBuilder: BridgeSnapshot.create)
    ..aOM<TunnelEndData>(40, _omitFieldNames ? '' : 'endData',
        subBuilder: TunnelEndData.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelSummary copyWith(void Function(TunnelSummary) updates) =>
      super.copyWith((message) => updates(message as TunnelSummary))
          as TunnelSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelSummary create() => TunnelSummary._();
  @$core.override
  TunnelSummary createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelSummary>(create);
  static TunnelSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get id => $_getIZ(1);
  @$pb.TagNumber(2)
  set id($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get createTime => $_getI64(2);
  @$pb.TagNumber(3)
  set createTime($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCreateTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreateTime() => $_clearField(3);

  @$pb.TagNumber(12)
  $core.int get guestPort => $_getIZ(3);
  @$pb.TagNumber(12)
  set guestPort($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(12)
  $core.bool hasGuestPort() => $_has(3);
  @$pb.TagNumber(12)
  void clearGuestPort() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get hasCustomData => $_getBF(4);
  @$pb.TagNumber(13)
  set hasCustomData($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(13)
  $core.bool hasHasCustomData() => $_has(4);
  @$pb.TagNumber(13)
  void clearHasCustomData() => $_clearField(13);

  @$pb.TagNumber(20)
  $1.TrafficSnapshot get relayToHostTraffic => $_getN(5);
  @$pb.TagNumber(20)
  set relayToHostTraffic($1.TrafficSnapshot value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasRelayToHostTraffic() => $_has(5);
  @$pb.TagNumber(20)
  void clearRelayToHostTraffic() => $_clearField(20);
  @$pb.TagNumber(20)
  $1.TrafficSnapshot ensureRelayToHostTraffic() => $_ensure(5);

  @$pb.TagNumber(21)
  $1.TrafficSnapshot get hostToRelayTraffic => $_getN(6);
  @$pb.TagNumber(21)
  set hostToRelayTraffic($1.TrafficSnapshot value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasHostToRelayTraffic() => $_has(6);
  @$pb.TagNumber(21)
  void clearHostToRelayTraffic() => $_clearField(21);
  @$pb.TagNumber(21)
  $1.TrafficSnapshot ensureHostToRelayTraffic() => $_ensure(6);

  @$pb.TagNumber(30)
  $pb.PbList<BridgeSnapshot> get bridges => $_getList(7);

  @$pb.TagNumber(40)
  TunnelEndData get endData => $_getN(8);
  @$pb.TagNumber(40)
  set endData(TunnelEndData value) => $_setField(40, value);
  @$pb.TagNumber(40)
  $core.bool hasEndData() => $_has(8);
  @$pb.TagNumber(40)
  void clearEndData() => $_clearField(40);
  @$pb.TagNumber(40)
  TunnelEndData ensureEndData() => $_ensure(8);
}

class TunnelSummaryList extends $pb.GeneratedMessage {
  factory TunnelSummaryList({
    $core.Iterable<TunnelSummary>? tunnels,
  }) {
    final result = create();
    if (tunnels != null) result.tunnels.addAll(tunnels);
    return result;
  }

  TunnelSummaryList._();

  factory TunnelSummaryList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelSummaryList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelSummaryList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..pPM<TunnelSummary>(1, _omitFieldNames ? '' : 'tunnels',
        subBuilder: TunnelSummary.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelSummaryList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelSummaryList copyWith(void Function(TunnelSummaryList) updates) =>
      super.copyWith((message) => updates(message as TunnelSummaryList))
          as TunnelSummaryList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelSummaryList create() => TunnelSummaryList._();
  @$core.override
  TunnelSummaryList createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelSummaryList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelSummaryList>(create);
  static TunnelSummaryList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<TunnelSummary> get tunnels => $_getList(0);
}

class TunnelInfoList extends $pb.GeneratedMessage {
  factory TunnelInfoList({
    $core.Iterable<TunnelInfo>? tunnels,
  }) {
    final result = create();
    if (tunnels != null) result.tunnels.addAll(tunnels);
    return result;
  }

  TunnelInfoList._();

  factory TunnelInfoList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelInfoList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelInfoList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..pPM<TunnelInfo>(1, _omitFieldNames ? '' : 'tunnels',
        subBuilder: TunnelInfo.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelInfoList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelInfoList copyWith(void Function(TunnelInfoList) updates) =>
      super.copyWith((message) => updates(message as TunnelInfoList))
          as TunnelInfoList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelInfoList create() => TunnelInfoList._();
  @$core.override
  TunnelInfoList createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelInfoList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelInfoList>(create);
  static TunnelInfoList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<TunnelInfo> get tunnels => $_getList(0);
}

class TunnelInfo extends $pb.GeneratedMessage {
  factory TunnelInfo({
    $core.String? key,
    $core.int? id,
    $fixnum.Int64? createTime,
    $core.String? password,
    $core.String? callbackAddress,
    $core.String? callbackToken,
    $core.String? hostAddress,
    $core.int? controlPort,
    $core.int? hostPort,
    $core.int? guestPort,
    $core.String? customData,
    $core.Iterable<ProtocolType>? protocolTypes,
    TunnelStatusSnapshot? statusSnapshot,
    TunnelTrafficRecord? trafficRecord,
    TunnelEndData? endData,
  }) {
    final result = create();
    if (key != null) result.key = key;
    if (id != null) result.id = id;
    if (createTime != null) result.createTime = createTime;
    if (password != null) result.password = password;
    if (callbackAddress != null) result.callbackAddress = callbackAddress;
    if (callbackToken != null) result.callbackToken = callbackToken;
    if (hostAddress != null) result.hostAddress = hostAddress;
    if (controlPort != null) result.controlPort = controlPort;
    if (hostPort != null) result.hostPort = hostPort;
    if (guestPort != null) result.guestPort = guestPort;
    if (customData != null) result.customData = customData;
    if (protocolTypes != null) result.protocolTypes.addAll(protocolTypes);
    if (statusSnapshot != null) result.statusSnapshot = statusSnapshot;
    if (trafficRecord != null) result.trafficRecord = trafficRecord;
    if (endData != null) result.endData = endData;
    return result;
  }

  TunnelInfo._();

  factory TunnelInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aI(2, _omitFieldNames ? '' : 'id')
    ..aInt64(3, _omitFieldNames ? '' : 'createTime')
    ..aOS(4, _omitFieldNames ? '' : 'password')
    ..aOS(5, _omitFieldNames ? '' : 'callbackAddress')
    ..aOS(6, _omitFieldNames ? '' : 'callbackToken')
    ..aOS(8, _omitFieldNames ? '' : 'hostAddress')
    ..aI(10, _omitFieldNames ? '' : 'controlPort')
    ..aI(11, _omitFieldNames ? '' : 'hostPort')
    ..aI(12, _omitFieldNames ? '' : 'guestPort')
    ..aOS(13, _omitFieldNames ? '' : 'customData')
    ..pc<ProtocolType>(
        14, _omitFieldNames ? '' : 'protocolTypes', $pb.PbFieldType.KE,
        valueOf: ProtocolType.valueOf,
        enumValues: ProtocolType.values,
        defaultEnumValue: ProtocolType.TCP)
    ..aOM<TunnelStatusSnapshot>(20, _omitFieldNames ? '' : 'statusSnapshot',
        subBuilder: TunnelStatusSnapshot.create)
    ..aOM<TunnelTrafficRecord>(21, _omitFieldNames ? '' : 'trafficRecord',
        subBuilder: TunnelTrafficRecord.create)
    ..aOM<TunnelEndData>(30, _omitFieldNames ? '' : 'endData',
        subBuilder: TunnelEndData.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelInfo copyWith(void Function(TunnelInfo) updates) =>
      super.copyWith((message) => updates(message as TunnelInfo)) as TunnelInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelInfo create() => TunnelInfo._();
  @$core.override
  TunnelInfo createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelInfo>(create);
  static TunnelInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get id => $_getIZ(1);
  @$pb.TagNumber(2)
  set id($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get createTime => $_getI64(2);
  @$pb.TagNumber(3)
  set createTime($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCreateTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreateTime() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get password => $_getSZ(3);
  @$pb.TagNumber(4)
  set password($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPassword() => $_has(3);
  @$pb.TagNumber(4)
  void clearPassword() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get callbackAddress => $_getSZ(4);
  @$pb.TagNumber(5)
  set callbackAddress($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCallbackAddress() => $_has(4);
  @$pb.TagNumber(5)
  void clearCallbackAddress() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get callbackToken => $_getSZ(5);
  @$pb.TagNumber(6)
  set callbackToken($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCallbackToken() => $_has(5);
  @$pb.TagNumber(6)
  void clearCallbackToken() => $_clearField(6);

  @$pb.TagNumber(8)
  $core.String get hostAddress => $_getSZ(6);
  @$pb.TagNumber(8)
  set hostAddress($core.String value) => $_setString(6, value);
  @$pb.TagNumber(8)
  $core.bool hasHostAddress() => $_has(6);
  @$pb.TagNumber(8)
  void clearHostAddress() => $_clearField(8);

  @$pb.TagNumber(10)
  $core.int get controlPort => $_getIZ(7);
  @$pb.TagNumber(10)
  set controlPort($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(10)
  $core.bool hasControlPort() => $_has(7);
  @$pb.TagNumber(10)
  void clearControlPort() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get hostPort => $_getIZ(8);
  @$pb.TagNumber(11)
  set hostPort($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(11)
  $core.bool hasHostPort() => $_has(8);
  @$pb.TagNumber(11)
  void clearHostPort() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get guestPort => $_getIZ(9);
  @$pb.TagNumber(12)
  set guestPort($core.int value) => $_setSignedInt32(9, value);
  @$pb.TagNumber(12)
  $core.bool hasGuestPort() => $_has(9);
  @$pb.TagNumber(12)
  void clearGuestPort() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get customData => $_getSZ(10);
  @$pb.TagNumber(13)
  set customData($core.String value) => $_setString(10, value);
  @$pb.TagNumber(13)
  $core.bool hasCustomData() => $_has(10);
  @$pb.TagNumber(13)
  void clearCustomData() => $_clearField(13);

  @$pb.TagNumber(14)
  $pb.PbList<ProtocolType> get protocolTypes => $_getList(11);

  @$pb.TagNumber(20)
  TunnelStatusSnapshot get statusSnapshot => $_getN(12);
  @$pb.TagNumber(20)
  set statusSnapshot(TunnelStatusSnapshot value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasStatusSnapshot() => $_has(12);
  @$pb.TagNumber(20)
  void clearStatusSnapshot() => $_clearField(20);
  @$pb.TagNumber(20)
  TunnelStatusSnapshot ensureStatusSnapshot() => $_ensure(12);

  @$pb.TagNumber(21)
  TunnelTrafficRecord get trafficRecord => $_getN(13);
  @$pb.TagNumber(21)
  set trafficRecord(TunnelTrafficRecord value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasTrafficRecord() => $_has(13);
  @$pb.TagNumber(21)
  void clearTrafficRecord() => $_clearField(21);
  @$pb.TagNumber(21)
  TunnelTrafficRecord ensureTrafficRecord() => $_ensure(13);

  @$pb.TagNumber(30)
  TunnelEndData get endData => $_getN(14);
  @$pb.TagNumber(30)
  set endData(TunnelEndData value) => $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasEndData() => $_has(14);
  @$pb.TagNumber(30)
  void clearEndData() => $_clearField(30);
  @$pb.TagNumber(30)
  TunnelEndData ensureEndData() => $_ensure(14);
}

class TunnelSecurityConfig extends $pb.GeneratedMessage {
  factory TunnelSecurityConfig({
    $core.bool? blockSimultaneousSameHost,
    $core.bool? allowWhitelistOnly,
    $core.Iterable<$core.String>? whitelist,
    $core.Iterable<$core.String>? blacklist,
  }) {
    final result = create();
    if (blockSimultaneousSameHost != null)
      result.blockSimultaneousSameHost = blockSimultaneousSameHost;
    if (allowWhitelistOnly != null)
      result.allowWhitelistOnly = allowWhitelistOnly;
    if (whitelist != null) result.whitelist.addAll(whitelist);
    if (blacklist != null) result.blacklist.addAll(blacklist);
    return result;
  }

  TunnelSecurityConfig._();

  factory TunnelSecurityConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TunnelSecurityConfig.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TunnelSecurityConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tunnel'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'blockSimultaneousSameHost')
    ..aOB(2, _omitFieldNames ? '' : 'allowWhitelistOnly')
    ..pPS(10, _omitFieldNames ? '' : 'whitelist')
    ..pPS(11, _omitFieldNames ? '' : 'blacklist')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelSecurityConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TunnelSecurityConfig copyWith(void Function(TunnelSecurityConfig) updates) =>
      super.copyWith((message) => updates(message as TunnelSecurityConfig))
          as TunnelSecurityConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TunnelSecurityConfig create() => TunnelSecurityConfig._();
  @$core.override
  TunnelSecurityConfig createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TunnelSecurityConfig getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TunnelSecurityConfig>(create);
  static TunnelSecurityConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get blockSimultaneousSameHost => $_getBF(0);
  @$pb.TagNumber(1)
  set blockSimultaneousSameHost($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBlockSimultaneousSameHost() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlockSimultaneousSameHost() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get allowWhitelistOnly => $_getBF(1);
  @$pb.TagNumber(2)
  set allowWhitelistOnly($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAllowWhitelistOnly() => $_has(1);
  @$pb.TagNumber(2)
  void clearAllowWhitelistOnly() => $_clearField(2);

  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get whitelist => $_getList(2);

  @$pb.TagNumber(11)
  $pb.PbList<$core.String> get blacklist => $_getList(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

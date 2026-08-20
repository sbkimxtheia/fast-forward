// This is a generated file - do not edit.
//
// Generated from traffic.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class TrafficSnapshot extends $pb.GeneratedMessage {
  factory TrafficSnapshot({
    $fixnum.Int64? totalBytes,
    $fixnum.Int64? totalPackets,
    $core.int? speedBytesPerSecond,
  }) {
    final result = create();
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (totalPackets != null) result.totalPackets = totalPackets;
    if (speedBytesPerSecond != null)
      result.speedBytesPerSecond = speedBytesPerSecond;
    return result;
  }

  TrafficSnapshot._();

  factory TrafficSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrafficSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrafficSnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'traffic'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'totalBytes')
    ..aInt64(2, _omitFieldNames ? '' : 'totalPackets')
    ..aI(3, _omitFieldNames ? '' : 'speedBytesPerSecond')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrafficSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrafficSnapshot copyWith(void Function(TrafficSnapshot) updates) =>
      super.copyWith((message) => updates(message as TrafficSnapshot))
          as TrafficSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrafficSnapshot create() => TrafficSnapshot._();
  @$core.override
  TrafficSnapshot createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrafficSnapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrafficSnapshot>(create);
  static TrafficSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get totalBytes => $_getI64(0);
  @$pb.TagNumber(1)
  set totalBytes($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTotalBytes() => $_has(0);
  @$pb.TagNumber(1)
  void clearTotalBytes() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get totalPackets => $_getI64(1);
  @$pb.TagNumber(2)
  set totalPackets($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotalPackets() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotalPackets() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get speedBytesPerSecond => $_getIZ(2);
  @$pb.TagNumber(3)
  set speedBytesPerSecond($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSpeedBytesPerSecond() => $_has(2);
  @$pb.TagNumber(3)
  void clearSpeedBytesPerSecond() => $_clearField(3);
}

class TrafficRecord extends $pb.GeneratedMessage {
  factory TrafficRecord({
    $fixnum.Int64? totalBytes,
    $fixnum.Int64? totalPackets,
  }) {
    final result = create();
    if (totalBytes != null) result.totalBytes = totalBytes;
    if (totalPackets != null) result.totalPackets = totalPackets;
    return result;
  }

  TrafficRecord._();

  factory TrafficRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrafficRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrafficRecord',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'traffic'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'totalBytes')
    ..aInt64(2, _omitFieldNames ? '' : 'totalPackets')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrafficRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrafficRecord copyWith(void Function(TrafficRecord) updates) =>
      super.copyWith((message) => updates(message as TrafficRecord))
          as TrafficRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrafficRecord create() => TrafficRecord._();
  @$core.override
  TrafficRecord createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrafficRecord getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrafficRecord>(create);
  static TrafficRecord? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get totalBytes => $_getI64(0);
  @$pb.TagNumber(1)
  set totalBytes($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTotalBytes() => $_has(0);
  @$pb.TagNumber(1)
  void clearTotalBytes() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get totalPackets => $_getI64(1);
  @$pb.TagNumber(2)
  set totalPackets($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotalPackets() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotalPackets() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

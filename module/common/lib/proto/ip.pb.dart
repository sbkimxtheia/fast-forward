// This is a generated file - do not edit.
//
// Generated from ip.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class IpInfo extends $pb.GeneratedMessage {
  factory IpInfo({
    $core.String? country,
    $core.String? countryCode,
    $core.String? region,
    $core.String? regionName,
    $core.String? city,
    $core.String? zip,
    $core.double? lat,
    $core.double? lon,
    $core.String? isp,
    $core.String? org,
    $core.String? as,
  }) {
    final result = create();
    if (country != null) result.country = country;
    if (countryCode != null) result.countryCode = countryCode;
    if (region != null) result.region = region;
    if (regionName != null) result.regionName = regionName;
    if (city != null) result.city = city;
    if (zip != null) result.zip = zip;
    if (lat != null) result.lat = lat;
    if (lon != null) result.lon = lon;
    if (isp != null) result.isp = isp;
    if (org != null) result.org = org;
    if (as != null) result.as = as;
    return result;
  }

  IpInfo._();

  factory IpInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory IpInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IpInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ip'),
      createEmptyInstance: create)
    ..aOS(2, _omitFieldNames ? '' : 'country')
    ..aOS(3, _omitFieldNames ? '' : 'countryCode')
    ..aOS(4, _omitFieldNames ? '' : 'region')
    ..aOS(5, _omitFieldNames ? '' : 'regionName')
    ..aOS(6, _omitFieldNames ? '' : 'city')
    ..aOS(7, _omitFieldNames ? '' : 'zip')
    ..aD(8, _omitFieldNames ? '' : 'lat', fieldType: $pb.PbFieldType.OF)
    ..aD(9, _omitFieldNames ? '' : 'lon', fieldType: $pb.PbFieldType.OF)
    ..aOS(10, _omitFieldNames ? '' : 'isp')
    ..aOS(11, _omitFieldNames ? '' : 'org')
    ..aOS(12, _omitFieldNames ? '' : 'as')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IpInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IpInfo copyWith(void Function(IpInfo) updates) =>
      super.copyWith((message) => updates(message as IpInfo)) as IpInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IpInfo create() => IpInfo._();
  @$core.override
  IpInfo createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static IpInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IpInfo>(create);
  static IpInfo? _defaultInstance;

  @$pb.TagNumber(2)
  $core.String get country => $_getSZ(0);
  @$pb.TagNumber(2)
  set country($core.String value) => $_setString(0, value);
  @$pb.TagNumber(2)
  $core.bool hasCountry() => $_has(0);
  @$pb.TagNumber(2)
  void clearCountry() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get countryCode => $_getSZ(1);
  @$pb.TagNumber(3)
  set countryCode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(3)
  $core.bool hasCountryCode() => $_has(1);
  @$pb.TagNumber(3)
  void clearCountryCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get region => $_getSZ(2);
  @$pb.TagNumber(4)
  set region($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasRegion() => $_has(2);
  @$pb.TagNumber(4)
  void clearRegion() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get regionName => $_getSZ(3);
  @$pb.TagNumber(5)
  set regionName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(5)
  $core.bool hasRegionName() => $_has(3);
  @$pb.TagNumber(5)
  void clearRegionName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get city => $_getSZ(4);
  @$pb.TagNumber(6)
  set city($core.String value) => $_setString(4, value);
  @$pb.TagNumber(6)
  $core.bool hasCity() => $_has(4);
  @$pb.TagNumber(6)
  void clearCity() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get zip => $_getSZ(5);
  @$pb.TagNumber(7)
  set zip($core.String value) => $_setString(5, value);
  @$pb.TagNumber(7)
  $core.bool hasZip() => $_has(5);
  @$pb.TagNumber(7)
  void clearZip() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get lat => $_getN(6);
  @$pb.TagNumber(8)
  set lat($core.double value) => $_setFloat(6, value);
  @$pb.TagNumber(8)
  $core.bool hasLat() => $_has(6);
  @$pb.TagNumber(8)
  void clearLat() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.double get lon => $_getN(7);
  @$pb.TagNumber(9)
  set lon($core.double value) => $_setFloat(7, value);
  @$pb.TagNumber(9)
  $core.bool hasLon() => $_has(7);
  @$pb.TagNumber(9)
  void clearLon() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get isp => $_getSZ(8);
  @$pb.TagNumber(10)
  set isp($core.String value) => $_setString(8, value);
  @$pb.TagNumber(10)
  $core.bool hasIsp() => $_has(8);
  @$pb.TagNumber(10)
  void clearIsp() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get org => $_getSZ(9);
  @$pb.TagNumber(11)
  set org($core.String value) => $_setString(9, value);
  @$pb.TagNumber(11)
  $core.bool hasOrg() => $_has(9);
  @$pb.TagNumber(11)
  void clearOrg() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get as => $_getSZ(10);
  @$pb.TagNumber(12)
  set as($core.String value) => $_setString(10, value);
  @$pb.TagNumber(12)
  $core.bool hasAs() => $_has(10);
  @$pb.TagNumber(12)
  void clearAs() => $_clearField(12);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

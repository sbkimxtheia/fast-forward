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

import 'package:protobuf/protobuf.dart' as $pb;

class NewConnectionRejectionReason extends $pb.ProtobufEnum {
  static const NewConnectionRejectionReason BLACKLISTED =
      NewConnectionRejectionReason._(0, _omitEnumNames ? '' : 'BLACKLISTED');
  static const NewConnectionRejectionReason NOT_WHITELISTED =
      NewConnectionRejectionReason._(
          1, _omitEnumNames ? '' : 'NOT_WHITELISTED');
  static const NewConnectionRejectionReason UNSUPPORTED_PROTOCOL =
      NewConnectionRejectionReason._(
          2, _omitEnumNames ? '' : 'UNSUPPORTED_PROTOCOL');
  static const NewConnectionRejectionReason UNKNOWN =
      NewConnectionRejectionReason._(3, _omitEnumNames ? '' : 'UNKNOWN');

  static const $core.List<NewConnectionRejectionReason> values =
      <NewConnectionRejectionReason>[
    BLACKLISTED,
    NOT_WHITELISTED,
    UNSUPPORTED_PROTOCOL,
    UNKNOWN,
  ];

  static final $core.List<NewConnectionRejectionReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static NewConnectionRejectionReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const NewConnectionRejectionReason._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');

import 'package:ff_common/proto/address.pb.dart';
import 'package:ff_common_widget/theme/fonts.dart';
import 'package:flutter/material.dart';

class AddressText extends StatelessWidget {
  final Address address;
  final double fontSize;
  final List<int>? ports;

  const AddressText(
    this.address, {
    super.key,
    this.ports,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: address.host,
          ),
          if (ports == null)
            TextSpan(
              text: ':${address.port}',
              style: const TextStyle(color: Colors.grey),
            ),
        ],
      ),
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        fontFamily: Fonts.JetBrainsMono,
        letterSpacing: -0.1,
      ),
      maxLines: 1,
    );
  }
}

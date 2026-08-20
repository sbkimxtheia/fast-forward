import 'package:ff_client_gui/tunnel/widget/address_list_editor.dart';
import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:ff_common_widget/container/light_box.dart';
import 'package:ff_common_widget/label/small.dart';
import 'package:flutter/material.dart';

class TunnelSecurityConfigEditor extends StatefulWidget {
  final TunnelSecurityConfig config;

  const TunnelSecurityConfigEditor(
    this.config, {
    super.key,
  });

  @override
  State<TunnelSecurityConfigEditor> createState() => _TunnelSecurityConfigEditorState();
}

class _TunnelSecurityConfigEditorState extends State<TunnelSecurityConfigEditor> {
  late final config = widget.config;

  late final whitelistAddTextEdit = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 20,
      children: [
        // whitelist
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 7,
          children: [
            LabelSmall('whitelist', Icons.check_circle),
            ListTile(
              title: Text('enable whitelist'),
              trailing: Checkbox(
                value: config.allowWhitelistOnly,
                onChanged: (v) {
                  setState(() => config.allowWhitelistOnly = v ?? false);
                },
              ),
            ),
            AddressListEditor(list: config.whitelist),
          ],
        ),

        // blacklist
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 7,
          children: [
            LabelSmall('blacklist', Icons.block),
            AddressListEditor(list: config.blacklist),
          ],
        ),

        Text('block simultaneous connections : ${config.blockSimultaneousSameHost}'),
      ],
    );
  }
}

import 'package:ff_common/proto/tunnel.pb.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TunnelSecurityConfigView extends StatelessWidget {
  final TunnelSecurityConfig config;

  const TunnelSecurityConfigView(this.config, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        if (config.allowWhitelistOnly)
          _label(Icons.check_circle, Colors.greenAccent, 'whitelist :\n${config.whitelist.join('\n')}', config.whitelist.length),

        _label(Icons.do_not_disturb_on_rounded, Colors.redAccent, 'blacklist : \n${config.blacklist.join('\n')}', config.blacklist.length),
      ],
    );
  }

  static Widget _label(IconData icon, Color color, String label, int value) {
    return Tooltip(
      message: label,
      child: Row(
        spacing: 5,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: color),
          Text('${value}', style: TextStyle(fontSize: 12, color: color)),
        ],
      ),
    );
  }
}

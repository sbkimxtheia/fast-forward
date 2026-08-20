import 'package:ff_client_gui/activation/state.dart';
import 'package:ff_client_gui/core.dart';
import 'package:ff_client_gui/screen/activation.dart';
import 'package:ff_client_gui/screen/main_v2.dart';
import 'package:flutter/material.dart';

class FastForwardClientGuiHomeScreen extends StatefulWidget {
  const FastForwardClientGuiHomeScreen({super.key});

  @override
  State<FastForwardClientGuiHomeScreen> createState() => _FastForwardClientGuiHomeScreenState();
}

class _FastForwardClientGuiHomeScreenState extends State<FastForwardClientGuiHomeScreen> {



  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FastForwardClientCore.activationStateStream,
      builder: (context, _) {
        final state = FastForwardClientCore.activationState;
        if (state is ActivationPresentState) {
          return MainScreen();
        }
        return FastForwardClientActivationScreen();
      },
    );
  }
}

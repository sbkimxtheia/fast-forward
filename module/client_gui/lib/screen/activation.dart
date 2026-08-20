import 'dart:async';

import 'package:ff_client_gui/activation/state.dart';
import 'package:ff_client_gui/auth/credential.dart';
import 'package:ff_client_gui/auth/login_session.dart';
import 'package:ff_client_gui/core.dart';
import 'package:ff_client_gui/widget/title.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart';

class FastForwardClientActivationScreen extends StatefulWidget {
  const FastForwardClientActivationScreen({
    super.key,
  });

  @override
  State<FastForwardClientActivationScreen> createState() => _FastForwardClientActivationScreenState();
}

class _FastForwardClientActivationScreenState extends State<FastForwardClientActivationScreen> {
  bool busy = false;
  bool error = false;

  // last credential
  UserCredential? credential;

  // login session
  LoginSession? loginSession;
  Timer? loginSessionCheckTimer;

  void tryInitLoginSession() async {
    if (busy) return;

    setState(() {
      busy = true;
    });

    loginSessionCheckTimer?.cancel();
    final session = await FastForwardClientCore.api.tryRequestNewLoginSession();
    if (session == null) {
      setState(() {
        error = true;
        busy = false;
      });
      return;
    }

    setState(() {
      loginSession = session;
      busy = false;
    });
    loginSessionCheckTimer = Timer.periodic(
      Duration(seconds: 2),
      (timer) async {
        // if login session is null or changed, stop checking
        if (this.loginSession == null || this.loginSession != session) {
          timer.cancel();
          return;
        }

        final expires = session.l_timestamp + session.duration;
        final now = DateTime.now().millisecondsSinceEpoch;
        if (now >= expires) {
          timer.cancel();
          setState(() {
            loginSession = null;
          });
          // TODO: show expired message
          return;
        }

        final credential = await FastForwardClientCore.api.tryCheckLoginSession(session.id, session.password);
        if (credential != null) {
          timer.cancel();
          setState(() {
            this.loginSession = null;
            this.credential = credential;
          });
          FastForwardClientCore.fetchActivation(credential: credential);
        }
      },
    );
    launchUrlString('${FastForwardClientCore.api.baseUrl}/login-session/verify/${session.id}');
  }

  @override
  void dispose() {
    loginSessionCheckTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FastForwardTitle(
        child: Builder(
          builder: (context) {
            if (busy) {
              return CircularProgressIndicator();
            }

            if (error) {
              return Text('An error occurred. Please try again.');
            }

            return StreamBuilder(
              stream: FastForwardClientCore.activationStateStream,
              builder: (context, _) {
                final state = FastForwardClientCore.activationState;

                if (state is ActivationPresentState) {
                  return Icon(Icons.question_mark);
                }

                if (state is ActivationFetchingState) {
                  return CircularProgressIndicator();
                }

                final loginSession = this.loginSession;

                // login session exists, show session id and wait for activation
                if (loginSession != null) {
                  return Column(
                    children: [
                      // show error icon if login session check is not active
                      if (loginSessionCheckTimer == null || !loginSessionCheckTimer!.isActive)
                        Icon(
                          Icons.error,
                        ),

                      // show session id
                      SelectableText(
                        loginSession.id,
                      ),
                    ],
                  );
                }

                final credential = this.credential;
                if (credential == null) {
                  return FilledButton(
                    child: Text('Login'),
                    onPressed: busy ? null : tryInitLoginSession,
                  );
                }

                return Column(
                  spacing: 10,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 5,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: Image.network(
                            credential.avatarUrl ?? '',
                            width: 40,
                            height: 40,
                          ),
                        ),
                        Text(credential.name),
                      ],
                    ),
                    FilledButton(
                      child: Text('Activate'),
                      onPressed: busy ? null : () => FastForwardClientCore.fetchActivation(credential: credential),
                    ),
                    FilledButton(
                      child: Text('Logout'),
                      onPressed: busy
                          ? null
                          : () {
                              setState(() {
                                this.credential = null;
                              });
                            },
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

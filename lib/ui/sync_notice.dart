/// Says so when the app is not connected to the municipal CRM, so a report
/// that stays on the device is never mistaken for one the CRM has received.
library;

import 'package:flutter/material.dart';

import '../state/app_state.dart';
import 'theme.dart';

class SyncNoticeFrame extends StatelessWidget {
  const SyncNoticeFrame({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return ListenableBuilder(
      listenable: state.gateway,
      builder: (context, _) {
        final gateway = state.gateway;
        final key = !gateway.isShared
            ? 'sync.localOnly'
            : (gateway.isLive ? null : 'sync.offline');
        if (key == null) return child;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Material(
              color: const Color(0xFFFFF1D6),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.sync_problem,
                        size: 20,
                        color: Palette.text,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          state.strings.t(key),
                          style: const TextStyle(
                            fontSize: 13,
                            color: Palette.text,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: child,
              ),
            ),
          ],
        );
      },
    );
  }
}

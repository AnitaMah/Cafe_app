import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/design_variant.dart';

/// The [DesignVariant.zeroUi] stand-in for on-screen buttons: a single large
/// voice affordance, since that trend pushes taps and labels aside in favor
/// of "just talk to it." There's no speech backend here — it's a UI sketch
/// of what the entry point looks like.
class VoicePrompt extends StatelessWidget {
  final String label;

  const VoicePrompt({super.key, this.label = 'Tap and say what you need'});

  @override
  Widget build(BuildContext context) {
    const palette = AppPalette.zeroUi;

    return Column(
      children: [
        Material(
          color: palette.accent,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Voice ordering is a design placeholder.'),
                ),
              );
            },
            child: const Padding(
              padding: EdgeInsets.all(28),
              child: Icon(Icons.mic_none_rounded, size: 36, color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          label,
          style: TextStyle(color: palette.textMuted, fontSize: 13),
        ),
      ],
    );
  }
}

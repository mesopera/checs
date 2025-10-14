import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../constants.dart';
import 'play_screen.dart';
import 'analyse_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenHeight = constraints.maxHeight;
          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: AppPaddings.leftpadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: screenHeight * 0.20),
                    const Text('CHECS', style: AppTextStyles.mainTitle),
                    SizedBox(height: screenHeight * 0.12),
                    _buildButton(context, 'PLAY', icon: Icons.play_arrow, iconColor: AppColors.appHighlight),
                    const SizedBox(height: 18),
                    _buildButton(context, 'ANALYSE', icon: Icons.analytics, iconColor: AppColors.text),
                    const SizedBox(height: 18),
                    _buildButton(context, 'SETTINGS', icon: Icons.settings, iconColor: AppColors.text),
                  ],
                ),
              ),

              // SafeArea(
              //   child: Align(
              //     alignment: Alignment.bottomRight,
              //     child: Padding(
              //       padding: const EdgeInsets.all(24.0),
              //       child: IconButton(
              //         onPressed: () {
              //           // Handle tap here
              //         },
              //         icon: Icon(
              //           Icons.info_outline,
              //           color: AppColors.text.withOpacity(0.5),
              //           size: 24,
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildButton(BuildContext context, String label, {IconData? icon, Color? iconColor}) {
    return SizedBox(
      width: 330,
      child: ElevatedButton(
        onPressed: () {
          if (label == 'PLAY') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PlayScreen()),
            );
          } else if (label == 'ANALYSE') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AnalyseScreen()),
            );
          } else if (label == 'SETTINGS') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsScreen()),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.button,
          foregroundColor: AppColors.text,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          alignment: Alignment.centerLeft,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: iconColor, size: 32),
              const SizedBox(width: 12),
            ],
            Text(label, style: AppTextStyles.Title),
          ],
        ),
      ),
    );
  }
}

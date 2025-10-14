import 'package:flutter/material.dart';
import '../constants.dart';
import 'home_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
                                SizedBox(height: screenHeight * 0.15),
                                _backButton(context, '<'),
                                const Text('SETTINGS', style: AppTextStyles.pageTitle),
                            ],
                        ),
                    ),
                ],
            );
        },
      ),
    );
  }

  Widget _backButton(BuildContext context, String label) {
    return SizedBox(
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.button,
          foregroundColor: AppColors.text,
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Text(label, style: AppTextStyles.mainTitle),
      ),
    );
  }
}
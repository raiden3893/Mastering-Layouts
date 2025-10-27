import 'package:flutter/material.dart';
import 'profile_picture.dart';
import 'profile_info.dart';
import 'profile_stats.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isHorizontal = constraints.maxWidth > 400; // Threshold for horizontal layout
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: isHorizontal ? _buildHorizontalLayout() : _buildVerticalLayout(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildVerticalLayout() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        ProfilePicture(),
        SizedBox(height: 16),
        ProfileInfo(),
        SizedBox(height: 24),
        ProfileStats(),
      ],
    );
  }

  Widget _buildHorizontalLayout() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const ProfilePicture(),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              ProfileInfo(),
              SizedBox(height: 24),
              ProfileStats(),
            ],
          ),
        ),
      ],
    );
  }
}

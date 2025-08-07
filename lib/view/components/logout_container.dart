import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LogoutContainer extends StatelessWidget {
  final VoidCallback onTap;

  const LogoutContainer({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/image/svg/logout_icon.svg', // Adjust filename accordingly
              height: 20,
              width: 20,
              colorFilter: const ColorFilter.mode(Colors.purple, BlendMode.srcIn),
            ),
            const SizedBox(width: 8),
            const Text(
              'Logout',
              style: TextStyle(
                color: Colors.purple,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:liquid_glass_demo/constants.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Row(
        children: [
          LiquidGlass(
            settings: getLiquidGlassSettings(),
            shape: LiquidRoundedSuperellipse(borderRadius: Radius.circular(50)),
            child: Center(
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: NetworkImage(profileImg),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Doe',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.pin_drop_rounded, color: Colors.white, size: 14),
                    const SizedBox(width: 2),
                    Text('New York, NY', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ),
          Spacer(),
          LiquidGlass(
            settings: getLiquidGlassSettings(color: Colors.grey.withAlpha(10)),
            shape: LiquidRoundedSuperellipse(borderRadius: Radius.circular(50)),
            child: SizedBox(
              width: 50,
              height: 50,
              child: Center(
                child: Icon(Icons.notifications, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

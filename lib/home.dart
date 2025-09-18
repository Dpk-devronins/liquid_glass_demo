import 'package:flutter/material.dart';
import 'package:liquid_glass_demo/constants.dart';
import 'package:liquid_glass_demo/widgets/app_images.dart';
import 'package:liquid_glass_demo/widgets/card.dart';
import 'package:liquid_glass_demo/widgets/search_widget.dart';
import 'package:liquid_glass_demo/widgets/top_bar.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color.fromARGB(255, 11, 9, 17),
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset(Images.space, fit: BoxFit.cover)),

         ListView(
  shrinkWrap: true,
  physics: const ClampingScrollPhysics(),
  children: [
    const TopBar(),
    const SearchWidget(),
    CardWidget(img: houseImages[0]),
    CardWidget(img: houseImages[1]),
    CardWidget(img: houseImages[2]),
  ],
),

          Positioned(
            bottom: 25,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LiquidGlass(
                  settings: getLiquidGlassSettings(
                    color: Colors.grey.withAlpha(10),
                  ),
                  shape: LiquidRoundedSuperellipse(
                    borderRadius: Radius.circular(50),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(Icons.home, color: Colors.white),
                        const SizedBox(width: 4),
                        Text('Home', style: TextStyle(color: Colors.white)),
                        const SizedBox(width: 10),
                        Icon(Icons.favorite, color: Colors.white),
                        const SizedBox(width: 22),
                        Icon(Icons.card_travel, color: Colors.white),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                LiquidGlass(
                  settings: getLiquidGlassSettings(
                    color: Colors.grey.withAlpha(10),
                  ),
                  shape: LiquidRoundedSuperellipse(
                    borderRadius: Radius.circular(50),
                  ),
                  child: InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          backgroundColor: Colors.transparent, 
                          insetPadding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 24,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: LiquidGlass(
                            settings: getLiquidGlassSettings(
                              color: Colors.white.withOpacity(0.05),
                            ),
                            shape: LiquidRoundedSuperellipse(
                              
                              borderRadius: Radius.circular(20),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.transparent,
                                  width: 1.5,
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    "Warning",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    "Don't use this",
                                    style: TextStyle(color: Colors.white70),
                                  ),
                                  const SizedBox(height: 20),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text(
                                        "OK",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),  
                          ),
                        ),
                      );
                    },   
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      child: const Icon(Icons.person, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

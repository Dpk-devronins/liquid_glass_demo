import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_demo/constants.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Stack(
        children: [
          LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: Radius.circular(50)),
            settings: getLiquidGlassSettings(),
            child: Container(height: 48),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(

                  child: TextFormField(
  decoration: InputDecoration(
    hintText: 'Search here',
    hintStyle: const TextStyle(
      color: Colors.white, // Placeholder color
    ),
    filled: true,
    fillColor: Colors.transparent, // Transparent background
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20), // <-- border radius here
      borderSide: BorderSide.none, // removes default underline/border
    ),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 12,
      vertical: 10,
    ),
  ),
  style: const TextStyle(
    color: Colors.black, // Text color
  ),
)


                  // child: CupertinoTextField(
                  //   placeholder: 'Search here',
                  //   decoration: const BoxDecoration(
                  //     color: Colors.transparent,
                  //   ),
                  //   padding: EdgeInsets.zero, 
                  //   style: const TextStyle(
                  //     color: CupertinoColors.black, 
                  //   ),
                  //   placeholderStyle: const TextStyle(
                  //     color: CupertinoColors.white, 
                  //   ),
                  // ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

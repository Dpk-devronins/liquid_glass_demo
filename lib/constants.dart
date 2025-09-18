
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

const profileImg =
    'https://cdn.pixabay.com/photo/2022/12/24/21/14/portrait-7676482_1280.jpg';

const bgImages = [  'https://picsum.photos/800/1200'];

const Color bgColor = Color.fromARGB(255, 10, 48, 102);

const houseImages = [
  'https://cdn.pixabay.com/photo/2013/10/12/18/05/villa-194671_1280.jpg',
  'https://cdn.pixabay.com/photo/2020/04/17/12/28/pool-5055009_1280.jpg',
  'https://cdn.pixabay.com/photo/2016/08/25/21/38/home-1620736_1280.jpg',
];

LiquidGlassSettings getLiquidGlassSettings({
  Color? color = Colors.transparent,
}) {
  return LiquidGlassSettings(
    thickness: 15,
    lightAngle: 0.8 * 3.14,
    ambientStrength: 2,
    blend: 2,
    glassColor: color!,
  );
}

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
Container(
    width: 402,
    height: 1085,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(color: Colors.white),
    child: Stack(
        children: [
            Positioned(
                left: -442,
                top: 0,
                child: Container(
                    width: 402,
                    height: 154,
                    child: Stack(
                        children: [
                            Positioned(
                                left: 0,
                                top: 0,
                                child: Container(
                                    width: 402,
                                    height: 154,
                                    decoration: BoxDecoration(color: const Color(0xFF4682B4)),
                                ),
                            ),
                            Positioned(
                                left: 39,
                                top: 97,
                                child: SizedBox(
                                    width: 324,
                                    height: 49,
                                    child: Text(
                                        'Home',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 30,
                                            fontFamily: 'Karla',
                                            fontWeight: FontWeight.w700,
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 15,
                                top: 25,
                                child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    spacing: 10,
                                    children: [
                                        Container(
                                            width: 48,
                                            height: 48,
                                            clipBehavior: Clip.antiAlias,
                                            decoration: BoxDecoration(),
                                            child: Stack(),
                                        ),
                                    ],
                                ),
                            ),
                        ],
                    ),
                ),
            ),
            Positioned(
                left: 40,
                top: 200,
                child: Container(
                    width: 333,
                    height: 841,
                    child: Stack(
                        children: [
                            Positioned(
                                left: 0,
                                top: 202,
                                child: Container(
                                    width: 29,
                                    height: 29,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 2)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 0,
                                top: 202,
                                child: Container(
                                    width: 29,
                                    height: 29,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 2)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 3,
                                top: 205,
                                child: Container(width: 24, height: 24, child: Stack()),
                            ),
                            Positioned(
                                left: 51,
                                top: 269,
                                child: Container(width: 16, height: 16, child: Stack()),
                            ),
                            Positioned(
                                left: 51,
                                top: 319,
                                child: Container(width: 16, height: 16, child: Stack()),
                            ),
                            Positioned(
                                left: 47,
                                top: 205,
                                child: SizedBox(
                                    width: 386,
                                    height: 23,
                                    child: Text(
                                        'Step 2: \n',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontFamily: 'Karla',
                                            fontWeight: FontWeight.w700,
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 47,
                                top: 220,
                                child: Text(
                                    'Experiencing Your Thinking Modes',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 18,
                                        fontFamily: 'Karla',
                                        fontWeight: FontWeight.w400,
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 0,
                                top: 101,
                                child: Container(
                                    width: 29,
                                    height: 29,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 2)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 0,
                                top: 101,
                                child: Container(
                                    width: 29,
                                    height: 29,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 2)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 47,
                                top: 104,
                                child: SizedBox(
                                    width: 386,
                                    height: 23,
                                    child: Text(
                                        'Step 1: \n',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontFamily: 'Karla',
                                            fontWeight: FontWeight.w700,
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 47,
                                top: 119,
                                child: Text(
                                    'Recognizing Your Thinking Modes',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 18,
                                        fontFamily: 'Karla',
                                        fontWeight: FontWeight.w400,
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 0,
                                top: 373,
                                child: Container(
                                    width: 29,
                                    height: 29,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 2)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 49,
                                top: 267,
                                child: Container(
                                    width: 19,
                                    height: 19,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 1)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 49,
                                top: 317,
                                child: Container(
                                    width: 19,
                                    height: 19,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 1)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 47,
                                top: 376,
                                child: SizedBox(
                                    width: 386,
                                    height: 23,
                                    child: Text(
                                        'Step 3: \n',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontFamily: 'Karla',
                                            fontWeight: FontWeight.w700,
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 47,
                                top: 391,
                                child: Text(
                                    'Rewiring Your Brain',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 18,
                                        fontFamily: 'Karla',
                                        fontWeight: FontWeight.w400,
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 0,
                                top: 711,
                                child: Container(
                                    width: 29,
                                    height: 29,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 2)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 47,
                                top: 714,
                                child: SizedBox(
                                    width: 386,
                                    height: 23,
                                    child: Text(
                                        'Reflection on the Training',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontFamily: 'Karla',
                                            fontWeight: FontWeight.w700,
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 0,
                                top: 812,
                                child: Container(
                                    width: 29,
                                    height: 29,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 2)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 47,
                                top: 815,
                                child: SizedBox(
                                    width: 386,
                                    height: 23,
                                    child: Text(
                                        'Done!',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontFamily: 'Karla',
                                            fontWeight: FontWeight.w700,
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 14,
                                top: 130,
                                child: Container(
                                    transform: Matrix4.identity()..translate(0.0, 0.0)..rotateZ(1.57),
                                    width: 72,
                                    decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                                width: 1,
                                                strokeAlign: BorderSide.strokeAlignCenter,
                                            ),
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 14,
                                top: 229,
                                child: Container(
                                    transform: Matrix4.identity()..translate(0.0, 0.0)..rotateZ(1.57),
                                    width: 144,
                                    decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                                width: 1,
                                                strokeAlign: BorderSide.strokeAlignCenter,
                                            ),
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 14,
                                top: 402,
                                child: Container(
                                    transform: Matrix4.identity()..translate(0.0, 0.0)..rotateZ(1.57),
                                    width: 310,
                                    decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                                width: 1,
                                                strokeAlign: BorderSide.strokeAlignCenter,
                                            ),
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 3,
                                top: 104,
                                child: Container(width: 24, height: 24, child: Stack()),
                            ),
                            Positioned(
                                left: 0,
                                top: 0,
                                child: Container(
                                    width: 29,
                                    height: 29,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 2)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 0,
                                top: 0,
                                child: Container(
                                    width: 29,
                                    height: 29,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 2)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 47,
                                top: 3,
                                child: SizedBox(
                                    width: 386,
                                    height: 23,
                                    child: Text(
                                        'Introduction',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontFamily: 'Karla',
                                            fontWeight: FontWeight.w700,
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 14,
                                top: 29,
                                child: Container(
                                    transform: Matrix4.identity()..translate(0.0, 0.0)..rotateZ(1.57),
                                    width: 72,
                                    decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                                width: 1,
                                                strokeAlign: BorderSide.strokeAlignCenter,
                                            ),
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 3,
                                top: 3,
                                child: Container(width: 24, height: 24, child: Stack()),
                            ),
                            Positioned(
                                left: 79,
                                top: 316,
                                child: Text(
                                    'Thinking Modes and Daily Activities',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontFamily: 'Karla',
                                        fontWeight: FontWeight.w400,
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 79,
                                top: 267,
                                child: Text(
                                    'Troubling Situation Mapping',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontFamily: 'Karla',
                                        fontWeight: FontWeight.w400,
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 51,
                                top: 455,
                                child: Container(width: 16, height: 16, child: Stack()),
                            ),
                            Positioned(
                                left: 49,
                                top: 453,
                                child: Container(
                                    width: 19,
                                    height: 19,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 1)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 49,
                                top: 503,
                                child: Container(
                                    width: 19,
                                    height: 19,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 1)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 79,
                                top: 502,
                                child: Container(
                                    width: 38,
                                    height: 18,
                                    child: Stack(
                                        children: [
                                            Positioned(
                                                left: 0,
                                                top: 0,
                                                child: Text(
                                                    'Day 2',
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 15,
                                                        fontFamily: 'Karla',
                                                        fontWeight: FontWeight.w400,
                                                    ),
                                                ),
                                            ),
                                        ],
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 79,
                                top: 453,
                                child: Text(
                                    'Day 1',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontFamily: 'Karla',
                                        fontWeight: FontWeight.w400,
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 49,
                                top: 552,
                                child: Container(
                                    width: 19,
                                    height: 19,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 1)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 49,
                                top: 602,
                                child: Container(
                                    width: 19,
                                    height: 19,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 1)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 79,
                                top: 601,
                                child: Text(
                                    'Day 4',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontFamily: 'Karla',
                                        fontWeight: FontWeight.w400,
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 49,
                                top: 652,
                                child: Container(
                                    width: 19,
                                    height: 19,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 1)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 79,
                                top: 651,
                                child: Text(
                                    'Day 5',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontFamily: 'Karla',
                                        fontWeight: FontWeight.w400,
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 47,
                                top: 764,
                                child: Container(
                                    width: 19,
                                    height: 19,
                                    decoration: ShapeDecoration(
                                        color: const Color(0x00D9D9D9),
                                        shape: OvalBorder(side: BorderSide(width: 1)),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 77,
                                top: 763,
                                child: Text(
                                    'Reflection questions',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontFamily: 'Karla',
                                        fontWeight: FontWeight.w400,
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 79,
                                top: 552,
                                child: Text(
                                    'Day 3',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontFamily: 'Karla',
                                        fontWeight: FontWeight.w400,
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 14,
                                top: 740,
                                child: Container(
                                    transform: Matrix4.identity()..translate(0.0, 0.0)..rotateZ(1.57),
                                    width: 72,
                                    decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                                width: 1,
                                                strokeAlign: BorderSide.strokeAlignCenter,
                                            ),
                                        ),
                                    ),
                                ),
                            ),
                        ],
                    ),
                ),
            ),
            Positioned(
                left: 0,
                top: 0,
                child: Container(
                    width: 402,
                    height: 154,
                    child: Stack(
                        children: [
                            Positioned(
                                left: 0,
                                top: 0,
                                child: Container(
                                    width: 402,
                                    height: 154,
                                    decoration: BoxDecoration(color: const Color(0xFF4682B4)),
                                ),
                            ),
                            Positioned(
                                left: 39,
                                top: 97,
                                child: SizedBox(
                                    width: 324,
                                    height: 49,
                                    child: Text(
                                        'Workbook',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 30,
                                            fontFamily: 'Karla',
                                            fontWeight: FontWeight.w700,
                                            shadows: [Shadow(offset: Offset(1, 1), blurRadius: 4, color: Color(0xFF000000).withOpacity(0.25))],
                                        ),
                                    ),
                                ),
                            ),
                            Positioned(
                                left: 15,
                                top: 25,
                                child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    spacing: 10,
                                    children: [
                                        Container(
                                            width: 48,
                                            height: 48,
                                            clipBehavior: Clip.antiAlias,
                                            decoration: BoxDecoration(),
                                            child: Stack(),
                                        ),
                                    ],
                                ),
                            ),
                        ],
                    ),
                ),
            ),
        ],
    ),
)
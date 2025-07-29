// lib/view/pages/homepage.dart
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90.0,
        backgroundColor: const Color(0xFF4682B4),
        centerTitle: true,
        title: const Padding(
          padding: EdgeInsets.only(
            top: 25.0,
          ), // the higher the value the lower the text
          child: Text(
            'Home',
            textAlign: TextAlign.center,
            maxLines: 2, // <--- Limit to 2 lines
            overflow: TextOverflow
                .ellipsis, // <--- Add ellipsis if it overflows horizontally
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontFamily: 'Karla',
              fontWeight: FontWeight.w700,
              // shadows: [
              //   Shadow(
              //     offset: Offset(1, 1),
              //     blurRadius: 4,
              //     color: Color(0xFF000000),
              //   ),
              // ],
            ),
          ),
        ),
        // title: Text('Home', style: TextStyle(color: Colors.white)),
        // leading: IconButton(
        //   icon: Icon(Icons.menu, size: 45, color: Colors.white),
        //   onPressed: () {},
        // ),
      ),
      drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))],)
      ),
      body: Container(
        padding: const EdgeInsets.all(50.0),
        child: Column(
          //stacks all the boxes
          children: [
            // --------- Welcome Message -----------
            const SizedBox(
              width: 353,
              height: 87,
              child: Text(
                'Welcome Jessica!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            // ------------- continue/start button ---------------
            ElevatedButton(
              onPressed: () {
                print('Previous Workbooks ElevatedButton tapped!');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDDDDDD),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3),
                ),
                minimumSize: const Size.fromHeight(100),
                padding: const EdgeInsets.symmetric(vertical: 15.0),
              ),
              child: const Text(
                'Continue your Active-Decision Making Workbook here',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 40), // Spacer between the wigets
            //---------------- Previous Workbooks -----------------
            Container(
              width: 356,
              height: 33,
              decoration: ShapeDecoration(
                color: const Color(0xFFDDDDDD),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              child: const Center(
                // Add Center to ensure the Text is centered vertically too
                child: Text(
                  'Previous Workbooks',
                  textAlign: TextAlign.center,
                  maxLines: null, // Allow it to wrap infinitly
                  overflow: TextOverflow
                      .clip, // Text will be clipped if it exceeds maxLines
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18, // Your base font size
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

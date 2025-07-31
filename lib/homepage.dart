// lib/homepage.dart (or lib/view/pages/homepage.dart depending on your structure)
import 'package:flutter/material.dart';

import 'package:attempt1/decision_map_1/decision_page.dart'; // Import the DecisionPage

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
            ),
          ),
        ),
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
                'Welcome!',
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
                // Navigate to the DecisionPage when the button is pressed
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DecisionPage()),
                );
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
                'Begin an Active-Decision Making Workbook here',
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
                child: Text(
                  'Previous Workbooks',
                  textAlign: TextAlign.center,
                  maxLines: null,
                  overflow: TextOverflow.clip,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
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

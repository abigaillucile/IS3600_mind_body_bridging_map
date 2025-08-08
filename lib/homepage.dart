import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_1/decision_page.dart';
import 'package:attempt1/models/decision_session.dart'; // ✅ Add this

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Future<void> _showConfirmationDialog(BuildContext context) async {
    bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Start New Workbook?"),
        content: const Text("This will delete your current progress."),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: const Text("Start New"),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      DecisionSession.instance.reset(); // ✅ Reset session
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const DecisionPage()),
      );
    }
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
        // toolbarHeight: 90.0,
        // backgroundColor: const Color(0xFF4682B4),
        // centerTitle: true,
        // title: const Padding(
        //   padding: EdgeInsets.only(top: 25.0),
        //   child: Text(
        //     'Home',
        //     textAlign: TextAlign.center,
        //     maxLines: 2,
        //     overflow: TextOverflow.ellipsis,
        //     style: TextStyle(
        //       color: Colors.white,
        //       fontSize: 30,
        //       fontFamily: 'Karla',
        //       fontWeight: FontWeight.w400,
        //     ),
        //   ),
        // ),
      ),
      drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: Container(
        padding: const EdgeInsets.all(50.0),
        child: Column(
          children: [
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
            ElevatedButton(
              onPressed: () => _showConfirmationDialog(context), // ✅ Updated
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
                  fontSize: 20,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 40),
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
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w400,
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

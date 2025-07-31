import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Still needed if you use it elsewhere, but not for this page's timestamp
import 'package:attempt1/decision_map_1/reflection_pages/reflection2.dart';

class Reflection1Page extends StatefulWidget {
  // Removed initialTimestamp as it's no longer displayed here
  // If you need to pass it to the next page, it should still be passed from thought_page.dart
  // and received here, then passed on. For now, removing display.
  final DateTime initialTimestamp; // Keep this to pass to next pages

  Reflection1Page({super.key, required this.initialTimestamp}); // Removed 'const'

  @override
  State<Reflection1Page> createState() => _Reflection1PageState();
}

class _Reflection1PageState extends State<Reflection1Page> {
  final TextEditingController _responseController = TextEditingController();

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Removed timestamp formatting variables
    String formattedDate = DateFormat('MM/dd/yyyy').format(widget.initialTimestamp);
    String formattedTime = DateFormat('hh:mm a').format(widget.initialTimestamp);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90.0,
        backgroundColor: const Color(0xFF4682B4),
        centerTitle: true,
        title: const Padding(
          padding: EdgeInsets.only(top: 30.0),
          child: Text(
            'Reflection',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontFamily: 'Karla',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, size: 45, color: Colors.white),
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 0.0, right: 16.0),
            child: ElevatedButton(
              onPressed: () {
                // TODO: Future Database Integration - Save response for Q1
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Reflection2Page(
                      initialTimestamp: widget.initialTimestamp, // Pass timestamp
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 73, 153, 218),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              ),
              child: const Row(
                children: [
                  Text(
                    'Next Question',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))],)
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Removed Timestamp Row
              const SizedBox(height: 20), // Adjusted spacing after removed timestamp
              // Question Number - NOW CENTERED
              Center( // <--- Added Center widget
                child: const Text(
                  '1 of 4',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Question Prompt
              const Text(
                'Is your mind cluttered or clear?',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 30),
              // Response Text Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: TextField(
                  controller: _responseController,
                  textAlign: TextAlign.start,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  decoration: const InputDecoration(
                    hintText: 'Write your response here...',
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 18,
                      fontFamily: 'Karla',
                      fontWeight: FontWeight.w400,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
// lib/decision_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:attempt1/thought_page.dart'; 

class DecisionPage extends StatefulWidget {
  const DecisionPage({super.key});

  @override
  State<DecisionPage> createState() => _DecisionPageState();
}

class _DecisionPageState extends State<DecisionPage> {
  final TextEditingController _decisionController = TextEditingController();

  @override
  void dispose() {
    _decisionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('MM/dd/yyyy').format(now);
    String formattedTime = DateFormat('hh:mm a').format(now);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90.0,
        backgroundColor: const Color(0xFF4682B4),
        centerTitle: true,
        title: const Padding(
          padding: EdgeInsets.only(top: 30.0),
          child: Text(
            'Decision',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontFamily: 'Karla',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        // leading: IconButton(
        //   icon: const Icon(Icons.menu, size: 45, color: Colors.white),
        //   onPressed: () {
        //     // TODO: Implement drawer functionality
        //   },
        // ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 0.0, right: 16.0),
            child: ElevatedButton(
              onPressed: () {
                // Navigate to the ThoughtPage and pass the input text
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ThoughtPage(
                      decisionText: _decisionController.text, // Pass the text
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 73, 153, 218),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              ),
              child: const Row(
                children: [
                  Text(
                    'Next Step',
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
      body: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timestamp
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  formattedDate,
                  style: const TextStyle(
                    fontSize: 16,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  formattedTime,
                  style: const TextStyle(
                    fontSize: 16,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Text Instruction
            const Text(
              'Think of a current decision that you have to make. Write it in the oval below.',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontFamily: 'Karla',
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 30),
            // Oval Text Input Field
            Center(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Decision',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Karla',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _decisionController,
                      textAlign: TextAlign.center,
                      maxLines: null, // Allows multiple lines of input
                      decoration: InputDecoration(
                        hintText: 'Write your decision here...',
                        hintStyle: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 18,
                          fontFamily: 'Karla',
                          fontWeight: FontWeight.w400,
                        ),
                        border: InputBorder.none, // Removes the default underline
                        isDense: true, // Reduces vertical space
                        contentPadding: EdgeInsets.zero, // Removes internal padding
                      ),
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontFamily: 'Karla',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

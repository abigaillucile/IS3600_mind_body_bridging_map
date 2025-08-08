import 'package:attempt1/decision_map_2/decision_map2.dart';
import 'package:attempt1/decision_map_2/reflection_pages/reflection5.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:attempt1/models/decision_session.dart';


class Reflection4Page extends StatefulWidget {
  final DateTime initialTimestamp;

  const Reflection4Page({super.key, required this.initialTimestamp});

  @override
  State<Reflection4Page> createState() => _Reflection4PageState();
}

class _Reflection4PageState extends State<Reflection4Page> {
  final TextEditingController _responseController = TextEditingController();

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat(
      'MM/dd/yyyy',
    ).format(widget.initialTimestamp);
    String formattedTime = DateFormat(
      'hh:mm a',
    ).format(widget.initialTimestamp);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
        // toolbarHeight: 90.0,
        // backgroundColor: const Color(0xFF4682B4),
        // centerTitle: true,
        // title: const Padding(
        //   padding: EdgeInsets.only(top: 30.0),
        //   child: Text(
        //     'Reflection',
        //     textAlign: TextAlign.center,
        //     style: TextStyle(
        //       color: Colors.white,
        //       fontSize: 25,
        //       fontFamily: 'Karla',
        //       fontWeight: FontWeight.w400,
        //     ),
        //   ),
        // ),
      ),
      drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 50.0,
            vertical: 20.0,
          ), // adjusted from 40 to 50
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Removed Timestamp Row
              const SizedBox(
                height: 20,
              ), // Adjusted spacing after removed timestamp
              // Question Number - NOW CENTERED
              Center(
                // <--- Added Center widget
                child: const Text(
                  '4 of 4',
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
                'Describe what the impaired functioning/thinking mode does to your thoughts, feelings, and actions:',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 30),
              // Response Text Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 20.0,
                  horizontal: 20.0,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(10),
                  // border: Border.all(color: Colors.grey.shade400),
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
                      fontSize: 15,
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
              const SizedBox(height: 40),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    DecisionSession.instance.reflections['reflection4'] =
                        _responseController.text.trim();

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DecisionMap2Page(
                          initialTimestamp: widget.initialTimestamp,
                        ),
                      ),
                    );
                  },
                  // next step button
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 73, 153, 218),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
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
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

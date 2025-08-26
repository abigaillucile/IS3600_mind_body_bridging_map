import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_2/summary.dart';
import 'package:attempt1/services/session_repository.dart';

class Reflection8Page extends StatefulWidget {
  final DateTime initialTimestamp;

  const Reflection8Page({super.key, required this.initialTimestamp});

  @override
  State<Reflection8Page> createState() => _Reflection8PageState();
}

class _Reflection8PageState extends State<Reflection8Page> {
  final TextEditingController _responseController = TextEditingController();

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // String formattedDate = DateFormat(
    //   'MM/dd/yyyy',
    // ).format(widget.initialTimestamp);
    // String formattedTime = DateFormat(
    //   'hh:mm a',
    // ).format(widget.initialTimestamp);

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
        //       fontWeight: FontWeight.w700,
        //     ),
        //   ),
        // ),
      ),
      drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Center(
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
              const Text(
                'Is your decision-making ability better after you do the maps? Describe how:',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 30),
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
              const SizedBox(height: 40),
              Center(
                child: ElevatedButton(
                  onPressed: () async {
  // Save the last reflection answer first (you already added this earlier):
  // DecisionSession.instance.reflections['reflection8'] =
  //     _responseController.text.trim();

  // Show a simple blocking loader
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(child: CircularProgressIndicator()),
  );

  try {
    await SessionRepository.instance.submitCurrentSession();

    // Dismiss the loader
    if (context.mounted) Navigator.of(context).pop();

    // Navigate to Summary (use the original timestamp)
    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SummaryPage(
            initialTimestamp: widget.initialTimestamp,
          ),
        ),
      );
    }

    // NOTE: We do NOT reset here. Keep your existing reset on Summary’s
    // "Start New Workbook" button. That way, nothing is cleared before upload.

  } catch (e) {
    if (context.mounted) Navigator.of(context).pop(); // close loader
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save session: $e')),
      );
    }
  }
},
                  // onPressed: () {
                  
                  //   Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //       builder: (context) => SummaryPage(
                  //         initialTimestamp: widget.initialTimestamp,
                  //       ),
                  //     ),
                  //   );
                  // },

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
                        'Finish',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

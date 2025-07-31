// lib/thought_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:attempt1/reflection1.dart'; // Import the ReflectionPage

class ThoughtPage extends StatefulWidget {
  final String? decisionText;
  final DateTime initialTimestamp; // Receive the DateTime object

  const ThoughtPage({
    super.key,
    this.decisionText,
    required this.initialTimestamp, // Make timestamp required
  });

  @override
  State<ThoughtPage> createState() => _ThoughtPageState();
}

class _ThoughtPageState extends State<ThoughtPage> {
  // List to store all the user's thoughts
  final List<String> _thoughts = [];
  // Controller for the current thought input field
  final TextEditingController _thoughtController = TextEditingController();
  // Flag to determine if the input field is currently active
  bool _isAddingThought = false;
  // FocusNode to detect when the TextField loses focus (e.g., keyboard dismissed)
  final FocusNode _thoughtFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Listen for focus changes on the thought input field
    _thoughtFocusNode.addListener(_handleFocusChange);

    // TODO: Future Database Integration - Load existing thoughts for this decision
    // When you implement a database, this is where you would load previously
    // saved thoughts associated with the decisionText and initialTimestamp.
    // Example: _loadThoughtsFromDatabase(widget.decisionText, widget.initialTimestamp);
    // This would populate the _thoughts list.
  }

  // Handles focus changes for the TextField
  void _handleFocusChange() {
    if (!_thoughtFocusNode.hasFocus && _isAddingThought) {
      // If the TextField loses focus AND we were in adding mode,
      // and there's text, save it.
      if (_thoughtController.text.trim().isNotEmpty) {
        _addThought();
      } else {
        // If no text was entered, just revert to button state
        setState(() {
          _isAddingThought = false;
        });
      }
    }
  }

  // Function to add a thought to the list
  void _addThought() {
    final String newThought = _thoughtController.text.trim();
    if (newThought.isNotEmpty) {
      setState(() {
        _thoughts.add(newThought);
        _thoughtController.clear(); // Clear the input field
        _isAddingThought = false; // Switch back to showing the "Add a thought" button
      });
      // TODO: Future Database Integration - Save the new thought to the database
      // This is where you would save 'newThought' along with 'widget.decisionText'
      // and 'widget.initialTimestamp' to your Firestore database.
      // Example: _saveThoughtToDatabase(newThought, widget.decisionText, widget.initialTimestamp);
    } else {
      // If user presses enter on an empty field, just switch back to button
      setState(() {
        _isAddingThought = false;
      });
    }
  }

  @override
  void dispose() {
    _thoughtController.dispose();
    _thoughtFocusNode.removeListener(_handleFocusChange);
    _thoughtFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use the initial timestamp received from the DecisionPage
    String formattedDate = DateFormat('MM/dd/yyyy').format(widget.initialTimestamp);
    String formattedTime = DateFormat('hh:mm a').format(widget.initialTimestamp);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90.0, // Keeping consistent with DecisionPage's original toolbarHeight
        backgroundColor: const Color(0xFF4682B4),
        centerTitle: true,
        title: const Padding(
          padding: EdgeInsets.only(top: 30.0),
          child: Text(
            'Decision Map 1', // Consistent app bar title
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
            // TODO: Implement drawer functionality
          },
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 0.0, right: 16.0),
            child: ElevatedButton(
              onPressed: () {
                // Navigate to the ReflectionPage
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Reflection1()),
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
                    'Reflection', // Button text as requested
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
        padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0), // Consistent padding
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
              'Next, take a couple of minutes to jot down whatever thoughts that come to mind about the decision around the oval. Be as specific as you can. Work quickly, without self-editing or any judgment.', // Exact text as requested
              style: TextStyle(
                color: Colors.black,
                fontSize: 20, // Adjusted font size to match prototype
                fontFamily: 'Karla',
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 30),
            // Oval Decision Display (uneditable)
            Center(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(50), // Oval shape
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
                    Text(
                      widget.decisionText ?? 'No decision entered.', // Display passed decision
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey.shade800, // Slightly darker for readability
                        fontSize: 18,
                        fontFamily: 'Karla',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30), // Spacer after decision oval

            // Display existing thoughts
            Expanded( // Use Expanded to allow the Column of thoughts to take available space
              child: SingleChildScrollView( // Allow scrolling if many thoughts
                child: Column(
                  children: _thoughts.map((thought) =>
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20.0), // Space between thoughts
                        child: _buildSavedThoughtContainer(thought),
                      )
                  ).toList(),
                ),
              ),
            ),

            // Conditional "Add a thought" button or TextField
            if (!_isAddingThought)
              _buildAddThoughtButton()
            else
              _buildThoughtInputField(),

            const SizedBox(height: 20), // Space at the bottom
          ],
        ),
      ),
    );
  }

  // Widget builder for a saved thought container
  Widget _buildSavedThoughtContainer(String thoughtText) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      decoration: BoxDecoration(
        color: const Color(0xFFDDDDDD), // Light grey background
        borderRadius: BorderRadius.circular(3), // Squared edges
      ),
      child: Text(
        thoughtText,
        style: TextStyle(
          color: Colors.grey.shade800,
          fontSize: 18,
          fontFamily: 'Karla',
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  // Widget builder for the "Add a thought" button
  Widget _buildAddThoughtButton() {
    return GestureDetector( // Use GestureDetector for custom tap detection
      onTap: () {
        setState(() {
          _isAddingThought = true; // Switch to showing the input field
        });
        // Request focus after the TextField is built in the next frame
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _thoughtFocusNode.requestFocus();
        });
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
        decoration: BoxDecoration(
          color: const Color(0xFFDDDDDD), // Light grey background
          borderRadius: BorderRadius.circular(3), // Squared edges
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, color: Colors.black, size: 24),
            SizedBox(width: 10),
            Text(
              'Add a thought',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontFamily: 'Karla',
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget builder for the thought input field
  Widget _buildThoughtInputField() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      decoration: BoxDecoration(
        color: const Color(0xFFDDDDDD), // Light grey background
        borderRadius: BorderRadius.circular(3), // Squared edges
      ),
      child: TextField(
        controller: _thoughtController,
        focusNode: _thoughtFocusNode, // Attach the focus node
        textAlign: TextAlign.start, // Align text to start as per screenshot
        maxLines: null, // Allows multiple lines of input
        keyboardType: TextInputType.multiline, // Optimizes for multi-line text
        onSubmitted: (value) {
          // Called when 'Done' or 'Enter' is pressed on the keyboard
          _addThought();
        },
        decoration: const InputDecoration(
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
    );
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:attempt1/decision_map_2/reflection_pages/reflection5.dart'; // Import the new reflection page

class ThoughtPage2 extends StatefulWidget { // Renamed class to ThoughtPage2
  final String? decisionText;
  final DateTime initialTimestamp;

  const ThoughtPage2({ // Removed 'const' from the constructor
    super.key,
    this.decisionText,
    required this.initialTimestamp,
  });

  @override
  State<ThoughtPage2> createState() => _ThoughtPage2State(); // Renamed State class
}

class _ThoughtPage2State extends State<ThoughtPage2> { // Renamed State class
  final List<String> _thoughts = [];
  final TextEditingController _thoughtController = TextEditingController();
  bool _isAddingThought = false;
  final FocusNode _thoughtFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _thoughtFocusNode.addListener(_handleFocusChange);

    // TODO: Future Database Integration - Load existing thoughts for THIS Decision Map (Map 2)
    // This is where you would load previously saved thoughts specifically for Decision Map 2.
    // Ensure these are stored under a different field/collection than Map 1 thoughts.
    // Example: _loadThoughtsForMap2FromDatabase(widget.decisionText, widget.initialTimestamp);
  }

  void _handleFocusChange() {
    if (!_thoughtFocusNode.hasFocus && _isAddingThought) {
      if (_thoughtController.text.trim().isNotEmpty) {
        _addThought();
      } else {
        setState(() {
          _isAddingThought = false;
        });
      }
    }
  }

  void _addThought() {
    final String newThought = _thoughtController.text.trim();
    if (newThought.isNotEmpty) {
      setState(() {
        _thoughts.add(newThought);
        _thoughtController.clear();
        _isAddingThought = false;
      });
      // TODO: Future Database Integration - Save the new thought to the database for THIS Decision Map (Map 2)
      // This is where you would save 'newThought' along with 'widget.decisionText'
      // and 'widget.initialTimestamp' to your Firestore database, ensuring it's
      // categorized under Decision Map 2's data.
      // Example: _saveThoughtForMap2ToDatabase(newThought, widget.decisionText, widget.initialTimestamp);
    } else {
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
            'Decision Map 2', // Changed app bar title for Map 2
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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Reflection5Page( // Navigates to Reflection5Page
                      initialTimestamp: widget.initialTimestamp,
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
                    'Reflection',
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
                'Next, take a couple of minutes to jot down whatever thoughts that come to mind about the decision around the oval. Be as specific as you can. Work quickly, without self-editing or any judgment.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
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
                      Text(
                        widget.decisionText ?? 'No decision entered.', // Display passed decision
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontSize: 18,
                          fontFamily: 'Karla',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Column(
                children: _thoughts.map((thought) =>
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: _buildSavedThoughtContainer(thought),
                    )
                ).toList(),
              ),

              if (_thoughts.isNotEmpty) const SizedBox(height: 10),
              if (!_isAddingThought)
                _buildAddThoughtButton()
              else
                _buildThoughtInputField(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSavedThoughtContainer(String thoughtText) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      decoration: BoxDecoration(
        color: const Color(0xFFDDDDDD),
        borderRadius: BorderRadius.circular(3),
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

  Widget _buildAddThoughtButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isAddingThought = true;
        });
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _thoughtFocusNode.requestFocus();
        });
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
        decoration: BoxDecoration(
          color: const Color(0xFFDDDDDD),
          borderRadius: BorderRadius.circular(3),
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

  Widget _buildThoughtInputField() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      decoration: BoxDecoration(
        color: const Color(0xFFDDDDDD),
        borderRadius: BorderRadius.circular(3),
      ),
      child: TextField(
        controller: _thoughtController,
        focusNode: _thoughtFocusNode,
        textAlign: TextAlign.start,
        maxLines: null,
        keyboardType: TextInputType.multiline,
        onSubmitted: (value) {
          _addThought();
        },
        decoration: const InputDecoration(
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
    );
  }
}
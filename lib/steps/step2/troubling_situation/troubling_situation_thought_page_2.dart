// lib/steps/step2/troubling_situation/troubling_situation_thought_page_2.dart
import 'package:flutter/material.dart';
import 'package:attempt1/steps/step2/troubling_situation/troubling_situation_reflection_pages/reflection4.dart';
import 'package:attempt1/models/troubling_situation_session.dart';

class TroublingSituationThoughtPage2 extends StatefulWidget {
  final String? decisionText;
  final DateTime initialTimestamp;

  const TroublingSituationThoughtPage2({
    super.key,
    this.decisionText,
    required this.initialTimestamp,
  });

  @override
  State<TroublingSituationThoughtPage2> createState() => _TroublingSituationThoughtPage2State();
}

class _TroublingSituationThoughtPage2State extends State<TroublingSituationThoughtPage2> {
  final List<String> _thoughts = [];
  final TextEditingController _thoughtController = TextEditingController();
  bool _isAddingThought = false;
  final FocusNode _thoughtFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _thoughtFocusNode.addListener(_handleFocusChange);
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
      TroublingSituationSession.instance.thoughts2.add(newThought);

      setState(() {
        _thoughts.add(newThought);
        _thoughtController.clear();
        _isAddingThought = false;
      });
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
    final String baseDecision =
        (widget.decisionText?.trim().isNotEmpty == true)
            ? widget.decisionText!.trim()
            : (TroublingSituationSession.instance.decisionText.isNotEmpty
                ? TroublingSituationSession.instance.decisionText
                : '');

    final String guidance =
        'Next, take a couple of minutes to jot down whatever thoughts come to mind about the troubling situation around the oval. Put one thought per box and be as specific as you can. Work quickly, without self-editing or any judgment. When you're ready to add another thought, tap/click anywhere outside the current box and a new one will appear.';

    final String bubbleLabel = 'Troubling Situation';
    final String textToShow = baseDecision.isNotEmpty
        ? baseDecision
        : 'No troubling situation entered.';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Troubling Situation Map 2'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      drawer: const Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Text(
                  guidance,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 30),
                Center(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDDDDDD),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          bubbleLabel,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontFamily: 'Karla',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          textToShow,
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
                  children: _thoughts
                      .map((thought) => Padding(
                            padding: const EdgeInsets.only(bottom: 10.0),
                            child: _buildSavedThoughtContainer(thought),
                          ))
                      .toList(),
                ),
                if (_thoughts.isNotEmpty) const SizedBox(height: 10),
                if (!_isAddingThought)
                  _buildAddThoughtButton()
                else
                  _buildThoughtInputField(),
                const SizedBox(height: 30),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TroublingSituationReflection4Page(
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
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Reflection', style: TextStyle(color: Colors.white, fontSize: 16)),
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
          FocusScope.of(context).unfocus();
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

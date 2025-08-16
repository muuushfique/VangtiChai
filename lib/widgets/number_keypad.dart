import 'package:flutter/material.dart';

class NumberKeypad extends StatelessWidget {
  final Function(String) onNumberPressed;
  final VoidCallback onClearPressed;
  final int crossAxisCount;

  const NumberKeypad({
    Key? key,
    required this.onNumberPressed,
    required this.onClearPressed,
    this.crossAxisCount = 3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: crossAxisCount,
      crossAxisSpacing:
          crossAxisCount == 4 ? 6 : 10, // Smaller spacing in landscape
      mainAxisSpacing:
          crossAxisCount == 4 ? 6 : 10, // Smaller spacing in landscape
      childAspectRatio:
          crossAxisCount == 4 ? 2.2 : 1.0, // Wider buttons in landscape
      children: _buildButtons(),
    );
  }

  List<Widget> _buildButtons() {
    if (crossAxisCount == 4) {
      // Landscape layout: 4 columns, 3 rows
      return [
        // Row 1: 1 2 3 C
        _buildNumberButton('1'),
        _buildNumberButton('2'),
        _buildNumberButton('3'),
        _buildClearButton(),

        // Row 2: 4 5 6 0
        _buildNumberButton('4'),
        _buildNumberButton('5'),
        _buildNumberButton('6'),
        _buildNumberButton('0'),

        // Row 3: 7 8 9 (empty)
        _buildNumberButton('7'),
        _buildNumberButton('8'),
        _buildNumberButton('9'),
        Container(), // Empty space
      ];
    } else {
      // Portrait layout: 3 columns, 4 rows (original)
      return [
        _buildNumberButton('1'),
        _buildNumberButton('2'),
        _buildNumberButton('3'),
        _buildNumberButton('4'),
        _buildNumberButton('5'),
        _buildNumberButton('6'),
        _buildNumberButton('7'),
        _buildNumberButton('8'),
        _buildNumberButton('9'),
        Container(),
        _buildNumberButton('0'),
        _buildClearButton(),
      ];
    }
  }

  Widget _buildNumberButton(String number) {
    return ElevatedButton(
      onPressed: () => onNumberPressed(number),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue[100],
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6), // Slightly smaller radius
        ),
        padding: EdgeInsets.all(
            crossAxisCount == 4 ? 2 : 8), // Less padding in landscape
      ),
      child: Text(
        number,
        style: TextStyle(
          fontSize: crossAxisCount == 4 ? 18 : 24, // Smaller font for landscape
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildClearButton() {
    return ElevatedButton(
      onPressed: onClearPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red[300],
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6), // Slightly smaller radius
        ),
        padding: EdgeInsets.all(
            crossAxisCount == 4 ? 4 : 8), // Less padding in landscape
      ),
      child: Text(
        'C',
        style: TextStyle(
          fontSize: crossAxisCount == 4 ? 18 : 24, // Smaller font for landscape
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

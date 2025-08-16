import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'widgets/number_keypad.dart';
import 'widgets/change_display_table.dart';
import 'constants/app_dimensions.dart';

void main() {
  runApp(VangtiChaiApp());
}

class VangtiChaiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VangtiChai',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: CalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Main calculator screen that holds the persistent state
class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // State variables moved to this level - they persist across orientation changes
  String displayAmount = '0';
  Map<int, int> changeBreakdown = {};

  // Taka note denominations
  final List<int> denominations = [500, 100, 50, 20, 10, 5, 2, 1];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('VangtiChai'),
        backgroundColor: const Color.fromARGB(255, 248, 80, 38),
        centerTitle: true,
      ),
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            return orientation == Orientation.portrait
                ? _buildPortraitLayout()
                : _buildLandscapeLayout();
          },
        ),
      ),
    );
  }

  // Portrait layout method
  Widget _buildPortraitLayout() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          // Left side - Change display table
          Expanded(
            flex: 1,
            child: ChangeDisplayTable(changeBreakdown: changeBreakdown),
          ),
          SizedBox(width: 16),
          // Right side - Number input and keypad
          Expanded(
            flex: 1,
            child: Column(
              children: [
                // Amount display
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Taka: $displayAmount',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                  ),
                ),
                SizedBox(height: 20),
                // Number keypad
                Expanded(
                  child: NumberKeypad(
                    onNumberPressed: _onNumberPressed,
                    onClearPressed: _onClearPressed,
                    crossAxisCount: 3, // 3 columns for portrait
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Landscape layout method
  Widget _buildLandscapeLayout() {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingSmall),
      child: Column(
        children: [
          // Top row - Amount display (more compact)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(AppDimensions.paddingSmall),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius:
                  BorderRadius.circular(AppDimensions.borderRadiusNormal),
            ),
            child: Text(
              'Taka: $displayAmount',
              style: TextStyle(
                  fontSize: AppDimensions.textSizeLandscapeDisplay,
                  fontWeight: FontWeight.bold), // Reduced from 18
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: AppDimensions.marginTiny), // Reduced from 12
          // Bottom row - Change table and keypad side by side
          Expanded(
            child: Row(
              children: [
                // Left side - Change display table
                Expanded(
                  flex: 2,
                  child: ChangeDisplayTable(changeBreakdown: changeBreakdown),
                ),
                SizedBox(width: 8), // Reduced from 12
                // Right side - Number keypad (4 columns for landscape)
                Expanded(
                  flex: 3,
                  child: NumberKeypad(
                    onNumberPressed: _onNumberPressed,
                    onClearPressed: _onClearPressed,
                    crossAxisCount: 4, // 4 columns for landscape
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // State management methods - these now persist across orientation changes
  void _onNumberPressed(String number) {
    setState(() {
      if (displayAmount == '0') {
        displayAmount = number;
      } else {
        displayAmount += number;
      }
      _calculateChange();
    });
  }

  void _onClearPressed() {
    setState(() {
      displayAmount = '0';
      changeBreakdown.clear();
    });
  }

  void _calculateChange() {
    int amount = int.tryParse(displayAmount) ?? 0;
    if (amount == 0) {
      changeBreakdown.clear();
      return;
    }

    Map<int, int> breakdown = {};
    int remainingAmount = amount;

    for (int denomination in denominations) {
      if (remainingAmount >= denomination) {
        int count = remainingAmount ~/ denomination;
        breakdown[denomination] = count;
        remainingAmount = remainingAmount % denomination;
      }
    }

    changeBreakdown = breakdown;
  }
}

// Remove the separate PortraitLayout and LandscapeLayout classes
// They are no longer needed since we moved everything to CalculatorScreen

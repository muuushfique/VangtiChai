import 'package:flutter/material.dart';

class ChangeDisplayTable extends StatelessWidget {
  final Map<int, int> changeBreakdown;

  const ChangeDisplayTable({
    Key? key,
    required this.changeBreakdown,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(
                isLandscape ? 6 : 12), // Even smaller padding in landscape
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Note',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize:
                          isLandscape ? 12 : 16, // Smaller font in landscape
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Count',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize:
                          isLandscape ? 12 : 16, // Smaller font in landscape
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          // Change breakdown rows
          Expanded(
            child: ListView(
              children: [500, 100, 50, 20, 10, 5, 2, 1].map((denomination) {
                int count = changeBreakdown[denomination] ?? 0;
                return Container(
                  padding: EdgeInsets.symmetric(
                    vertical: isLandscape
                        ? 2
                        : 8, // Much smaller vertical padding in landscape
                    horizontal: isLandscape ? 6 : 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.grey[300]!),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '৳$denomination',
                          style: TextStyle(
                              fontSize: isLandscape
                                  ? 10
                                  : 14), // Much smaller font in landscape
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          count.toString(),
                          style: TextStyle(
                            fontSize: isLandscape
                                ? 10
                                : 14, // Much smaller font in landscape
                            fontWeight:
                                count > 0 ? FontWeight.bold : FontWeight.normal,
                            color: count > 0
                                ? Colors.green[700]
                                : Colors.grey[600],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

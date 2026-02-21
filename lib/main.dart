import 'package:flutter/material.dart';

void main() {
  runApp(const VangtiChaiApp());
}

class VangtiChaiApp extends StatelessWidget {
  const VangtiChaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VangtiChai',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E7D32)),
        useMaterial3: true,
      ),
      home: const VangtiChaiHome(),
    );
  }
}

class VangtiChaiHome extends StatefulWidget {
  const VangtiChaiHome({super.key});

  @override
  State<VangtiChaiHome> createState() => _VangtiChaiHomeState();
}

class _VangtiChaiHomeState extends State<VangtiChaiHome> {
  int _amount = 0;

  static const List<int> _denominations = [500, 100, 50, 20, 10, 5, 2, 1];

  Map<int, int> _calculateChange() {
    final Map<int, int> change = {};
    int remaining = _amount;
    for (final int note in _denominations) {
      change[note] = remaining ~/ note;
      remaining = remaining % note;
    }
    return change;
  }

  void _onDigitPressed(int digit) {
    setState(() {
      if (_amount < 1000000000) {
        _amount = _amount * 10 + digit;
      }
    });
  }

  void _onClearPressed() {
    setState(() {
      _amount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VangtiChai', style: TextStyle(fontSize: 16)),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        toolbarHeight: 40,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          if (orientation == Orientation.portrait) {
            return _buildPortraitLayout();
          } else {
            return _buildLandscapeLayout();
          }
        },
      ),
    );
  }

  // ──────────────────────────────────────────
  // Portrait Layout
  // ──────────────────────────────────────────
  Widget _buildPortraitLayout() {
    final change = _calculateChange();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          _buildAmountDisplay(),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 80, child: _buildChangeListPortrait(change)),
                const SizedBox(width: 12),
                Expanded(child: _buildKeypadPortrait()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────
  // Landscape Layout
  // ──────────────────────────────────────────
  Widget _buildLandscapeLayout() {
    final change = _calculateChange();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          // Taka amount display
          _buildAmountDisplay(),
          const SizedBox(height: 8),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _buildChangeListLandscape(change)),
                const SizedBox(width: 12),
                Expanded(flex: 4, child: _buildKeypadLandscape()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────
  // Amount Display
  // ──────────────────────────────────────────
  Widget _buildAmountDisplay() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        'Taka: $_amount',
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        textAlign: TextAlign.center,
      ),
    );
  }

  // ──────────────────────────────────────────
  // Change List - Portrait (single column)
  // ──────────────────────────────────────────
  Widget _buildChangeListPortrait(Map<int, int> change) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _denominations.map((note) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Text(
            '$note: ${change[note]}',
            style: const TextStyle(fontSize: 16),
          ),
        );
      }).toList(),
    );
  }

  // ──────────────────────────────────────────
  // Change List - Landscape (two columns)
  // ──────────────────────────────────────────
  Widget _buildChangeListLandscape(Map<int, int> change) {
    final leftColumn = _denominations.sublist(0, 4);
    final rightColumn = _denominations.sublist(4, 8);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: leftColumn.map((note) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  '$note: ${change[note]}',
                  style: const TextStyle(fontSize: 16),
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: rightColumn.map((note) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  '$note: ${change[note]}',
                  style: const TextStyle(fontSize: 16),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildKeypadPortrait() {
    final List<List<dynamic>> rows = [
      [1, 2, 3],
      [4, 5, 6],
      [7, 8, 9],
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...rows.map((row) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: row.map((key) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: _buildKeyButton(
                      '$key',
                      () => _onDigitPressed(key as int),
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        }),
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: _buildKeyButton('0', () => _onDigitPressed(0)),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: _buildKeyButton('CLEAR', _onClearPressed),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKeypadLandscape() {
    final List<List<dynamic>> rows = [
      [1, 2, 3, 4],
      [5, 6, 7, 8],
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...rows.map((row) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: row.map((key) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: _buildKeyButton(
                      '$key',
                      () => _onDigitPressed(key as int),
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        }),
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: _buildKeyButton('9', () => _onDigitPressed(9)),
                ),
              ),
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: _buildKeyButton('0', () => _onDigitPressed(0)),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: _buildKeyButton('CLEAR', _onClearPressed),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ──────────────────────────────────────────
  // Single Key Button
  // ──────────────────────────────────────────
  Widget _buildKeyButton(String label, VoidCallback onPressed) {
    return SizedBox(
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF616161),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          padding: EdgeInsets.zero,
          elevation: 1,
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../main.dart';
import 'add_expense_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String studentEmail;

  const DashboardScreen({super.key, required this.studentEmail});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  double _allowance = 2500.0;
  String _selectedFilter = 'All';

  final List<Expense> _expenses = [
    Expense(
      id: '1',
      title: 'Canteen Lunch',
      amount: 120.0,
      category: 'Food',
      date: DateTime.now(),
    ),
    Expense(
      id: '2',
      title: 'Jeepney & LRT Fare',
      amount: 85.0,
      category: 'Transport',
      date: DateTime.now(),
    ),
    Expense(
      id: '3',
      title: 'Photocopy & Handouts',
      amount: 45.0,
      category: 'School',
      date: DateTime.now(),
    ),
  ];

  double get _totalSpent =>
      _expenses.fold(0.0, (sum, item) => sum + item.amount);

  double get _remainingBalance => _allowance - _totalSpent;

  List<Expense> get _filteredExpenses {
    if (_selectedFilter == 'All') return _expenses;
    return _expenses.where((e) => e.category == _selectedFilter).toList();
  }

  Future<void> _openAddExpense() async {
    final Expense? newExpense = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddExpenseScreen(
          remainingBalance: _remainingBalance,
        ),
      ),
    );

    if (newExpense != null) {
      setState(() {
        _expenses.insert(0, newExpense);
      });
    }
  }

  Future<void> _openProfile() async {
    final double? updatedAllowance = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileScreen(
          studentEmail: widget.studentEmail,
          currentAllowance: _allowance,
        ),
      ),
    );

    if (updatedAllowance != null) {
      setState(() {
        _allowance = updatedAllowance;
      });
    }
  }

  void _deleteExpense(String id) {
    setState(() {
      _expenses.removeWhere((item) => item.id == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Expense removed')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['All', 'Food', 'Transport', 'School', 'Personal'];

    return Scaffold(
      backgroundColor: NTCBudgetApp.paperWhite,
      appBar: AppBar(
        title: const Text(
          'NTC Allowance Tracker',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Profile & Settings',
            onPressed: _openProfile,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Notebook lines background pattern
          CustomPaint(
            size: Size.infinite,
            painter: _NotebookLinePainter(),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                children: [
                  // Top Summary Card — Paper style
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: NTCBudgetApp.paperBorder, width: 1.5),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sectionHeading('Remaining Balance'),
                        const SizedBox(height: 6),
                        moneyText(_remainingBalance, fontSize: 34),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _summaryStat('Weekly Allowance', _allowance),
                            _summaryStat('Total Spent', _totalSpent),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Category Filter Chips — label-style chips
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final cat = categories[index];
                        final isSelected = _selectedFilter == cat;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(
                              cat,
                              style: TextStyle(
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                color: isSelected ? NTCBudgetApp.paperWhite : NTCBudgetApp.inkCharcoal,
                              ),
                            ),
                            selected: isSelected,
                            selectedColor: NTCBudgetApp.inkForestGreen,
                            backgroundColor: Colors.white,
                            labelPadding: const EdgeInsets.symmetric(horizontal: 12),
                            onSelected: (_) {
                              setState(() {
                                _selectedFilter = cat;
                              });
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                              side: BorderSide(
                                color: isSelected ? NTCBudgetApp.inkForestGreen : NTCBudgetApp.paperBorder,
                                width: 1.5,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Expense List Section — paper cards
                  Expanded(
                    child: _filteredExpenses.isEmpty
                        ? Center(
                            child: Text(
                              'No expenses in this category yet.',
                              style: TextStyle(
                                color: NTCBudgetApp.paperWhite.withOpacity(0.5),
                                fontSize: 14,
                              ),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: _filteredExpenses.length,
                            itemBuilder: (context, index) {
                              final item = _filteredExpenses[index];
                              return Card(
                                margin: const EdgeInsets.only(bottom: 10),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: _categoryColor(item.category),
                                    child: const Icon(
                                      Icons.receipt_long,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                  title: Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: Text(
                                    item.category,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '-₱${item.amount.toStringAsFixed(2)}',
                                        style: const TextStyle(
                                          color: Colors.redAccent,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(
                                          Icons.delete_outline,
                                          color: Color(0xFF9CA3AF),
                                        ),
                                        onPressed: () => _deleteExpense(item.id),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: NTCBudgetApp.inkBurntOrange,
        foregroundColor: NTCBudgetApp.paperWhite,
        onPressed: _openAddExpense,
        icon: const Icon(Icons.add),
        label: const Text(
          'Add Expense',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Color _categoryColor(String category) {
    switch (category) {
      case 'Food':
        return NTCBudgetApp.inkForestGreen;
      case 'Transport':
        return NTCBudgetApp.inkSlateBlue;
      case 'School':
        return NTCBudgetApp.inkCharcoal;
      case 'Personal':
        return NTCBudgetApp.inkBurntOrange;
      default:
        return NTCBudgetApp.inkCharcoal;
    }
  }

  Widget _summaryStat(String label, double value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 2),
        moneyText(value, fontSize: 14),
      ],
    );
  }
}

/// Draws faint horizontal notebook lines across the screen
class _NotebookLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = NTCBudgetApp.lineGray.withOpacity(0.3)
      ..strokeWidth = 0.5;

    const lineHeight = 20.0;
    var y = lineHeight;

    while (y < size.height) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
      y += lineHeight;
    }

    // Left margin line (like a notebook)
    final marginPaint = Paint()
      ..color = NTCBudgetApp.lineGray.withOpacity(0.4)
      ..strokeWidth = 0.8;
    canvas.drawLine(Offset(40, 0), Offset(40, size.height), marginPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
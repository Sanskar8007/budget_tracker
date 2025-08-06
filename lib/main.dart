import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(BudgetTrackerApp());
}

class BudgetTrackerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Budget Tracker',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.tealAccent,
        scaffoldBackgroundColor: Color(0xFF121212),
        cardColor: Color(0xFF1E1E1E),
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Colors.white70),
          bodyMedium: TextStyle(color: Colors.white70),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF1E1E1E),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          labelStyle: TextStyle(color: Colors.white70),
        ),
      ),
      home: BudgetHomePage(),
    );
  }
}

class BudgetHomePage extends StatefulWidget {
  @override
  _BudgetHomePageState createState() => _BudgetHomePageState();
}

class _BudgetHomePageState extends State<BudgetHomePage> {
  final List<Map<String, dynamic>> _expenses = [];
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  String _selectedCategory = 'Food';
  final List<String> _categories = ['Food', 'Transport', 'Entertainment', 'Utilities', 'Other'];

  void _addExpense() {
    final name = _nameController.text;
    final amount = double.tryParse(_amountController.text);

    if (name.isEmpty || amount == null || amount <= 0) return;

    setState(() {
      _expenses.add({'name': name, 'amount': amount, 'category': _selectedCategory});
    });

    _nameController.clear();
    _amountController.clear();
    Navigator.of(context).pop();
  }

  void _showAddExpenseModal() {
    showModalBottomSheet(
      backgroundColor: Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      context: context,
      builder: (_) => Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Expense Name'),
            ),
            SizedBox(height: 12),
            TextField(
              controller: _amountController,
              decoration: InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              dropdownColor: Color(0xFF2C2C2C),
              decoration: InputDecoration(labelText: 'Category'),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedCategory = newValue!;
                });
              },
              items: _categories.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _addExpense,
              icon: Icon(Icons.check),
              label: Text('Add Expense'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.tealAccent,
                foregroundColor: Colors.black,
                minimumSize: Size(double.infinity, 50),
              ),
            )
          ],
        ),
      ),
    );
  }

  double get _totalSpent =>
      _expenses.fold(0.0, (sum, item) => sum + item['amount']);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('💸 Budget Tracker'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.tealAccent, Colors.green.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Text(
              'Total Spent: ₹${_totalSpent.toStringAsFixed(2)}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          Expanded(
            child: _expenses.isEmpty
                ? Center(
              child: Text('No expenses yet.',
                  style: TextStyle(color: Colors.white54)),
            )
                : ListView.builder(
              itemCount: _expenses.length,
              itemBuilder: (ctx, i) => Card(
                margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                color: Theme.of(context).cardColor,
                child: ListTile(
                  leading: Icon(Icons.money, color: Colors.tealAccent),
                  title: Text(_expenses[i]['name'],
                      style: TextStyle(color: Colors.white)),
                  subtitle: Text('Category: ${_expenses[i]['category']}',
                      style: TextStyle(color: Colors.white54)),
                  trailing: Text('₹${_expenses[i]['amount'].toStringAsFixed(2)}',
                      style: TextStyle(color: Colors.tealAccent)),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddExpenseModal,
        backgroundColor: Colors.tealAccent,
        child: Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/transaction_viewmodel.dart';
import 'add_transaction_screen.dart';
import 'transaction_list_screen.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<TransactionViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Expense Tracker")),
      body: Column(
        children: [
          Card(
            child: Column(
              children: [
                Text("Balance: ${vm.balance}"),
                Text("Income: ${vm.totalIncome}"),
                Text("Expense: ${vm.totalExpense}"),
              ],
            ),
          ),
          Expanded(child: TransactionListScreen()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => AddTransactionScreen()));
        },
      ),
    );
  }
}

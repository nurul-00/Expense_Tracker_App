import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/transaction_viewmodel.dart';
import '../models/transaction_model.dart';
import 'dart:math';

class AddTransactionScreen extends StatefulWidget {
  @override
  _AddTransactionScreenState createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  String type = 'income';

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<TransactionViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Add Transaction")),
      body: Column(
        children: [
          TextField(controller: titleController, decoration: InputDecoration(labelText: "Title")),
          TextField(controller: amountController, decoration: InputDecoration(labelText: "Amount")),

          DropdownButton<String>(
            value: type,
            items: [
              DropdownMenuItem(value: 'income', child: Text("Income")),
              DropdownMenuItem(value: 'expense', child: Text("Expense")),
            ],
            onChanged: (value) {
              setState(() {
                type = value!;
              });
            },
          ),

          ElevatedButton(
            onPressed: () {
              vm.addTransaction(TransactionModel(
                id: Random().nextDouble().toString(),
                title: titleController.text,
                amount: double.parse(amountController.text),
                date: DateTime.now(),
                type: type,
              ));
              Navigator.pop(context);
            },
            child: Text("Add"),
          )
        ],
      ),
    );
  }
}

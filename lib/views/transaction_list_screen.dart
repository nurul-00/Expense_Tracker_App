import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/transaction_viewmodel.dart';

class TransactionListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<TransactionViewModel>(context);

    return ListView.builder(
      itemCount: vm.transactions.length,
      itemBuilder: (context, index) {
        final t = vm.transactions[index];

        return ListTile(
          title: Text(t.title),
          subtitle: Text(t.amount.toString()),
          trailing: IconButton(
            icon: Icon(Icons.delete),
            onPressed: () {
              vm.deleteTransaction(t.id);
            },
          ),
        );
      },
    );
  }
}

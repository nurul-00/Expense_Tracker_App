import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction_model.dart';

class TransactionViewModel extends ChangeNotifier {
  List<TransactionModel> _transactions = [];

  List<TransactionModel> get transactions => _transactions;

  double get totalIncome =>
      _transactions.where((t) => t.type == 'income')
      .fold(0, (sum, t) => sum + t.amount);

  double get totalExpense =>
      _transactions.where((t) => t.type == 'expense')
      .fold(0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpense;

  void addTransaction(TransactionModel transaction) {
    _transactions.add(transaction);
    saveData();
    notifyListeners();
  }

  void deleteTransaction(String id) {
    _transactions.removeWhere((t) => t.id == id);
    saveData();
    notifyListeners();
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> data =
        _transactions.map((t) => jsonEncode(t.toJson())).toList();
    prefs.setStringList('transactions', data);
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? data = prefs.getStringList('transactions');

    if (data != null) {
      _transactions =
          data.map((e) => TransactionModel.fromJson(jsonDecode(e))).toList();
      notifyListeners();
    }
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/home/data/data_source/expense_data_source.dart';
import 'package:walletapp/features/home/data/models/Expense.dart';

class ExpenseDataSourceImpl implements ExpenseDataSource {
  @override
  Future<List<Expense>> getUserExpenses() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw const AppException('يجب تسجيل الدخول أولاً');
    }

    final snapshot = await FirebaseFirestore.instance
        .collection(Expense.tableName)
        .where('userId', isEqualTo: user.uid)
        .get();

    final expenses = snapshot.docs
        .map((doc) => Expense.fromMap({...doc.data(), 'id': doc.id}))
        .toList();

    expenses.sort((a, b) => b.date.compareTo(a.date));

    return expenses;
  }
}

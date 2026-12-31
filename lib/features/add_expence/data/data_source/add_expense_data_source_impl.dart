import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/add_expence/data/data_source/add_expense_data_source.dart';
import 'package:walletapp/features/home/data/models/Expense.dart';

class AddExpenseDataSourceImpl implements AddExpenseDataSource {
  @override
  Future<bool> addExpense({required Expense expense}) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw const AppException('User not found');
    }

    final docRef = FirebaseFirestore.instance
        .collection(Expense.tableName)
        .doc();

    final data = expense.toMap()
      ..['id'] = docRef.id
      ..['userId'] = user.uid
      ..['createdAt'] = FieldValue.serverTimestamp()
      ..['updatedAt'] = FieldValue.serverTimestamp();

    await docRef.set(data);

    return true;
  }
}

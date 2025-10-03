import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moneyexpenseapp/data/db_helper.dart';
import 'package:moneyexpenseapp/data/remote/transaction_local_data_source.dart';
import 'package:moneyexpenseapp/domain/repository_impl/transaction_repo_impl.dart';
import 'package:moneyexpenseapp/presentation/bloc/transaction_bloc.dart';
import 'package:moneyexpenseapp/presentation/bloc/transaction_event.dart';
import 'package:moneyexpenseapp/presentation/ui/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dbHelper = DatabaseHelper.instance;
  final localDataSource = TransactionLocalDataSourceImpl(dbHelper: dbHelper);
  final repository = TransactionRepositoryImpl(
    localDataSource: localDataSource,
  );
  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  MyApp({super.key, required this.repository});
  final TransactionRepositoryImpl repository;
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repository,
      child: BlocProvider(
        create:
            (_) =>
                TransactionBloc(repository: repository)
                  ..add(LoadTransactions()),
        child: MaterialApp(
          title: 'Money Expanse',
          theme: ThemeData(primarySwatch: Colors.teal),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}

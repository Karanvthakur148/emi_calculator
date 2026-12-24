import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'domain/usecases/calculate_emi.dart';
import 'presentation/bloc/emi_bloc.dart';
import 'presentation/pages/emi_page.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EMI Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF4F46E5),
        scaffoldBackgroundColor: const Color(0xFFF4F5FF),
      ),
      home: BlocProvider(
        // Manual DI keeps the sample small; swap for get_it if the app grows.
        // Sensible defaults so the screen opens with a result already visible.
        create: (_) => EmiBloc(const CalculateEmi())
          ..add(const AmountChanged('1000000'))
          ..add(const RateChanged('9'))
          ..add(const TenureChanged('5')),
        child: SafeArea(
          top: false,
            child: const EmiPage()),
      ),
    );
  }
}

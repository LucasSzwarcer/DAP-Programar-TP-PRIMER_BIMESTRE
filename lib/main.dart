import 'package:flutter/material.dart';
import 'package:tp_primer_bimestre_dap_szwarcer_5lc/core/router/app.router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
    );
  }
}
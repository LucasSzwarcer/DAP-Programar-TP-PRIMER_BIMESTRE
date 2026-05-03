import 'package:go_router/go_router.dart';
import 'package:tp_primer_bimestre_dap_szwarcer_5lc/screens/login.screen.dart';
import 'package:tp_primer_bimestre_dap_szwarcer_5lc/screens/welcome.screen.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
  ],
);





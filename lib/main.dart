import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/services/local_storage.dart';
import 'core/theme/app_theme.dart';
import 'core/navigation/app_router.dart';
import 'features/challenge/providers/challenge_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final localStorage = LocalStorage();
  await localStorage.init();

  final challengeProvider = ChallengeProvider(localStorage: localStorage);
  await challengeProvider.loadProfile();

  runApp(MyApp(challengeProvider: challengeProvider));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.challengeProvider});

  final ChallengeProvider challengeProvider;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: challengeProvider,
      child: MaterialApp.router(
        title: 'Mobile Design',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: AppRouter.router,
      ),
    );
  }
}

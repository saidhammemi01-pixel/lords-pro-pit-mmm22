import 'package:material_ui/material_ui.dart';

import 'core/app_state.dart';
import 'core/app_theme.dart';
import 'screens/home_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  await appState.load();
  runApp(LordsProApp(state: appState));
}

class LordsProApp extends StatelessWidget {
  const LordsProApp({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Lords pro Pit Mmm22',
          theme: AppTheme.buildDarkTheme(),
          builder: (context, child) {
            return Directionality(
              textDirection: state.textDirection,
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: HomeShell(state: state),
        );
      },
    );
  }
}

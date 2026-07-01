import 'package:ax_potential/view_models/routes_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: const String.fromEnvironment('SUPABASE_URL'),
    anonKey: const String.fromEnvironment('SUPABASE_ANON_KEY'),
  );
  
  runApp(const ProviderScope(child: Main()));

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
  ));
}

class Main extends ConsumerWidget {
  const Main({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    return ScreenUtilInit(
      builder: (context, child) {
        return MaterialApp.router(
          routerConfig: RoutesViewModel.router,
          theme: ThemeData(
            scaffoldBackgroundColor: const Color(0xFF1C1D22),
            textTheme:
                GoogleFonts.almaraiTextTheme(Theme.of(context).textTheme),
            appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF1C1D22)),
          ),
          debugShowCheckedModeBanner: false,
        );
      },
      designSize: const Size(375, 811),
      splitScreenMode: true,
      minTextAdapt: true,
    );
  }
}

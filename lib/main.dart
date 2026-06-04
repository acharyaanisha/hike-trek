import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'config/graphql_service.dart';
import 'constants/app_themes.dart';
import 'utils/app_localizations.dart';
import 'bloc/theme/theme_bloc.dart';
import 'bloc/language/language_bloc.dart';
import 'bloc/auth/auth_bloc.dart';
import 'bloc/place/place_bloc.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/admin/admin_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GraphQLService.initHive();

  runApp(const HikeAndTrekApp());
}

class HikeAndTrekApp extends StatelessWidget {
  const HikeAndTrekApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeBloc()),
        BlocProvider(create: (_) => LanguageBloc()),
        BlocProvider(create: (_) => AuthBloc()),
        BlocProvider(create: (_) => PlaceBloc()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return BlocBuilder<LanguageBloc, LanguageState>(
            builder: (context, languageState) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: AppLocalizations.t(context, 'appTitle'),
                theme: AppThemes.lightTheme,
                darkTheme: AppThemes.darkTheme,
                themeMode: themeState.isDarkMode
                    ? ThemeMode.dark
                    : ThemeMode.light,
                locale: languageState.locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: [
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                initialRoute: '/splash',
                routes: {
                  '/splash': (_) => const SplashScreen(),
                  '/login': (_) => const LoginScreen(),
                  '/home': (_) => const HomeScreen(),
                  '/profile': (_) => const ProfileScreen(),
                  '/admin': (_) => const AdminScreen(),
                },
              );
            },
          );
        },
      ),
    );
  }
}

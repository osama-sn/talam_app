import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:talam_app/core/theme/app_theme.dart';
import 'package:talam_app/core/theme/controller/theme_cubit.dart';
import 'package:talam_app/core/theme/controller/theme_stete.dart';
import 'package:talam_app/injection/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await di.init();

  runApp(
    EasyLocalization(
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => di.sl<ThemeCubit>())],
      child: ScreenUtilInit(
        designSize: Size(375, 812),

        builder: (context, child) {
          return BlocBuilder<ThemeCubit, ThemeStete>(
            builder: (context, state) {
              return MaterialApp(
                title: 'Flutter Demo',
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                themeMode: state.themeMode,
                home: MyHomePage(title: "app_bar_title"),
              );
            },
          );
        },
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(

        title: Text(widget.title.tr()),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {
              if (context.locale.languageCode == "en") {
                context.setLocale(const Locale('ar'));
              } else {
                context.setLocale(const Locale("en"));
              }
            },
          ),
          IconButton(
            onPressed: () => context.read<ThemeCubit>().toggleTheme(),
            icon: Icon(
              theme.brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:MainAxisAlignment.center,
          children: [
            Text("app_name".tr(), style: theme.textTheme.displayMedium),
          ],
        ),
      ),
    );
  }
}

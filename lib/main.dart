import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:krp/features/sign_up/view/view.dart';
import 'package:krp/features/sign_up/view_model/initial_params.dart';

import '/config/theme/theme_data.dart';
import '/core/constants/global.dart';
import '/core/show/checker_navigator_observer.dart';
import '/data/datasources/theme/theme_data_source.dart';
import '/injection_container.dart' as di;
import '/injection_container.dart';

Future<void> main() async {
  //  setCustomSystemUIOverlayStyle();
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await di.init();
  runApp(
    DevicePreview(
      enabled: false,
      builder: (context) {
        return const MyApp();
      },
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => ScreenUtilInit(
    designSize: const Size(430, 932),
    minTextAdapt: true,
    splitScreenMode: true,
    builder: (_, child) => BlocBuilder(
      bloc: getIt<ThemeDataSources>(),
      builder: (context, state) {
        state as bool;
        return MaterialApp(
          // useInheritedMediaQuery: true,
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,
          navigatorKey: GlobalConstants.navigatorKey,
          scaffoldMessengerKey: GlobalConstants.scaffoldMessengerKey,
          navigatorObservers: [CheckerNavigatorObserver()],
          debugShowCheckedModeBanner: false,
          theme: state ? darkTheme : lightTheme,
          // scaffoldMessengerKey: scaffoldMessengerKey,
          // home: HomePage(cubit: getIt(param1: const HomeInitialParams()))
          home: SignUpView(
            viewModel: getIt(param1: const SignUpInitialParams()),
          ),
        );
      },
    ),
  );
}

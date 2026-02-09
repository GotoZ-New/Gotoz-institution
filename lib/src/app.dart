import 'package:flutter/material.dart';
import 'package:locus_school/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/provider/nanny/nanny_qr_scanner_provider.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import 'config/theme.dart';
import 'provider/attendance/manual_scan_provider.dart';
import 'provider/attendance/qr_scan_provider.dart';
import 'provider/attendance/teacher_scan_provider.dart';
import 'provider/auth/login_provider.dart';
import 'provider/auth/profile_provider.dart';
import 'provider/auth/select_institution_provider.dart';
import 'provider/bus_status_provider.dart';
import 'provider/common/bottom_provider.dart';
import 'provider/common/locale_provider.dart';
import 'provider/home_provider.dart';
import 'provider/nanny/nanny_provider.dart';
import 'provider/nanny/track_provider.dart';
import 'provider/notification.dart';
import 'provider/search_provider.dart';
import 'provider/teacher_provider/teacher_main_provider.dart';
import 'provider/teacher_provider/teacher_qr_scan_provider.dart';
import 'provider/track/nanny_track_provider.dart';
import 'provider/track/track_service_provider.dart';
import 'screens/common_screen/splash_screen/splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //  InternetConnectivityProvider internetConnectivityProvider =
    //     Provider.of<InternetConnectivityProvider>(context, listen: true);
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (BuildContext context) => NannyProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => NannyQrScanProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => NannyTrackProvider(),
        ),
        StreamProvider<InternetConnectionStatus>(
          initialData: InternetConnectionStatus.connected,
          create: (_) {
            return InternetConnectionChecker.instance.onStatusChange;
          },
        ),

        // ChangeNotifierProvider(
        //   create: (BuildContext context) => InternetConnectivityProvider(),
        // ),
        ChangeNotifierProvider(
          create: (BuildContext context) => TeacherMainProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => NotificationProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => QRScanProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => ManualScanProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => LocaleProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => LoginProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => SearchProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => BottomProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => HomeProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => TrackProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => SelectInstitutionProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => TrackServiceProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => TeacherQRScanProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => BusStatusProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => ProfileProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => TeacherScanProvider(),
        ),
      ],
      builder: (context, child) {
        final provider = Provider.of<LocaleProvider>(context);
        // ignore: unused_local_variable
        final loginProvider = Provider.of<LoginProvider>(context);

        return OverlaySupport(
            child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: Themes().lightTheme(context),
          title: "GOTOZ",
          locale: provider.locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: L10n.all,
          home: const SplashScreen(),
        ));
      },
    );
  }
}

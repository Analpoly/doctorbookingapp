// import 'package:doctorbookingapp/views/doctor_list_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'providers/auth_provider.dart';
// import 'providers/doctors_provider.dart';
// import 'providers/appointments_provider.dart';
// import 'services/local_storage_service.dart';
// import 'services/notification_service.dart';
// import 'views/login_screen.dart';
// import 'views/doctor_detail_screen.dart';
// import 'views/booking_screen.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await LocalStorageService.init();
//   await NotificationService.init();
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => AuthProvider()..loadFromPrefs()),
//         ChangeNotifierProvider(create: (_) => DoctorsProvider()),
//         ChangeNotifierProvider(create: (_) => AppointmentsProvider()),
//       ],
//       child: MaterialApp(debugShowCheckedModeBanner: false,
//         title: 'Doctor Appointment',
//         theme: ThemeData(primarySwatch: Colors.indigo),
//         initialRoute: LoginScreen.routeName,
//         routes: {
//           LoginScreen.routeName: (_) => const LoginScreen(),
//           DoctorsListScreen.routeName: (_) => const DoctorsListScreen(),
//           DoctorDetailScreen.routeName: (_) => const DoctorDetailScreen(),
//           BookingScreen.routeName: (_) => const BookingScreen(),
//           // AppointmentsScreen.routeName: (_) => const AppointmentsScreen(),
//         },
//       ),
//     );
//   }
// }
import 'package:doctorbookingapp/views/doctor_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/doctors_provider.dart';
import 'providers/appointments_provider.dart';
import 'services/local_storage_service.dart';
import 'services/notification_service.dart';
import 'views/login_screen.dart';
import 'views/doctor_detail_screen.dart';
import 'views/booking_screen.dart';
import 'views/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageService.init();
  await NotificationService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => DoctorsProvider()),
        ChangeNotifierProvider(create: (_) => AppointmentsProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Doctor Appointment',
        theme: ThemeData(primarySwatch: Colors.indigo),
        initialRoute: SplashScreen.routeName, // ✅ Splash first
        routes: {
          SplashScreen.routeName: (_) => const SplashScreen(),
          LoginScreen.routeName: (_) => const LoginScreen(),
          DoctorsListScreen.routeName: (_) => const DoctorsListScreen(),
          DoctorDetailScreen.routeName: (_) => const DoctorDetailScreen(),
          BookingScreen.routeName: (_) => const BookingScreen(),
        },
      ),
    );
  }
}

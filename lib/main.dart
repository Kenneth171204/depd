import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_fonts/google_fonts.dart'; // Import package Google Fonts
import 'package:depd_mvvm_afl3/shared/style.dart';
import 'package:depd_mvvm_afl3/view/pages/pages.dart';
import 'package:depd_mvvm_afl3/viewmodel/home_viewmodel.dart';

Future<void> main() async {
  // Memastikan binding Flutter sudah diinisialisasi sebelum menjalankan aplikasi
  WidgetsFlutterBinding.ensureInitialized();
  // Memuat file .env sebelum diakses widget
  await dotenv.load(fileName: ".env");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter x RajaOngkir API',
        theme: ThemeData(
          // Implementasi Google Fonts (Poppins) secara global untuk TextTheme
          textTheme: GoogleFonts.poppinsTextTheme(
            Theme.of(context).textTheme,
          ).apply(
            bodyColor: Style.black, 
            displayColor: Style.black
          ),
          primaryColor: Style.blue800,
          scaffoldBackgroundColor: Style.grey50,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all<Color>(Style.blue800),
              foregroundColor: WidgetStateProperty.all<Color>(Style.white),
              padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
                const EdgeInsets.all(16),
              ),
              textStyle: WidgetStateProperty.all<TextStyle>(
                GoogleFonts.poppins(), // Pastikan tombol juga pakai Poppins
              ),
            ),
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: Style.blue800,
              textStyle: GoogleFonts.poppins(),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            labelStyle: TextStyle(color: Style.grey500),
            floatingLabelStyle: TextStyle(color: Style.blue800),
            hintStyle: TextStyle(color: Style.grey500),
            iconColor: Style.grey500,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Style.grey500),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Style.blue800, width: 2),
            ),
          ),
          useMaterial3: true,
        ),
        // Arahkan ke MainNavigation sebagai root widget (halaman utama dengan Bottom Nav)
        home: const MainNavigation(), 
      ),
    );
  }
}
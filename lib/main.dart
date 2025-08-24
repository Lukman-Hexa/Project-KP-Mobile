import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'pages/home_page.dart';
import 'pages/laporan_list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dinas Lingkungan Hidup',
      theme: ThemeData(
        primaryColor: const Color(0xFF00796b),
        scaffoldBackgroundColor: const Color(0xFFf0f2f5),
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF00796b),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        colorScheme: ColorScheme.fromSwatch()
            .copyWith(secondary: const Color(0xFF25D366)),
      ),
      home: const PublicLayout(),
    );
  }
}

class PublicLayout extends StatefulWidget {
  const PublicLayout({Key? key}) : super(key: key);

  @override
  _PublicLayoutState createState() => _PublicLayoutState();
}

class _PublicLayoutState extends State<PublicLayout> {
  int _selectedIndex = 0;
  static const List<Widget> _widgetOptions = <Widget>[
    HomePage(),
    LaporanListPage(),
  ];

  void _onItemTapped(int index) {
    // Tombol "Beranda" memiliki index 0.
    // Tombol "Hubungi" memiliki index 1.
    // Tombol "Lapor" memiliki index 2.
    if (index == 1) { // Jika tombol "Hubungi" ditekan
      _launchWhatsApp();
    } else if (index == 2) { // Jika tombol "Lapor" ditekan, arahkan ke index 1 pada _widgetOptions
      setState(() {
        _selectedIndex = 1;
      });
    } else { // Jika tombol "Beranda" ditekan, arahkan ke index 0
      setState(() {
        _selectedIndex = 0;
      });
    }
  }

  void _launchWhatsApp() async {
    const url = 'https://wa.me/6283126157245';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 40),
            const SizedBox(width: 10),
            const Text('Dinas Lingkungan Hidup', style: TextStyle(color: Colors.white)),
          ],
        ),
        centerTitle: true,
      ),
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone),
            label: 'Hubungi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.file_copy),
            label: 'Lapor',
          ),
        ],
        currentIndex: _selectedIndex == 1 ? 2 : 0, // Mengatur `currentIndex` dengan benar.
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        backgroundColor: const Color(0xFF00796b),
        onTap: _onItemTapped,
      ),
    );
  }
}
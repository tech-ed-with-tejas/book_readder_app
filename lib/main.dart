import 'package:flutter/material.dart';
import 'package:reader_traceker/pages/detail_screen.dart';

import 'package:reader_traceker/pages/favorites_screen.dart';
import 'package:reader_traceker/pages/home_screen.dart' show HomeScreen;
import 'package:reader_traceker/pages/saved_screen.dart' show SavedScreen;
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reader Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 234, 165, 60)),
      ),
      initialRoute: "/",
      routes: {
        "/home":((context) => HomeScreen()),
        "/saved":((context) => SavedScreen()),
        "/favorites":((context) => FavoritesScreen()),
        "/details":((context) => BookDetailsScreen()),
      },
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});



  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _currentIndex= 0;

  
  final List<Widget>  _screens =[
    const HomeScreen(),
    const SavedScreen(),
    const FavoritesScreen(),

  ];

  

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("A reader"),
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar:BottomNavigationBar(
        currentIndex:_currentIndex,

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        items: <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.save), label: "Saved"),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorates"),
      ],
      selectedItemColor: Theme.of(context).colorScheme.onPrimary,
      unselectedItemColor: Theme.of(context).colorScheme.onSurfaceVariant,
      onTap: (value) => {
        setState(() {
          _currentIndex=value;
        })


      },)



      );


  }
}

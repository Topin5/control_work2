import 'package:control_work2/album/album.dart';
import 'package:control_work2/lenta/lenta.dart';
import 'package:control_work2/participants/participants.dart';
import 'package:control_work2/party/party.dart';
import 'package:control_work2/ture/ture.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(
        
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;

  List<Widget> screens = [
    Lenta(),
    Participants(),
    Album(),
    Ture(),
    Party()
    
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
             currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            backgroundColor: Colors.black,
            label: 'Лента',
            icon: Icon(Icons.home,         
            )
            ),
          BottomNavigationBarItem(
            label: 'Участницы',
            icon: Icon(Icons.man_2,
            )
            ),
          BottomNavigationBarItem(
            label: 'Альбомы',
            icon: Icon(Icons.queue_music,
            )),
          BottomNavigationBarItem(
            label: 'Туры',
            icon: Icon(Icons.map,
            )),
          BottomNavigationBarItem(
            label: 'О группе',
            icon: Icon(Icons.info_rounded,
            ),
            ),
        ],
        
      ),
    );
  }
}
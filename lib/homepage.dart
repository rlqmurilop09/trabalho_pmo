import 'package:flutter/material.dart';
import 'package:projeto_pmo/pages/adocao.dart';
import 'package:projeto_pmo/procura.dart';
import 'package:projeto_pmo/pages/favoritos.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});




  @override
  State<HomePage> createState() => _HomePageState();
}




class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;




  List pages = [
    Adocao(),
    Procura(),




  ];




  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: pages[selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Color(0xFF90CAF9),
          currentIndex: selectedIndex,
          showSelectedLabels: true,
          unselectedItemColor: Colors.grey,
          selectedItemColor: Color(0xFF0B42A8),
          type: BottomNavigationBarType.fixed,
          onTap: (index){
            setState(() {
              selectedIndex = index;
            });
          },




          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home) , label: 'Início'),
            BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Histórias'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Procura'),
            BottomNavigationBarItem(icon: Icon(Icons.monetization_on), label: 'Doações'),
            BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined), label: 'Perfil'),
          ],
        )
    );
  }
}


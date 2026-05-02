import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_2/presentation/screens/contacto_screen.dart';
import 'package:flutter_application_2/presentation/screens/login_screen.dart';
import 'package:flutter_application_2/presentation/screens/mision_screen.dart';
import 'package:flutter_application_2/presentation/screens/vision_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int counter = 0;

  // mapa dinamico
  final Map<String, Widget> menuItems = {
    'Mision': MisionScreen(),
    'Vision': VisionScreen(),
    'Contacto': ContactoScreen(),
    'Login': LoginScreen(),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Counter App'),
          actions: [
            IconButton(
              onPressed: () {
                exit(0);
              },
              icon: Icon(Icons.logout_rounded),
            ),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(child: Image.asset('images/Logo.png')),

              ListTile(
                title: Text('Inicio'),
                subtitle: Text('pagina de inicio'),
                leading: CircleAvatar(child: Icon(Icons.home),),
                onTap: () {

                }
              ),

              //  generacion dinamica del menu
              ...menuItems.entries.map((item) {
                return ListTile(
                  title: Text(item.key),
                  subtitle: Text('${item.key} empresarial'),
                  leading: CircleAvatar(child: Icon(Icons.military_tech_sharp)),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => item.value),
                    );
                  },
                );
              }).toList(),
            ],
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$counter',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              Text(
                'Click${(counter == 1) ? ' ' : 's'}',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            _CustomButton(
              icon: Icons.refresh_rounded, 
              onPressed: (){
                setState(() {
                  counter = 0;
                });
              }
            ),

            SizedBox(height: 10,),
            
            _CustomButton(
              icon: Icons.plus_one_rounded, 
              onPressed: (){
                setState(() {
                  counter++;
                });
              }
            ),

            SizedBox(height: 10,),
            
            _CustomButton(
              onPressed: (){
                setState(() {
                  if (counter > 0) {
                    counter--;
                  }
                });
              },
              child: Text(
                '-1',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );
  }
}

class _CustomButton extends StatelessWidget {
  final IconData? icon;
  final VoidCallback onPressed;
  final Widget? child;

  const _CustomButton({
    this.icon,
    required this.onPressed,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: const CircleBorder(),
      onPressed: onPressed,
      child: child ?? Icon(icon),
    );
  }
}
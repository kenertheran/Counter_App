import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget {

  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CounterApp',
      home: Scaffold(
        appBar: AppBar(
          title: Text('CounterApp'),
          actions: [
            IconButton(
              onPressed: (){},
              icon: Icon(Icons.logout_rounded),
            )
          ],
          leading: Icon(Icons.menu_rounded),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$counter',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold
                ),
              ),
              Text(
                counter == 1 ? 'Click' : 'Clicks',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [

            _CustomButton(
              icon: Icons.refresh_rounded,
              backgroundColor: Colors.blue,
              onPressed: (){
                setState(() {
                  counter = 0;
                });
              },
            ),

            SizedBox(height: 10),

            _CustomButton(
              icon: Icons.plus_one_rounded,
              backgroundColor: Colors.green,
              onPressed: (){
                setState(() {
                  counter++;
                });
              },
            ),

            SizedBox(height: 10),

            _CustomButton(
              icon: Icons.exposure_minus_1_rounded,
              backgroundColor: Colors.red,
              onPressed: (){
                setState(() {
                  if(counter > 0){
                    counter--;
                  }
                });
              },
            ),

          ],
        ),
      ),
    );
  }
}

class _CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color backgroundColor;

  const _CustomButton({
    required this.icon,
    required this.onPressed,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      heroTag: icon.toString(),
      backgroundColor: backgroundColor,
      onPressed: onPressed,
      child: Icon(icon),
    );
  }
}
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController agecontroller = TextEditingController();
  bool showFirstDayText = false;
  String name = "";
  int age=0;
  String result="";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My First Flutter App"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: namecontroller,decoration:
              const InputDecoration(
                labelText: "Enter Your Name",
                hintText: "Enter Your Name",
                border: OutlineInputBorder(),
              ),),
            TextField(controller: agecontroller,decoration:const InputDecoration(
              labelText: "Enter Your Age",
              hintText: "Enter Your Age",
              border: OutlineInputBorder(),
            ) ,),
            OutlinedButton(onPressed: (){
              setState(() {
                name = namecontroller.text;
               age = int.tryParse(agecontroller.text)!;
                if ( name.isEmpty || age == Null){
                  ScaffoldMessenger.of(context).showSnackBar(const
                  SnackBar(content:
                  Text("Please add valid details"),
                  duration: Duration(seconds: 2),)
                  );
                }else if (age<18){
                  result="Sorry !$name Your not eligible to vote";
                }
                else{
                  result="Congratulations $name You are eligible to vote";
                  }
              });
            }, child:const Text("Check Validity"))
          ],
        ),
    
    )
    );
        
  }
}

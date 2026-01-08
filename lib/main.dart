import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'signup_signin/signup.dart' hide LoginScreen;
import 'signup_signin/signin.dart';

void main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: "https://matomxlnijtqhhrvmqpy.supabase.co",
      anonKey:"sb_publishable_9bVdmNsaSxRPxcwEa-sRDA_fcRxsOC6");
  runApp(const MyApp());
  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const LoginScreen(),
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
                if (name.isEmpty || age == Null) {
                  /*ScaffoldMessenger.of(context).showSnackBar(const
                  SnackBar(content:
                  Text("Please add valid details"),
                  duration: Duration(seconds: 2),)
                  );
                   */
                  showAlert("ERROR", "Please add valid details");
                } else if (age < 18) {
                  /* ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content:
                    Text("Sorry ! You're not eligible for voting"),
                    duration: Duration(seconds: 5),);
                  */

                  showAlert("Eligibility",
                      "Sorry !$name You're not eligible for voting");
                }
                else {
                  /*ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content:Text("You're eligible for voting",),
                  duration: Duration(seconds: 5),)
                  );
                  */
                  showAlert("Eligibility", "$name You're eligible for voting");
                }
              });
            }, child:const Text("Check Validity"))
          ],
        ),
    
    )
    );
        
  }

  void showAlert(String title,String message) {
    showDialog(context: context, builder: (context) {
      return AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () {
            Navigator.pop(context);
          }, child: const Text("OK"))
        ],
      );
    });
  }

  void customShowAlert(String title, String message) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.warning,
                      color: Colors.red,
                      size: 40,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  message,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("OK"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}


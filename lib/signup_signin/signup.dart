import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});


  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final supabase = Supabase.instance.client;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController ClgController = TextEditingController();
  final TextEditingController DegreeController = TextEditingController();






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔹 LOGO (Top Left)
              Image.asset(
                'assets/images/techcadd_logo.png',
                height: 40,
              ),

              const Spacer(),

              /// 🔹 LOGIN FORM (Center)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  Text(
                    "Welcome to Techcadd",
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Your skill partner",
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 30),

                  /// Email
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: "Email ID",
                      hintText: "example@techcadd.com",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// Password
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Password",
                      hintText: "Enter password",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.lock),
                    ),
                  ),

                  const SizedBox(height: 24),

                  //Name
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: "Name",
                      hintText: "Enter Name",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 16),
                  //Age
                  TextField(
                    controller: ageController,
                    decoration: const InputDecoration(
                      labelText: "Age",
                      hintText: "Enter Age",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),

                  //College
                  TextField(
                    controller: ClgController,
                    decoration: const InputDecoration(
                      labelText: "College",
                      hintText: "Enter College",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 16),

                  //Degree
                  TextField(
                    controller: DegreeController,
                    decoration: const InputDecoration(
                      labelText: "Degree",
                      hintText: "Enter Degree",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),

                  /// Login Button
                  ElevatedButton(onPressed: () async {

                    String email = emailController.text;
                    String password = passwordController.text;
                    String name = nameController.text;
                    String age = ageController.text;
                    String College = ClgController.text;
                    String Degree = DegreeController.text;

                    if(email.isEmpty || password.isEmpty || name.isEmpty
                        || age.isEmpty || College.isEmpty || Degree.isEmpty){
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please add valid details"),
                          duration: Duration(seconds: 2),);

                    }
                    else{

                      await supabase.auth.signInWithPassword(email:email,password:password);
                      await supabase.from('users').insert({'name': name,
                        'age': age,
                        'college': College,
                        'degree': Degree,
                          });



                          }


                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(Theme.of(context).colorScheme.primary),

                    ), child: Text("Login",style:
                    TextStyle(color: Theme.of(context).colorScheme.onPrimary),),)
                ],
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }


}

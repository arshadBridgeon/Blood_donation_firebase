import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController usernamecontroller = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    
  

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Register',style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 150, 16, 7)),),
            SizedBox(height: 70,),
            TextField(controller: usernamecontroller,
            decoration: InputDecoration(
              labelText: 'Username',
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),),
            SizedBox(height: 10,),
            TextField(controller: emailController,decoration: InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),),
            SizedBox(height: 10,),
            TextField(controller: passwordController,decoration: InputDecoration(
              labelText: 'Password',
              prefixIcon: Icon(Icons.lock),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),),
            SizedBox(height: 30,),
        
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(const Color.fromARGB(255, 153, 27, 4)),
                foregroundColor: WidgetStatePropertyAll(Colors.white)
              ),
              onPressed: ()async{
              await FirebaseAuth.instance.createUserWithEmailAndPassword(
                email: emailController.text.trim(), 
                password: passwordController.text.trim());
                
                Navigator.pop(context);
        
        
            }, child: Text('Register')
            )
          ],
        ),
      ),
    );
  }
}
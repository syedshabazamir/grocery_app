
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Forget extends StatefulWidget {
  const Forget({super.key});

  @override
  State<Forget> createState() => _ForgetState();
}

class _ForgetState extends State<Forget> {

  TextEditingController email=TextEditingController();

  reset() async{
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold
    (
       appBar: AppBar(
        title: Text("Forget Password"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: email,
              decoration: InputDecoration(hintText: "Enter Email"),
            ),
            SizedBox(height: 30,),
             
            ElevatedButton(onPressed: ()=>reset(),
             child: Text("Send Link",
             style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)),
             
          ],
        ),
      ),
    );
    
  }
}
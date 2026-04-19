import 'package:flutter/material.dart';

class Register extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => RegisterState();

}

class RegisterState extends State{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios)),
      ),
      body: Center(
       child: Column(
         children: [
           TextField(
             decoration: InputDecoration(label: Text("Username"),
             ),
           )
         ],
       )
      )
    );
  }
}
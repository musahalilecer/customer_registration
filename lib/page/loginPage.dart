import 'package:customer_registration/page/home.dart';
import 'package:customer_registration/page/register.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => LoginPageState();

}

class LoginPageState extends State{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Login(),
    );
  }
}

class Login extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  decoration: InputDecoration(label: Text("Enter User Name")),

                ),
                TextField(
                  decoration: InputDecoration(label: Text("Enter the Password")),
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
                    },
                    child: Center(
                      child: Column(
                        children: [
                          ElevatedButton(
                              onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));},
                              child: Row(
                                children: [
                                  Text("Login"),
                                  Icon(Icons.login)
                                ],
                              ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.lightBlue
                            ),
                          ),
                          ElevatedButton(
                              onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => Register()));},
                              child: Row(
                                children: [
                                  Text("Register"),
                                  Icon(Icons.app_registration)
                                ],
                              ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent
                            ),
                          ),
                          Text(
                              "Forgot your password",
                               style: TextStyle(color: Colors.lightBlue),
                          )
                        ],
                      ),
                    ),
                )
              ],
            ),
        ),
      ),
    );
  }
}
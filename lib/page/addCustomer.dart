import 'package:customer_registration/db_helper/customerdbHepler.dart';
import 'package:customer_registration/page/home.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../model/customer.dart';

class AddCustomer extends StatefulWidget{
  final Customer? customer;
  AddCustomer({this.customer});

  @override
  State<StatefulWidget> createState() => AddCustomerState();

}

class AddCustomerState extends State<AddCustomer>{
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _surnameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final CustomerDbHelper _dbHelper = CustomerDbHelper();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Adding Customer Page"),
        backgroundColor: Colors.lightBlue,
        leading: IconButton(
            onPressed: () => {Navigator.of(context).pop()},
            icon: Icon(Icons.arrow_back_ios)
        ),
      ),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: "Enter the User name"),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Please Enter the Name";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _surnameController,
                  decoration: InputDecoration(labelText: "Enter the Surname"),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Please Enter the Name";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _cityController,
                  decoration: InputDecoration(labelText: "Enter the User City"),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Please Enter the Name";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _ageController,
                  decoration: InputDecoration(labelText: "Enter the User Age"),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Please Enter the Name";
                    }
                    return null;
                  },
                ),
                ElevatedButton(
                    onPressed: () => {_saveCustomer()},
                    child: Text("Add"))
              ],
            ),
          ),
      ),
    );
  }
  void _saveCustomer() async{
    await _dbHelper.insert(Customer(name: _nameController.text,
        surname: _surnameController.text,
        age: _ageController.text,
        city: _cityController.text
    )
    );
    Navigator.of(context).pop(true);
  }
}


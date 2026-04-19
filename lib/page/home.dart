import 'package:customer_registration/db_helper/customerdbHepler.dart';
import 'package:customer_registration/model/customer.dart';
import 'package:customer_registration/page/addCustomer.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => HomeState();
}

class HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddCustomer()),
          );
          if (result == true) {
            // Trigger a rebuild of the CustomerListScreen
            context.findAncestorStateOfType<_CustomerListScreenStage>()?._fetchCustomers();
          }
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(50)),
        ),
        child: Icon(Icons.add),
        focusColor: Colors.red,
        backgroundColor: Colors.blueGrey,
        focusElevation: 40,
      ),
      appBar: AppBar(
        title: Text("Customer Registration"),
        backgroundColor: Colors.lightBlue,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: CustomerListScreen(),
    );
  }
}

class CustomerListScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _CustomerListScreenStage();
}

class _CustomerListScreenStage extends State<CustomerListScreen> {
  final CustomerDbHelper _dbHelper = CustomerDbHelper();
  List<Customer> _customers = [];

  @override
  void initState() {
    super.initState();
    _fetchCustomers();
  }

  void _fetchCustomers() async {
    List<Customer> customers = await _dbHelper.getCustomers();
    setState(() {
      _customers = customers;
    });
  }

  void _deleteCustomer(int id) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Delete Customer"),
          content: Text("Are you sure you want to delete this customer?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                await _dbHelper.delete(id);
                _fetchCustomers();
                Navigator.of(context).pop();
              },
              child: Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: _customers.length,
        itemBuilder: (context, index) {
          final customer = _customers[index];
          return ListTile(
            title: Text(customer.name),
            subtitle: Text(customer.name),
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddCustomer(customer: customer),
                ),
              );
              if (result == true) {
                _fetchCustomers();
              }
            },
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () => _deleteCustomer(customer.id!),
            ),
          );
        },
      ),
    );
  }
}
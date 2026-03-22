import 'package:flutter/material.dart';
import '../services/api_service.dart';

class OrderCreateScreen extends StatefulWidget {
  const OrderCreateScreen({super.key});

  @override
  _OrderCreateScreenState createState() => _OrderCreateScreenState();
}

class _OrderCreateScreenState extends State<OrderCreateScreen> {
  List products = [];
  List customers = [];

  int? selectedProduct;
  int? selectedCustomer;
  int quantity = 1;

  String message = "";
  bool loading = false;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    products = await ApiService.getProducts();
    customers = await ApiService.getCustomers();
    setState(() {});
  }

  Future<void> createOrder() async {
    if (selectedProduct == null ||
        selectedCustomer == null ||
        quantity <= 0) {
      setState(() {
        message = "Invalid input";
      });
      return;
    }

    setState(() => loading = true);

    var res = await ApiService.createOrder(
        selectedCustomer!, selectedProduct!, quantity);

    setState(() {
      loading = false;
      message = res["message"] ?? res["error"].toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Order")),
      body: Column(
        children: [

          DropdownButton(
            hint: Text("Select Customer"),
            value: selectedCustomer,
            items: customers.map<DropdownMenuItem<int>>((c) {
              return DropdownMenuItem(
                value: c['customer_id'],
                child: Text(c['full_name']),
              );
            }).toList(),
            onChanged: (val) => setState(() => selectedCustomer = val),
          ),

          DropdownButton(
            hint: Text("Select Product"),
            value: selectedProduct,
            items: products.map<DropdownMenuItem<int>>((p) {
              return DropdownMenuItem(
                value: p['product_id'],
                child: Text(p['product_name']),
              );
            }).toList(),
            onChanged: (val) => setState(() => selectedProduct = val),
          ),

          TextField(
            keyboardType: TextInputType.number,
            onChanged: (val) => quantity = int.tryParse(val) ?? 0,
            decoration: InputDecoration(labelText: "Quantity"),
          ),

          ElevatedButton(
            onPressed: createOrder,
            child: Text("Submit"),
          ),

          if (loading) CircularProgressIndicator(),

          Text(message)
        ],
      ),
    );
  }
}
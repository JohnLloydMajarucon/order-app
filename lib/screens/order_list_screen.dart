import 'package:flutter/material.dart';
import '../services/api_service.dart';

class OrderListScreen extends StatefulWidget {
  const OrderListScreen({super.key});

  @override
  _OrderListScreenState createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  List orders = [];

  Future<void> fetchOrders() async {
    orders = await ApiService.getOrders();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  Future<void> updateStatus(int id, String status) async {
    await ApiService.updateOrder(id, status);
    fetchOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Orders")),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, i) {
          var o = orders[i];

          return ListTile(
            title: Text("${o['product_name']} (${o['quantity']})"),
            subtitle: Text("Status: ${o['order_status']}"),
            trailing: DropdownButton<String>(
              value: o['order_status'],
              items: ["Pending", "Processing", "Completed"]
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) {
                updateStatus(o['order_id'], val!);
              },
            ),
          );
        },
      ),
    );
  }
}
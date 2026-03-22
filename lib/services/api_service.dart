import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2/order-system/index.php";

  // GET PRODUCTS
  static Future<List<dynamic>> getProducts() async {
    final res = await http.get(Uri.parse("$baseUrl/products"));
    return jsonDecode(res.body);
  }

  // GET CUSTOMERS
  static Future<List<dynamic>> getCustomers() async {
    final res = await http.get(Uri.parse("$baseUrl/customers"));
    return jsonDecode(res.body);
  }

  // CREATE ORDER
  static Future<Map<String, dynamic>> createOrder(
      int customerId, int productId, int quantity) async {

    final res = await http.post(
      Uri.parse("$baseUrl/orders"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "customer_id": customerId,
        "product_id": productId,
        "quantity": quantity
      }),
    );

    return jsonDecode(res.body);
  }

  // GET ORDERS
  static Future<List<dynamic>> getOrders() async {
    final res = await http.get(Uri.parse("$baseUrl/orders"));
    return jsonDecode(res.body);
  }

  // UPDATE ORDER STATUS
  static Future<Map<String, dynamic>> updateOrder(int id, String status) async {
    final res = await http.put(
      Uri.parse("$baseUrl/orders/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"status": status}),
    );

    return jsonDecode(res.body);
  }
}
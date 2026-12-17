import 'dart:convert';
import 'dart:io' show HttpException;
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductApi {
    ProductApi({http.Client? client})
        : _client = client ?? http.Client();
    
    final http.Client _client;
    static final _base = Uri.parse('https://fakestoreapi.com/products');
    static const _detail = Duration(seconds: 10);

    Future<List<Product>> fetchAll() async {
        final rep = await _client.get(_base).timeout(_detail);
        if (rep.statusCode != 200) {
            throw HttpException('Erreur ${rep.statusCode}');
        }
        final List<dynamic> data = json.decode(rep.body);
        return data.map((j) => Product.fromJson(j as Map<String, dynamic>)).toList();
    }
}

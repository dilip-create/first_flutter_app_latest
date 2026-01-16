import 'dart:convert';
import 'package:http/http.dart';

class FetchMemo {
  static int index = 0;

  static fetchNewapi() async {
    Response response =
    await get(Uri.parse("https://dummyjson.com/products"));

    Map<String, dynamic> bodyData = jsonDecode(response.body);
    List products = bodyData['products'];

    if (index >= products.length) {
      index = 0; // reset
    }

    String imageUrl = products[index]['thumbnail'];
    int currentCount = index + 1;

    index++;

    return {
      'image': imageUrl,
      'count': currentCount,
    };
  }
}


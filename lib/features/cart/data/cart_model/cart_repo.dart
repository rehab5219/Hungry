import 'package:dio/dio.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/core/network/api_exceptions.dart';
import 'package:hungry/core/network/api_service.dart';
import 'package:hungry/features/cart/data/cart_model/cart_model.dart';
import 'package:hungry/features/cart/data/get_cart_model/get_cart_model.dart';

class CartRepo {
  final ApiService _apiService = ApiService();

  Future<void> addToCart(CartRequestModel cartData) async {
    try {
      await _apiService.post('/cart/add', cartData.toJson());
      return;
    } catch (e) {
      if (e is Map<String, dynamic>) {
        final errorMessage =
            e['message'] ?? e['error'] ?? 'Failed to add to cart';
        throw ApiError(message: errorMessage);
      } else {
        throw ApiError(message: e.toString());
      }
    }
  }

  //   Future<GetCartModel?> getCartData() async {
  //   try {
  //     print('➡️ Calling GET /cart');

  //     final response = await _apiService.get('/cart');

  //     print('📦 response: $response');
  //     print('📦 response type: ${response.runtimeType}');

  //     if (response.data is Map<String, dynamic>) {
  //       final cartResponse = GetCartModel.fromJson(response.data);
  //       return cartResponse;
  //     } else {
  //       throw ApiError(message: 'Unexpected response from server');
  //     }
  //   } on DioException catch (e) {
  //     throw ApiExceptions.handleError(e);
  //   } catch (e) {
  //     throw ApiError(message: e.toString());
  //   }
  // }

  Future<GetCartModel?> getCartData() async {
    try {
      final response = await _apiService.get('/cart');
      return GetCartModel.fromJson(response.data);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}

class ApiConstants {
  ApiConstants._();
  static String baseUrl = 'https://dummyjson.com/';
  static String allProducts = 'products';
  static String addProduct = 'products/add';
  static String updateProduct = 'products/';
  static String deleteProduct = 'products/';

  static String limitAndSkip({int? limit, required int skip}) {
    return 'products?limit=${limit ?? defaultLimitProducts}&skip=$skip';
  }

  static int defaultLimitProducts = 10;
  static int defaultMaxProducts = 30;
}

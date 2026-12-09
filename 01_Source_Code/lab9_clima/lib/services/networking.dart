import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkHelper {
  NetworkHelper(this.url, {http.Client? client})
      : _client = client ?? http.Client(),
        _ownsClient = client == null;

  final String url;
  final http.Client _client;
  final bool _ownsClient;

  Future<Map<String, dynamic>?> getData() async {
    try {
      final response = await _client
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
      }
      return null;
    } catch (_) {
      return null;
    } finally {
      if (_ownsClient) {
        _client.close();
      }
    }
  }
}

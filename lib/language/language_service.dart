import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import '../backend/services/api_endpoint.dart';
import '../backend/utils/custom_snackbar.dart';
import 'language_model.dart';

class LanguageService {
  http.Client _buildClient() {
    final context = SecurityContext.defaultContext;
    final ioClient = HttpClient(context: context)
      ..badCertificateCallback = (cert, host, port) => true;
    return IOClient(ioClient);
  }

  Future<List<Language>> fetchLanguages() async {
    final client = _buildClient();
    try {
      final response = await client.get(Uri.parse(ApiEndpoint.languageURL));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> languageDataList = data["data"]["languages"];
        return languageDataList.map((json) => Language.fromJson(json)).toList();
      } else {
        CustomSnackBar.error('Failed to load language data');
        throw Exception('Failed to load language data');
      }
    } finally {
      client.close();
    }
  }
}

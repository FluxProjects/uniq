import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

import '../local_storage/local_storage.dart';
import '../model/common/error_message_model.dart';
import 'custom_snackbar.dart';
import 'logger.dart';
import 'maintenance/maintenance_dialog.dart';
import 'maintenance/maintenance_model.dart';

final log = logger(ApiMethod);

Map<String, String> basicHeaderInfo() {
  return {
    HttpHeaders.acceptHeader: "application/json",
    HttpHeaders.contentTypeHeader: "application/x-www-form-urlencoded",
  };
}

Future<Map<String, String>> bearerHeaderInfo() async {
  String accessToken = LocalStorage.getToken()!;
  return {
    HttpHeaders.acceptHeader: "application/json",
    HttpHeaders.contentTypeHeader: "application/x-www-form-urlencoded",
    HttpHeaders.authorizationHeader: "Bearer $accessToken",
  };
}

http.Client _buildHttpClient() {
  final ioClient = HttpClient()
    ..badCertificateCallback = (cert, host, port) => true;
  return IOClient(ioClient);
}

class ApiMethod {
  ApiMethod({required this.isBasic});

  bool isBasic;

  // Get method
  Future<Map<String, dynamic>?> get(
    String url, {
    int code = 200,
    int duration = 120,
    bool showResult = false,
    bool isNotStream = true,
  }) async {
    log.i(
      '|📍📍📍|----------------- [[ GET ]] method details start -----------------|📍📍📍|',
    );
    log.i(url);
    log.i(
      '|📍📍📍|----------------- [[ GET ]] method details ended -----------------|📍📍📍|',
    );

    try {
      final client = _buildHttpClient();
      final response = await client
          .get(
            Uri.parse(url),
            headers: isBasic ? basicHeaderInfo() : await bearerHeaderInfo(),
          )
          .timeout(Duration(seconds: duration));

      log.i(
        '|📒📒📒|-----------------[[ GET ]] method response start -----------------|📒📒📒|',
      );

      if (showResult) {
        log.i(response.body.toString());
      }

      log.i(response.statusCode);

      log.i(
        '|📒📒📒|-----------------[[ GET ]] method response end -----------------|📒📒📒|',
      );

      bool isMaintenance = response.statusCode == 503;
      // Check Unauthorized
      if (response.statusCode == 401) {
        LocalStorage.signOut();
      }
      // Check Server Error
      if (response.statusCode == 500) {
        CustomSnackBar.error('Server error');
      }

      _maintenanceCheck(isMaintenance, response.body);

      if (response.statusCode == code) {
        var data = jsonDecode(response.body);
        if (data is Map<String, dynamic>) {
          return data;
        } else {
          log.e('🐞🐞🐞 Response is not a Map<String, dynamic> 🐞🐞🐞');
          log.e('Response body: ${response.body}');
          return null;
        }
      } else {
        _handleErrorResponse(response, isMaintenance, isNotStream);
        return null;
      }
    } on SocketException {
      log.e('🐞🐞🐞 Error Alert on Socket Exception 🐞🐞🐞');
      if (isNotStream) {
        CustomSnackBar.error('Check your Internet Connection and try again!');
      }
      return null;
    } on TimeoutException {
      log.e('🐞🐞🐞 Error Alert Timeout Exception🐞🐞🐞');

      log.e('Time out exception$url');
      if (isNotStream) {
        CustomSnackBar.error('Something Went Wrong! Try again');
      }
      return null;
    } on http.ClientException catch (err, stackrace) {
      log.e('🐞🐞🐞 Error Alert Client Exception🐞🐞🐞');

      log.e('client exception hitted');

      log.e(err.toString());

      log.e(stackrace.toString());

      return null;
    } catch (e) {
      log.e('🐞🐞🐞 Other Error Alert 🐞🐞🐞');

      log.e('❌❌❌ unlisted error received');

      log.e("❌❌❌ $e");

      return null;
    }
  }

  // Post Method
  Future<Map<String, dynamic>?> post(
    String url,
    Map<String, dynamic> body, {
    int code = 200,
    int duration = 30,
    bool showResult = false,
  }) async {
    try {
      log.i(
        '|📍📍📍|-----------------[[ POST ]] method details start -----------------|📍📍📍|',
      );

      log.i(url);

      log.i(body);

      log.i(
        '|📍📍📍|-----------------[[ POST ]] method details end ------------|📍📍📍|',
      );

      final client = _buildHttpClient();

      // Build form-encoded body, expanding List values as key[]=val pairs
      String formBody = body.entries.expand((e) {
        if (e.value is List) {
          return (e.value as List).map(
            (item) =>
                '${Uri.encodeQueryComponent('${e.key}[]')}=${Uri.encodeQueryComponent(item.toString())}',
          );
        }
        return [
          '${Uri.encodeQueryComponent(e.key)}=${Uri.encodeQueryComponent(e.value.toString())}',
        ];
      }).join('&');

      final response = await client
          .post(
            Uri.parse(url),
            body: formBody,
            headers: isBasic ? basicHeaderInfo() : await bearerHeaderInfo(),
          )
          .timeout(Duration(seconds: duration));

      log.i(
        '|📒📒📒|-----------------[[ POST ]] method response start ------------------|📒📒📒|',
      );

      if (showResult) {
        log.i(response.body.toString());
      }

      log.i(response.statusCode);

      log.i(
        '|📒📒📒|-----------------[[ POST ]] method response end --------------------|📒📒📒|',
      );
      bool isMaintenance = response.statusCode == 503;

      _maintenanceCheck(isMaintenance, response.body);

      // Check Unauthorized
      if (response.statusCode == 401) {
        LocalStorage.signOut();
      }
      // Check Server Error
      if (response.statusCode == 500) {
        CustomSnackBar.error('Server error');
      }

      if (response.statusCode == code) {
        var data = jsonDecode(response.body);
        if (data is Map<String, dynamic>) {
          return data;
        } else {
          log.e('🐞🐞🐞 Response is not a Map<String, dynamic> 🐞🐞🐞');
          log.e('Response body: ${response.body}');
          return null;
        }
      } else {
        _handleErrorResponse(response, isMaintenance, true);
        return null;
      }
    } on SocketException {
      log.e('🐞🐞🐞 Error Alert on Socket Exception 🐞🐞🐞');

      CustomSnackBar.error('Check your Internet Connection and try again!');

      return null;
    } on TimeoutException {
      log.e('🐞🐞🐞 Error Alert Timeout Exception🐞🐞🐞');

      log.e('Time out exception$url');

      CustomSnackBar.error('Something Went Wrong! Try again');

      return null;
    } on http.ClientException catch (err, stackrace) {
      log.e('🐞🐞🐞 Error Alert Client Exception🐞🐞🐞');

      log.e('client exception hitted');

      log.e(err.toString());

      log.e(stackrace.toString());

      return null;
    } catch (e) {
      log.e('🐞🐞🐞 Other Error Alert 🐞🐞🐞');

      log.e('❌❌❌ unlisted error received');

      log.e("❌❌❌ $e");

      return null;
    }
  }

  // Post Method
  Future<Map<String, dynamic>?> multipart(
    String url,
    Map<String, String> body,
    String filepath,
    String filedName, {
    int code = 200,
    bool showResult = false,
  }) async {
    try {
      log.i(
        '|📍📍📍|-----------------[[ Multipart ]] method details start -----------------|📍📍📍|',
      );

      log.i(url);

      log.i(body);
      log.i(filepath);

      log.i(
        '|📍📍📍|-----------------[[ Multipart ]] method details end ------------|📍📍📍|',
      );

      final request = http.MultipartRequest('POST', Uri.parse(url))
        ..fields.addAll(body)
        ..headers.addAll(isBasic ? basicHeaderInfo() : await bearerHeaderInfo())
        ..files.add(await http.MultipartFile.fromPath(filedName, filepath));
      var response = await request.send();
      var jsonData = await http.Response.fromStream(response);

      log.i(
        '|📒📒📒|-----------------[[ POST ]] method response start ------------------|📒📒📒|',
      );

      log.i(jsonData.body.toString());

      log.i(response.statusCode);

      log.i(
        '|📒📒📒|-----------------[[ POST ]] method response end --------------------|📒📒📒|',
      );
      bool isMaintenance = response.statusCode == 503;

      _maintenanceCheck(isMaintenance, jsonData.body);

      if (response.statusCode == code) {
        return jsonDecode(jsonData.body) as Map<String, dynamic>;
      } else {
        _handleErrorResponse(jsonData, isMaintenance, true);
        return null;
      }
    } on SocketException {
      log.e('🐞🐞🐞 Error Alert on Socket Exception 🐞🐞🐞');

      CustomSnackBar.error('Check your Internet Connection and try again!');

      return null;
    } on TimeoutException {
      log.e('🐞🐞🐞 Error Alert Timeout Exception🐞🐞🐞');

      log.e('Time out exception$url');

      CustomSnackBar.error('Something Went Wrong! Try again');

      return null;
    } on http.ClientException catch (err, stackrace) {
      log.e('🐞🐞🐞 Error Alert Client Exception🐞🐞🐞');

      log.e('client exception hitted');

      log.e(err.toString());

      log.e(stackrace.toString());

      return null;
    } catch (e) {
      log.e('🐞🐞🐞 Other Error Alert 🐞🐞🐞');

      log.e('❌❌❌ unlisted error received');

      log.e("❌❌❌ $e");

      return null;
    }
  }

  // multipart multi file Method
  Future<Map<String, dynamic>?> multipartMultiFile(
    String url,
    Map<String, String> body, {
    int code = 200,
    bool showResult = false,
    required List<String> pathList,
    required List<String> fieldList,
  }) async {
    try {
      log.i(
        '|📍📍📍|-----------------[[ Multipart ]] method details start -----------------|📍📍📍|',
      );

      log.i(url);

      if (showResult) {
        log.i(body);
        log.i(pathList);
        log.i(fieldList);
      }

      log.i(
        '|📍📍📍|-----------------[[ Multipart ]] method details end ------------|📍📍📍|',
      );
      final request = http.MultipartRequest('POST', Uri.parse(url))
        ..fields.addAll(body)
        ..headers.addAll(
          isBasic ? basicHeaderInfo() : await bearerHeaderInfo(),
        );

      for (int i = 0; i < fieldList.length; i++) {
        request.files.add(
          await http.MultipartFile.fromPath(fieldList[i], pathList[i]),
        );
      }

      var response = await request.send();
      var jsonData = await http.Response.fromStream(response);

      log.i(
        '|📒📒📒|-----------------[[ POST ]] method response start ------------------|📒📒📒|',
      );

      log.i(jsonData.body.toString());

      log.i(response.statusCode);

      log.i(
        '|📒📒📒|-----------------[[ POST ]] method response end --------------------|📒📒📒|',
      );
      bool isMaintenance = response.statusCode == 503;
      // Check Server Error
      if (response.statusCode == 500) {
        CustomSnackBar.error('Server error');
      }
      _maintenanceCheck(isMaintenance, jsonData.body);

      if (response.statusCode == code) {
        return jsonDecode(jsonData.body) as Map<String, dynamic>;
      } else {
        _handleErrorResponse(jsonData, isMaintenance, true);
        return null;
      }
    } on SocketException {
      log.e('🐞🐞🐞 Error Alert on Socket Exception 🐞🐞🐞');

      CustomSnackBar.error('Check your Internet Connection and try again!');

      return null;
    } on TimeoutException {
      log.e('🐞🐞🐞 Error Alert Timeout Exception🐞🐞🐞');

      log.e('Time out exception$url');

      CustomSnackBar.error('Something Went Wrong! Try again');

      return null;
    } on http.ClientException catch (err, stackrace) {
      log.e('🐞🐞🐞 Error Alert Client Exception🐞🐞🐞');

      log.e('client exception hitted');

      log.e(err.toString());

      log.e(stackrace.toString());

      return null;
    } catch (e) {
      log.e('🐞🐞🐞 Other Error Alert 🐞🐞🐞');

      log.e('❌❌❌ unlisted error received');

      log.e("❌❌❌ $e");

      return null;
    }
  }

  void _maintenanceCheck(bool isMaintenance, String jsonData) {
    if (isMaintenance) {
      Get.find<SystemMaintenanceController>().maintenanceStatus.value = true;
      MaintenanceModel maintenanceModel = MaintenanceModel.fromJson(
        jsonDecode(jsonData),
      );
      MaintenanceDialog().show(maintenanceModel: maintenanceModel);
    } else {
      Get.find<SystemMaintenanceController>().maintenanceStatus.value = false;
    }
  }

  void _handleErrorResponse(
    http.Response response,
    bool isMaintenance,
    bool isNotStream,
  ) {
    log.e('🐞🐞🐞 Error Alert On Status Code 🐞🐞🐞');

    var responseBody = response.body;
    try {
      var decodedBody = jsonDecode(responseBody);
      log.e('unknown error hitted in status code: $decodedBody');

      if (decodedBody is Map<String, dynamic> &&
          decodedBody.containsKey('message') &&
          decodedBody['message'] is Map<String, dynamic> &&
          (decodedBody['message'] as Map).containsKey('error')) {
        ErrorResponse res = ErrorResponse.fromJson(decodedBody);
        if (!isMaintenance && isNotStream) {
          CustomSnackBar.error(res.message.error.join(''));
        }
      } else if (decodedBody is Map<String, dynamic> &&
          decodedBody.containsKey('message') &&
          decodedBody['message'] is String) {
        if (!isMaintenance && isNotStream) {
          CustomSnackBar.error(decodedBody['message']);
        }
      } else {
        if (!isMaintenance && isNotStream) {
          CustomSnackBar.error(
            'Something went wrong! (Status: ${response.statusCode})',
          );
        }
      }
    } catch (e) {
      log.e('Failed to parse error response: $e');
      if (!isMaintenance && isNotStream) {
        CustomSnackBar.error(
          'Something went wrong! (Status: ${response.statusCode})',
        );
      }
    }
  }
}

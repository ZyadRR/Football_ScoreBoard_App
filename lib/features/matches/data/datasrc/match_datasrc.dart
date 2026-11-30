import 'package:dio/dio.dart';
import 'package:flutter_clean_starter/core/error/exceptions.dart';
import 'package:flutter_clean_starter/core/network/dio_client.dart';
import 'package:flutter_clean_starter/features/matches/data/models/match_models.dart';
import 'package:intl/intl.dart';

abstract class MatchDatasrc {
  Future<List<MatchModels>> getmatches(DateTime dateFrom, DateTime dateTo);
}

class MatchDatasrcImpl implements MatchDatasrc {
  final DioClient dioClient;
  MatchDatasrcImpl(this.dioClient);
  @override
  Future<List<MatchModels>> getmatches(
    DateTime dateFrom,
    DateTime dateTo,
  ) async {
    try {
      final response = await dioClient.get<Map<String, dynamic>>(
        '/matches',
        queryParameters: {
          'dateFrom': DateFormat('yyyy-MM-dd').format(dateFrom),
          'dateTo': DateFormat('yyyy-MM-dd').format(dateTo),
        },
      );
      final List<dynamic> matches = response.data?['matches'] ?? [];

      return matches
          .map((item) => MatchModels.fromjson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Request failed',
        statusCode: e.response?.statusCode,
      );
    }
  }
}

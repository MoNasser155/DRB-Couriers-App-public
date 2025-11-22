import 'dart:math';

import 'package:courier_app/core/constants/app_constants.dart';
import 'package:courier_app/core/data_source/local/shared.dart';
import 'package:courier_app/features/earnings_and_performance/data/models/earnings_stats_model.dart';
import 'package:courier_app/features/earnings_and_performance/data/models/payout_model.dart';
import 'package:courier_app/features/earnings_and_performance/data/repositories/earnings_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'earnings_state.dart';

class EarningsCubit extends Cubit<EarningsState> {
  final EarningsRepository _repo;
  late int _year;
  late int _month;

  late int _periodIndex;

  EarningsCubit(this._repo) : super(const EarningsState.initial());

  void initRange(DateTime date) {
    _setPeriodFromDate(date);
    load();
  }

  Future<void> load() async {
    try {
      emit(const EarningsState.loading());

      // Get courier ID from cache
      final userData = CacheStorage.read(AppConstants.userKey, isDecoded: true);
      if (userData == null || userData['id'] == null) {
        emit(
          const EarningsState.error(
            message: 'User not found. Please login again.',
          ),
        );
        return;
      }

      final courierId = userData['id'] as String;
      final period = _computeStartEnd(_year, _month, _periodIndex);
      final summary = await _repo.fetchEarningsSummary(
        courierId,
        period.start,
        period.end,
      );

      final totalMinutes = summary.totalMinutes;
      final hours = totalMinutes ~/ 60;
      final minutes = totalMinutes % 60;
      final readable = '$hours Hours $minutes Minutes';

      final stats = EarningsStatsModel(
        totalMinutes: totalMinutes,
        readableTime: readable,
      );

      final payout = PayoutModel(
        date: summary.nextPayoutDate,
        amount: summary.currentBalance,
        currency: summary.currency,
      );

      emit(
        EarningsState.loaded(summary: summary, stats: stats, payout: payout),
      );
    } catch (e) {
      emit(EarningsState.error(message: e.toString()));
    }
  }

  void previousWeek() {
    if (_periodIndex > 0) {
      _periodIndex -= 1;
    } else {
      if (_month == 1) {
        _month = 12;
        _year -= 1;
      } else {
        _month -= 1;
      }
      _periodIndex = 3;
    }

    load();
  }

  void nextWeek() {
    if (_periodIndex < 3) {
      _periodIndex += 1;
    } else {
      if (_month == 12) {
        _month = 1;
        _year += 1;
      } else {
        _month += 1;
      }
      _periodIndex = 0;
    }

    load();
  }

  void _setPeriodFromDate(DateTime date) {
    _year = date.year;
    _month = date.month;
    _periodIndex = _periodForDate(date);
  }

  int _periodForDate(DateTime date) {
    final daysInMonth = DateTime(date.year, date.month + 1, 0).day;
    final per = (daysInMonth / 4).ceil();
    return ((date.day - 1) / per).floor().clamp(0, 3);
  }

  _PeriodRange _computeStartEnd(int year, int month, int periodIndex) {
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final per = (daysInMonth / 4).ceil();
    final startDay = periodIndex * per + 1;
    final endDay = min((periodIndex + 1) * per, daysInMonth);
    final start = DateTime(year, month, startDay);
    final end = DateTime(year, month, endDay, 23, 59, 59);
    return _PeriodRange(start: start, end: end);
  }
}

class _PeriodRange {
  final DateTime start;
  final DateTime end;
  _PeriodRange({required this.start, required this.end});
}

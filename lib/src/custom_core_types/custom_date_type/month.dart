

import 'package:custom_core_types/src/custom_core_types/custom_date_type/date.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// 全期間に対して一意に識別できる「月」を表す不変クラス。
@immutable
class Month implements Comparable<Month>{
  /// 内部で 00:00:00 の [DateTime] を持つ
  final DateTime _dt;

  /// [DateTime] に変換（その月の1日）
  DateTime toDateTime() => _dt;

  int get year => _dt.year;
  int get month => _dt.month;

  // DateTimeのコンストラクタで翌月の「0日」を指定すると、今月の末日が得られるらしい
  int get numberOfDays => DateTime(year, month + 1, 0).day;

  // int get numberOfDays {
  //   final DateTime startOfNextMonth = month + 1 <= 12
  //       ? DateTime(year, month + 1, 1)
  //       : DateTime(year + 1, 1, 1);
  //   return startOfNextMonth.subtract(Duration(days: 1)).day;
  // }
  Month(int year, int month): _dt = DateTime(year, month);

  factory Month.fromDateTime(DateTime dateTime){
    return Month(dateTime.year, dateTime.month);
  }

  /// 1ヶ月前を取得するメソッド
  Month back() {
    // 1月の場合は、前年の12月を返す
    if (month == 1) {
      return Month(year - 1, 12);
    }
    // それ以外は、前の月を返す
    else {
      return Month(year, month - 1);
    }
  }

  /// 1ヶ月後を取得するメソッド
  Month toNext() {
    // 12月の場合は、翌年の1月を返す
    if (month == 12) {
      return Month(year + 1, 1);
    }
    // それ以外は、次の月を返す
    else {
      return Month(year, month + 1);
    }
  }

  /// 1ヶ月前を取得するメソッド
  Month toPrevious() {
    // 12月の場合は、翌年の1月を返す
    if (month == 1) {
      return Month(year - 1, 12);
    }
    // それ以外は、次の月を返す
    else {
      return Month(year, month - 1);
    }
  }

  /// [Date] に変換（その月の1日）
  Date toDate() => Date.onMonth(this, 1);

  /// 比較ロジック
  @override
  int compareTo(Month other) {
    if (year != other.year) {
      return year.compareTo(other.year);
    }
    return month.compareTo(other.month);
  }

  // 各比較演算子
  @override
  bool operator ==(Object other) {
    assert(other is! DateTime, "MonthクラスとDateTimeクラスを直接比較しています。（ == ）");
    return other is Month && _dt == other._dt;
  }

  bool operator <(Month other) {
    assert(other is! DateTime, "MonthクラスとDateTimeクラスを直接比較しています。( < )");
    return _dt.isBefore(other._dt);
  }

  bool operator >(Month other) {
    assert(other is! DateTime, "MonthクラスとDateTimeクラスを直接比較しています。( > )");
    return _dt.isAfter(other._dt);
  }

  bool operator <=(Month other) {
    assert(other is! DateTime, "MonthクラスとDateTimeクラスを直接比較しています。( <= )");
    return _dt.isBefore(other._dt) || _dt == other._dt;
  }

  bool operator >=(Month other) {
    assert(other is! DateTime, "MonthクラスとDateTimeクラスを直接比較しています。( >= )");
    return _dt.isAfter(other._dt) || _dt == other._dt;
  }

  @override
  int get hashCode => _dt.hashCode;
}

/// 今月
Month get thisMonth => Month.fromDateTime(DateTime.now());
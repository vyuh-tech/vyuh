import 'package:flutter/material.dart';

enum MatchType {
  singles,
  doubles;
}

enum MatchStatus {
  scheduled,
  ongoing,
  completed,
  postponed,
  cancelled;
}

extension MatchStatusColor on MatchStatus {
  Color get color {
    switch (this) {
      case MatchStatus.scheduled:
        return Colors.grey;
      case MatchStatus.ongoing:
        return Colors.blue;
      case MatchStatus.completed:
        return Colors.green;
      case MatchStatus.postponed:
        return Colors.orange;
      case MatchStatus.cancelled:
        return Colors.red;
    }
  }
}

import 'package:flutter/material.dart';

enum DemandStatus {
  resolved,
  waitingAnalysis,
  teamSideResolution,
  notApplicable,
  noStatus,
}

extension DemandStatusPresentation on DemandStatus {
  String get label {
    switch (this) {
      case DemandStatus.resolved:
        return 'Resolvido';
      case DemandStatus.waitingAnalysis:
        return 'Aguarda analise';
      case DemandStatus.teamSideResolution:
        return 'Resolucao do lado do time';
      case DemandStatus.notApplicable:
        return 'N/A';
      case DemandStatus.noStatus:
        return 'Sem status';
    }
  }

  Color get color {
    switch (this) {
      case DemandStatus.resolved:
        return const Color(0xFF2E7D32);
      case DemandStatus.waitingAnalysis:
        return const Color(0xFFF9A825);
      case DemandStatus.teamSideResolution:
        return const Color(0xFF1565C0);
      case DemandStatus.notApplicable:
        return const Color(0xFF6A1B9A);
      case DemandStatus.noStatus:
        return const Color(0xFF757575);
    }
  }
}

class DemandItem {
  const DemandItem({
    required this.team,
    required this.dateLabel,
    required this.component,
    required this.demand,
    required this.status,
  });

  final String team;
  final String dateLabel;
  final String component;
  final String demand;
  final DemandStatus status;
}

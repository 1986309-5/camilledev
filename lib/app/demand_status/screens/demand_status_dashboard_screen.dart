import 'package:camille_teste_1/app/demand_status/data/demand_items.dart';
import 'package:camille_teste_1/app/demand_status/model/demand_item.dart';
import 'package:flutter/material.dart';

class DemandStatusDashboardScreen extends StatelessWidget {
  const DemandStatusDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = demandItems;
    final totalByStatus = _countByStatus(items);
    final groupedByTeam = _groupByTeam(items);
    final totalTeams = groupedByTeam.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        backgroundColor: const Color(0xFF0B132B),
        foregroundColor: Colors.white,
        title: const Text('Dashboard de demandas e status'),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth >= 960 ? 32.0 : 16.0;

            return ListView(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                20,
                horizontalPadding,
                24,
              ),
              children: [
                Text(
                  'Visao consolidada por time',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0B132B),
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'O grafico destaca quantas demandas cada time possui em cada status, com o detalhamento completo logo abaixo.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF4F5D75),
                        height: 1.45,
                      ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _SummaryCard(
                      title: 'Total de demandas',
                      value: items.length.toString(),
                      highlightColor: const Color(0xFF1565C0),
                    ),
                    _SummaryCard(
                      title: 'Times mapeados',
                      value: totalTeams.toString(),
                      highlightColor: const Color(0xFF6A1B9A),
                    ),
                    _SummaryCard(
                      title: 'Resolvidas',
                      value:
                          (totalByStatus[DemandStatus.resolved] ?? 0).toString(),
                      highlightColor: DemandStatus.resolved.color,
                    ),
                    _SummaryCard(
                      title: 'Aguardando analise',
                      value:
                          (totalByStatus[DemandStatus.waitingAnalysis] ?? 0)
                              .toString(),
                      highlightColor: DemandStatus.waitingAnalysis.color,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _SectionCard(
                  title: 'Grafico por time',
                  subtitle:
                      'Barras empilhadas mostram a distribuicao dos status em cada time.',
                  child: _TeamStatusChart(
                    groupedByTeam: groupedByTeam,
                    totalByStatus: totalByStatus,
                  ),
                ),
                const SizedBox(height: 24),
                _SectionCard(
                  title: 'Detalhamento das demandas',
                  subtitle:
                      'Tabela com data, componente, demanda e status informado.',
                  child: _DemandTable(items: items),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Map<String, List<DemandItem>> _groupByTeam(List<DemandItem> items) {
    final grouped = <String, List<DemandItem>>{};

    for (final item in items) {
      grouped.putIfAbsent(item.team, () => <DemandItem>[]).add(item);
    }

    return grouped;
  }

  Map<DemandStatus, int> _countByStatus(List<DemandItem> items) {
    final counts = <DemandStatus, int>{};

    for (final status in DemandStatus.values) {
      counts[status] = 0;
    }

    for (final item in items) {
      counts[item.status] = (counts[item.status] ?? 0) + 1;
    }

    return counts;
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.value,
    required this.highlightColor,
  });

  final String title;
  final String value;
  final Color highlightColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 180),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD8E0EB)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140B132B),
            blurRadius: 16,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: highlightColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0B132B),
                ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF4F5D75),
                ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFD8E0EB)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140B132B),
            blurRadius: 16,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF0B132B),
                ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF4F5D75),
                  height: 1.4,
                ),
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}

class _TeamStatusChart extends StatelessWidget {
  const _TeamStatusChart({
    required this.groupedByTeam,
    required this.totalByStatus,
  });

  final Map<String, List<DemandItem>> groupedByTeam;
  final Map<DemandStatus, int> totalByStatus;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: DemandStatus.values
              .map(
                (status) => _LegendChip(
                  status: status,
                  count: totalByStatus[status] ?? 0,
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        ...groupedByTeam.entries.map(
          (entry) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _TeamBarRow(
              team: entry.key,
              items: entry.value,
            ),
          ),
        ),
      ],
    );
  }
}

class _LegendChip extends StatelessWidget {
  const _LegendChip({
    required this.status,
    required this.count,
  });

  final DemandStatus status;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: status.color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: status.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${status.label} ($count)',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF0B132B),
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _TeamBarRow extends StatelessWidget {
  const _TeamBarRow({
    required this.team,
    required this.items,
  });

  final String team;
  final List<DemandItem> items;

  @override
  Widget build(BuildContext context) {
    final total = items.length;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 680;
        final label = Text(
          team,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0B132B),
              ),
        );

        final bar = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: Row(
                children: DemandStatus.values.map((status) {
                  final count = items.where((item) => item.status == status).length;
                  if (count == 0) {
                    return const SizedBox.shrink();
                  }

                  return Expanded(
                    flex: count,
                    child: Container(
                      height: 18,
                      color: status.color,
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$total demanda${total > 1 ? 's' : ''}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF4F5D75),
                  ),
            ),
          ],
        );

        if (isCompact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              label,
              const SizedBox(height: 10),
              bar,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: 160, child: label),
            const SizedBox(width: 16),
            Expanded(child: bar),
          ],
        );
      },
    );
  }
}

class _DemandTable extends StatelessWidget {
  const _DemandTable({
    required this.items,
  });

  final List<DemandItem> items;

  @override
  Widget build(BuildContext context) {
    final headingStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: const Color(0xFF0B132B),
        );
    final bodyStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: const Color(0xFF1C2541),
        );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: const Color(0xFFE6ECF3),
        ),
        child: DataTable(
          headingRowColor: MaterialStateProperty.all(const Color(0xFFF4F6FA)),
          columnSpacing: 24,
          columns: [
            DataColumn(label: Text('Time', style: headingStyle)),
            DataColumn(label: Text('Data', style: headingStyle)),
            DataColumn(label: Text('Componente', style: headingStyle)),
            DataColumn(label: Text('Demanda', style: headingStyle)),
            DataColumn(label: Text('Status', style: headingStyle)),
          ],
          rows: items
              .map(
                (item) => DataRow(
                  cells: [
                    DataCell(Text(item.team, style: bodyStyle)),
                    DataCell(Text(item.dateLabel, style: bodyStyle)),
                    DataCell(Text(item.component, style: bodyStyle)),
                    DataCell(
                      SizedBox(
                        width: 360,
                        child: Text(item.demand, style: bodyStyle),
                      ),
                    ),
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: item.status.color.withOpacity(0.10),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          item.status.label,
                          style: bodyStyle?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: item.status.color,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

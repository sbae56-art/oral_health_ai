import 'package:flutter/material.dart';
import '../models/scan_item.dart';
import '../widgets/home/home_header.dart';
import '../widgets/home/summary_card.dart';
import '../widgets/home/recent_scans_card.dart';
import '../widgets/home/start_scan_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<ScanItem> scans = const [
    ScanItem(status: 'Normal', date: 'Feb 20, 2026', isHighRisk: false),
    ScanItem(status: 'High Risk', date: 'Feb 14, 2026', isHighRisk: true),
    ScanItem(status: 'Normal', date: 'Feb 8, 2026', isHighRisk: false),
    ScanItem(status: 'Normal', date: 'Jan 30, 2026', isHighRisk: false),
    ScanItem(status: 'Normal', date: 'Jan 22, 2026', isHighRisk: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(),
              const SizedBox(height: 24),
              SummaryCard(
                lastScanResult: scans.first.status,
                totalScans: scans.length,
              ),
              const SizedBox(height: 26),
              const Text(
                'RECENT SCANS',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF9B9B9B),
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 12),
              RecentScansCard(scans: scans),
              const Spacer(),
              StartScanButton(
                onPressed: () {
                  // TODO: 새 스캔 화면 이동
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
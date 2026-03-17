import 'package:flutter/material.dart';

void main() {
  runApp(const OralCheckApp());
}

class OralCheckApp extends StatelessWidget {
  const OralCheckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Oral Check',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F6F6),
        fontFamily: 'Arial',
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class ScanItem {
  final String status;
  final String date;
  final bool isHighRisk;

  const ScanItem({
    required this.status,
    required this.date,
    required this.isHighRisk,
  });
}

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
              _buildHeader(),
              const SizedBox(height: 24),
              _buildSummaryCard(),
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
              _buildRecentScansCard(),
              const Spacer(),
              _buildStartButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Oral Check',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: Colors.black,
          ),
        ),
        Text(
          'Scan',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Color(0xFF0C8A8A),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFEDEDED),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _SummaryBlock(
            label: 'Last scan result',
            value: 'Normal',
            alignEnd: false,
          ),
          _SummaryBlock(
            label: 'Total scans',
            value: '5',
            alignEnd: true,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentScansCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: List.generate(scans.length, (index) {
          final item = scans[index];
          final isLast = index == scans.length - 1;

          return Column(
            children: [
              _ScanRow(item: item),
              if (!isLast)
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: Color(0xFFE1E1E1),
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildStartButton() {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF007C7A),
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: const Color(0x55007C7A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Text(
          'Start New Scan',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _SummaryBlock extends StatelessWidget {
  final String label;
  final String value;
  final bool alignEnd;

  const _SummaryBlock({
    required this.label,
    required this.value,
    required this.alignEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF9E9E9E),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _ScanRow extends StatelessWidget {
  final ScanItem item;

  const _ScanRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: item.isHighRisk
                  ? const Color(0xFFFF4A4A)
                  : const Color(0xFF008C8C),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              item.status,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
          Text(
            item.date,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF9D9D9D),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 10),
          const Icon(
            Icons.chevron_right,
            color: Color(0xFFC2C2C2),
            size: 22,
          ),
        ],
      ),
    );
  }
}
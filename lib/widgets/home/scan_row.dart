import 'package:flutter/material.dart';
import '../../models/scan_item.dart';

class ScanRow extends StatelessWidget {
  final ScanItem item;

  const ScanRow({
    super.key,
    required this.item,
  });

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
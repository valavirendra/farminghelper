import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../data/crop_data.dart';
import '../models/crop.dart';

class CropGuideScreen extends StatefulWidget {
  const CropGuideScreen({super.key});

  @override
  State<CropGuideScreen> createState() => _CropGuideScreenState();
}

class _CropGuideScreenState extends State<CropGuideScreen> {
  String _search = '';
  List<Crop> get _filtered => cropData
      .where((c) => c.name.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crop Guide 🌱'), elevation: 0),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF2E7D32),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              onChanged: (v) => setState(() => _search = v),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search crops...',
                hintStyle: const TextStyle(color: Colors.white60),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                filled: true,
                fillColor: Colors.white24,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _filtered.length,
              itemBuilder: (ctx, i) {
                final crop = _filtered[i];
                return _CropCard(crop: crop, index: i);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CropCard extends StatelessWidget {
  final Crop crop;
  final int index;
  const _CropCard({required this.crop, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: const Color(0xFF2E7D32).withOpacity(0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(child: Text(crop.emoji, style: const TextStyle(fontSize: 28))),
        ),
        title: Text(crop.name,
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(children: [
              const Icon(Icons.wb_sunny_outlined, size: 14, color: Colors.orange),
              const SizedBox(width: 4),
              Text(crop.season, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey[600])),
            ]),
            Row(children: [
              const Icon(Icons.timer_outlined, size: 14, color: Colors.blue),
              const SizedBox(width: 4),
              Text(crop.growthDuration, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey[600])),
            ]),
          ],
        ),
        trailing: const Icon(Icons.chevron_right, color: Color(0xFF2E7D32)),
        onTap: () => _showDetail(context, crop),
      ),
    )
        .animate(delay: Duration(milliseconds: 60 * index))
        .fadeIn(duration: 350.ms)
        .slideX(begin: 0.15, end: 0, duration: 350.ms, curve: Curves.easeOut);
  }

  void _showDetail(BuildContext context, Crop crop) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CropDetailSheet(crop: crop),
    );
  }
}

class _CropDetailSheet extends StatelessWidget {
  final Crop crop;
  const _CropDetailSheet({required this.crop});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      builder: (_, controller) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFFF1F8E9),
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: ListView(
          controller: controller,
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(crop.emoji, style: const TextStyle(fontSize: 48)),
                const SizedBox(width: 14),
                Text(
                  crop.name,
                  style: GoogleFonts.outfit(fontSize: 26, fontWeight: FontWeight.bold, color: const Color(0xFF1B5E20)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(crop.description, style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey[700], height: 1.6)),
            const SizedBox(height: 16),
            _InfoRow(icon: Icons.wb_sunny, label: 'Season', value: crop.season, color: Colors.orange),
            _InfoRow(icon: Icons.water_drop, label: 'Water Needs', value: crop.waterNeeds, color: Colors.blue),
            _InfoRow(icon: Icons.landscape, label: 'Soil Type', value: crop.soilType, color: Colors.brown),
            _InfoRow(icon: Icons.timer, label: 'Growth Duration', value: crop.growthDuration, color: Colors.purple),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF4CAF50).withOpacity(0.4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('💡 Farming Tips',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15, color: const Color(0xFF2E7D32))),
                  const SizedBox(height: 8),
                  Text(crop.tips, style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey[700], height: 1.6)),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _InfoRow({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey[500])),
              Text(value, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey[800])),
            ],
          ),
        ],
      ),
    );
  }
}

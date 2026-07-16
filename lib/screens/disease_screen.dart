import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DiseaseScreen extends StatelessWidget {
  const DiseaseScreen({super.key});

  static const _diseases = [
    _Disease(
      name: 'Early Blight',
      emoji: '🍂',
      crops: 'Tomato, Potato',
      symptoms: 'Dark brown spots with yellow rings on older leaves. Spots may have a target-like pattern.',
      prevention: 'Crop rotation, remove infected plant debris, avoid overhead irrigation.',
      treatment: 'Apply copper-based fungicides like Mancozeb. Remove affected leaves promptly.',
      color: Color(0xFFBF360C),
    ),
    _Disease(
      name: 'Powdery Mildew',
      emoji: '🌫️',
      crops: 'Wheat, Peas, Cucurbits',
      symptoms: 'White powdery coating on leaves and stems. Leaves may yellow and drop early.',
      prevention: 'Adequate plant spacing for air circulation. Avoid excess nitrogen fertilizer.',
      treatment: 'Spray Sulphur-based fungicides or Triadimefon (Bayleton). Remove affected leaves.',
      color: Color(0xFF6A1B9A),
    ),
    _Disease(
      name: 'Leaf Rust',
      emoji: '🌿',
      crops: 'Wheat, Barley',
      symptoms: 'Small, orange-brown pustules on upper leaf surface. Severe infection reduces yield significantly.',
      prevention: 'Plant rust-resistant varieties. Early sowing reduces risk. Destroy volunteer wheat.',
      treatment: 'Spray Propiconazole or Tebuconazole at first sign of disease.',
      color: Color(0xFFE65100),
    ),
    _Disease(
      name: 'Root Rot',
      emoji: '🪱',
      crops: 'Most crops',
      symptoms: 'Wilting despite adequate soil moisture. Brown, mushy roots. Yellowing of lower leaves.',
      prevention: 'Avoid waterlogged conditions. Use raised beds. Ensure proper drainage.',
      treatment: 'Drench soil with Metalaxyl or Carbendazim. Remove severely affected plants.',
      color: Color(0xFF4E342E),
    ),
    _Disease(
      name: 'Bacterial Blight',
      emoji: '💧',
      crops: 'Rice, Cotton, Soybean',
      symptoms: 'Water-soaked lesions on leaves that turn yellow then brown. Ooze from affected areas.',
      prevention: 'Use disease-free seeds. Avoid working in wet fields. Proper field sanitation.',
      treatment: 'Spray Copper oxychloride or Streptomycin sulfate. No direct cure — management is key.',
      color: Color(0xFF1565C0),
    ),
    _Disease(
      name: 'Downy Mildew',
      emoji: '🌧️',
      crops: 'Grapes, Cucumbers, Millet',
      symptoms: 'Yellow patches on upper leaf surface with grey-purple fungal growth underneath.',
      prevention: 'Improve air circulation. Avoid excessive moisture. Remove infected plant material.',
      treatment: 'Apply Fosetyl-Al or Dimethomorph fungicides. Repeat every 7–10 days.',
      color: Color(0xFF00695C),
    ),
    _Disease(
      name: 'Fusarium Wilt',
      emoji: '🥀',
      crops: 'Tomato, Banana, Cotton',
      symptoms: 'One-sided yellowing and wilting. Brown vascular discoloration in stem cross-section.',
      prevention: 'Use resistant varieties. Soil solarization. Crop rotation with non-host crops.',
      treatment: 'No effective chemical cure. Remove and destroy infected plants. Apply Trichoderma to soil.',
      color: Color(0xFFAD1457),
    ),
    _Disease(
      name: 'Aphid Infestation',
      emoji: '🐛',
      crops: 'Most crops',
      symptoms: 'Stunted growth, curled leaves, and sticky honeydew secretion. Sooty mold may develop.',
      prevention: 'Encourage natural predators (ladybugs). Reflective mulch deters aphids.',
      treatment: 'Spray Imidacloprid or Neem oil solution. Knock off with strong water spray.',
      color: Color(0xFF558B2F),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plant Diseases 🦠'), elevation: 0),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _diseases.length,
        itemBuilder: (ctx, i) => _DiseaseCard(disease: _diseases[i], index: i),
      ),
    );
  }
}

class _Disease {
  final String name;
  final String emoji;
  final String crops;
  final String symptoms;
  final String prevention;
  final String treatment;
  final Color color;
  const _Disease({
    required this.name,
    required this.emoji,
    required this.crops,
    required this.symptoms,
    required this.prevention,
    required this.treatment,
    required this.color,
  });
}

class _DiseaseCard extends StatefulWidget {
  final _Disease disease;
  final int index;
  const _DiseaseCard({required this.disease, required this.index});

  @override
  State<_DiseaseCard> createState() => _DiseaseCardState();
}

class _DiseaseCardState extends State<_DiseaseCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final d = widget.disease;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          onExpansionChanged: (v) => setState(() => _expanded = v),
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: d.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Text(d.emoji, style: const TextStyle(fontSize: 26))),
          ),
          title: Text(d.name,
              style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15, color: const Color(0xFF212121))),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text('Affects: ${d.crops}',
                style: GoogleFonts.outfit(fontSize: 12, color: d.color)),
          ),
          trailing: AnimatedRotation(
            turns: _expanded ? 0.5 : 0,
            duration: const Duration(milliseconds: 250),
            child: Icon(Icons.expand_more, color: d.color),
          ),
          children: [
            _SectionBlock(label: '🔍 Symptoms', content: d.symptoms, color: const Color(0xFFE3F2FD)),
            const SizedBox(height: 8),
            _SectionBlock(label: '🛡️ Prevention', content: d.prevention, color: const Color(0xFFE8F5E9)),
            const SizedBox(height: 8),
            _SectionBlock(label: '💊 Treatment', content: d.treatment, color: const Color(0xFFFFF3E0)),
          ],
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: 70 * widget.index))
        .fadeIn(duration: 350.ms)
        .slideY(begin: 0.1, end: 0, duration: 350.ms);
  }
}

class _SectionBlock extends StatelessWidget {
  final String label;
  final String content;
  final Color color;
  const _SectionBlock({required this.label, required this.content, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 4),
          Text(content,
              style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey[700], height: 1.5)),
        ],
      ),
    );
  }
}

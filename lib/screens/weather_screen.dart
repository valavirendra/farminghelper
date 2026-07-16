import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;

  final _seasons = [
    _Season(
      name: 'Summer',
      emoji: '🌞',
      months: 'March – May',
      color: const Color(0xFFFF6F00),
      gradient: [const Color(0xFFFF6F00), const Color(0xFFFFCA28)],
      tips: [
        _Tip('Irrigation', 'Irrigate early morning or evening to reduce evaporation loss.', Icons.water_drop),
        _Tip('Mulching', 'Apply straw or plastic mulch to retain soil moisture and keep roots cool.', Icons.grass),
        _Tip('Crop Choice', 'Summer vegetables like bitter gourd, bottle gourd, and okra thrive.', Icons.eco),
        _Tip('Pest Watch', 'High temperatures favor red spider mites and aphids. Scout regularly.', Icons.bug_report),
        _Tip('Shade Nets', 'Use 35–50% shade nets for nurseries and delicate crops.', Icons.wb_shade),
        _Tip('Harvest Time', 'Harvest in morning when temperatures are cool to maintain quality.', Icons.agriculture),
      ],
    ),
    _Season(
      name: 'Monsoon',
      emoji: '🌧️',
      months: 'June – September',
      color: const Color(0xFF1565C0),
      gradient: [const Color(0xFF1565C0), const Color(0xFF42A5F5)],
      tips: [
        _Tip('Kharif Sowing', 'Sow paddy, maize, soybean, and cotton at onset of monsoon.', Icons.grass),
        _Tip('Drainage', 'Ensure proper field drainage to prevent root rot and waterlogging.', Icons.water),
        _Tip('Fungal Alert', 'High humidity increases fungal disease risk. Apply preventive fungicides.', Icons.science),
        _Tip('Weed Control', 'Rains boost weed growth rapidly. Hand-weed or use herbicides early.', Icons.content_cut),
        _Tip('Avoid Spraying', 'Do not spray pesticides just before rain. Wait for dry days.', Icons.block),
        _Tip('Soil Erosion', 'Plant cover crops on slopes. Use bunds and trenches to prevent runoff.', Icons.landscape),
      ],
    ),
    _Season(
      name: 'Post-Monsoon',
      emoji: '🍂',
      months: 'October – November',
      color: const Color(0xFFBF360C),
      gradient: [const Color(0xFFBF360C), const Color(0xFFFF8A65)],
      tips: [
        _Tip('Kharif Harvest', 'Harvest maize, soybean, and paddy when moisture content is right.', Icons.agriculture),
        _Tip('Rabi Preparation', 'Plow and prepare fields for wheat, mustard, and chickpea sowing.', Icons.construction),
        _Tip('Soil Testing', 'Test soil pH and NPK levels before adding fertilizers for next season.', Icons.biotech),
        _Tip('Seed Treatment', 'Treat wheat and chickpea seeds with fungicide before sowing.', Icons.opacity),
        _Tip('Store Produce', 'Dry harvested grains to below 12% moisture before storage.', Icons.inventory),
        _Tip('Compost Making', 'Start compost pits using crop residue for next season\'s input.', Icons.recycling),
      ],
    ),
    _Season(
      name: 'Winter',
      emoji: '❄️',
      months: 'December – February',
      color: const Color(0xFF1A237E),
      gradient: [const Color(0xFF1A237E), const Color(0xFF5C6BC0)],
      tips: [
        _Tip('Frost Protection', 'Cover sensitive crops with polythene sheets on cold nights.', Icons.ac_unit),
        _Tip('Irrigation Timing', 'Irrigate in the morning when temperatures start rising.', Icons.water_drop),
        _Tip('Rabi Crops', 'Wheat, mustard, and peas are actively growing — monitor closely.', Icons.eco),
        _Tip('Pest Management', 'Aphids and whitefly are active in mild winters. Monitor and spray.', Icons.bug_report),
        _Tip('Fertilization', 'Apply top-dress nitrogen to wheat at tillering stage.', Icons.science),
        _Tip('Pre-harvest', 'Stop irrigation 10–15 days before wheat harvest for proper maturity.', Icons.timer),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: _seasons.length, vsync: this);
    // Set initial tab to current season
    final month = DateTime.now().month;
    if (month >= 6 && month <= 9) _tab.index = 1;
    else if (month >= 10 && month <= 11) _tab.index = 2;
    else if (month == 12 || month <= 2) _tab.index = 3;
    else _tab.index = 0;
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Tips 🌤️'),
        bottom: TabBar(
          controller: _tab,
          isScrollable: true,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold),
          tabs: _seasons.map((s) => Tab(text: '${s.emoji} ${s.name}')).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: _seasons.map((s) => _SeasonView(season: s)).toList(),
      ),
    );
  }
}

class _Season {
  final String name;
  final String emoji;
  final String months;
  final Color color;
  final List<Color> gradient;
  final List<_Tip> tips;
  const _Season({required this.name, required this.emoji, required this.months, required this.color, required this.gradient, required this.tips});
}

class _Tip {
  final String title;
  final String content;
  final IconData icon;
  const _Tip(this.title, this.content, this.icon);
}

class _SeasonView extends StatelessWidget {
  final _Season season;
  const _SeasonView({required this.season});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: season.gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Text(season.emoji, style: const TextStyle(fontSize: 52)),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(season.name, style: GoogleFonts.outfit(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  Text(season.months, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text('${season.tips.length} tips for farmers', style: GoogleFonts.outfit(color: Colors.white60, fontSize: 12)),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.1),
        const SizedBox(height: 16),
        ...season.tips.asMap().entries.map((e) => _TipCard(tip: e.value, color: season.color, index: e.key)),
      ],
    );
  }
}

class _TipCard extends StatelessWidget {
  final _Tip tip;
  final Color color;
  final int index;
  const _TipCard({required this.tip, required this.color, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(tip.icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tip.title, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 3),
                  Text(tip.content, style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey[600], height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: Duration(milliseconds: 60 * index)).fadeIn(duration: 300.ms).slideX(begin: 0.1);
  }
}

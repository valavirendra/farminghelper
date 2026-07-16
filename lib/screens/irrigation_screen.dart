import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class IrrigationScreen extends StatelessWidget {
  const IrrigationScreen({super.key});

  static const _techniques = [
    _Technique(
      name: 'Drip Irrigation',
      emoji: '💧',
      color: Color(0xFF1565C0),
      efficiency: 90,
      description: 'Water is delivered directly to the root zone through a network of tubes and emitters. Highly efficient and reduces weed growth.',
      bestFor: ['Vegetables', 'Fruits', 'Orchards', 'Row crops'],
      pros: ['Saves 40–60% water', 'Reduces disease (dry leaves)', 'Soil stays aerated', 'Can be automated'],
      cons: ['High initial cost', 'Emitters can clog', 'Requires filtration'],
    ),
    _Technique(
      name: 'Sprinkler Irrigation',
      emoji: '🚿',
      color: Color(0xFF00838F),
      efficiency: 75,
      description: 'Water is sprayed over the crop like rain through a system of pipes and rotating sprinkler heads.',
      bestFor: ['Wheat', 'Maize', 'Lawn', 'Groundnut'],
      pros: ['Good land coverage', 'Suitable for uneven fields', 'Controls microclimate'],
      cons: ['Costly on windy days', 'Not ideal for fruit crops (disease risk)', 'High energy use'],
    ),
    _Technique(
      name: 'Flood Irrigation',
      emoji: '🌊',
      color: Color(0xFF2979FF),
      efficiency: 45,
      description: 'Water is released across the entire field in a controlled flood. Traditional and simple method widely used for paddy.',
      bestFor: ['Paddy (Rice)', 'Sugarcane', 'Wheat'],
      pros: ['Low cost', 'No equipment needed', 'Effective for paddy'],
      cons: ['Very high water waste', 'Prone to waterlogging', 'Not suitable for sloped land'],
    ),
    _Technique(
      name: 'Furrow Irrigation',
      emoji: '🫳',
      color: Color(0xFF558B2F),
      efficiency: 60,
      description: 'Small channels (furrows) are made between crop rows and water flows through them by gravity.',
      bestFor: ['Maize', 'Cotton', 'Potato', 'Soybean'],
      pros: ['Simple to implement', 'Low cost', 'Good for row crops'],
      cons: ['Uneven distribution', 'Water lost to evaporation', 'Requires level land'],
    ),
    _Technique(
      name: 'Sub-surface Irrigation',
      emoji: '⬇️',
      color: Color(0xFF6A1B9A),
      efficiency: 95,
      description: 'Pipes or tubes are buried underground to deliver water below the soil surface directly to the root zone.',
      bestFor: ['Orchards', 'High-value crops', 'Arid regions'],
      pros: ['Highest water efficiency', 'No surface evaporation', 'Long lifespan'],
      cons: ['Very high installation cost', 'Difficult to maintain', 'Requires clean water'],
    ),
  ];

  static const _requirements = [
    _WaterReq('Rice', '🌿', 'High', '1200–2000 mm', Color(0xFF1565C0)),
    _WaterReq('Sugarcane', '🎋', 'Very High', '1500–2500 mm', Color(0xFF0277BD)),
    _WaterReq('Banana', '🍌', 'High', '1200–2200 mm', Color(0xFF00838F)),
    _WaterReq('Cotton', '🌸', 'Moderate', '700–1200 mm', Color(0xFF2E7D32)),
    _WaterReq('Maize', '🌽', 'Moderate', '500–800 mm', Color(0xFF558B2F)),
    _WaterReq('Wheat', '🌾', 'Moderate', '450–650 mm', Color(0xFF827717)),
    _WaterReq('Potato', '🥔', 'Moderate', '500–700 mm', Color(0xFF6D4C41)),
    _WaterReq('Onion', '🧅', 'Low–Mod', '350–550 mm', Color(0xFFAD1457)),
    _WaterReq('Tomato', '🍅', 'Moderate', '400–600 mm', Color(0xFFC62828)),
    _WaterReq('Chickpea', '🫘', 'Low', '300–400 mm', Color(0xFFBF360C)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Irrigation Tips 💧'), elevation: 0),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Irrigation Techniques',
            style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF1B5E20)),
          ),
          const SizedBox(height: 12),
          ..._techniques.asMap().entries.map((e) => _TechCard(tech: e.value, index: e.key)),
          const SizedBox(height: 20),
          Text(
            'Water Requirements by Crop',
            style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF1B5E20)),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 2))],
            ),
            child: Column(
              children: _requirements.asMap().entries.map((e) {
                final req = e.value;
                final isLast = e.key == _requirements.length - 1;
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    border: isLast ? null : const Border(bottom: BorderSide(color: Color(0xFFF1F8E9), width: 1)),
                  ),
                  child: Row(
                    children: [
                      Text(req.emoji, style: const TextStyle(fontSize: 22)),
                      const SizedBox(width: 12),
                      Expanded(child: Text(req.name, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14))),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: req.color.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(req.level, style: GoogleFonts.outfit(fontSize: 11, color: req.color, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 8),
                      Text(req.amount, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey[600])),
                    ],
                  ),
                );
              }).toList(),
            ),
          ).animate().fadeIn(delay: 400.ms, duration: 400.ms),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _Technique {
  final String name;
  final String emoji;
  final Color color;
  final int efficiency;
  final String description;
  final List<String> bestFor;
  final List<String> pros;
  final List<String> cons;
  const _Technique({required this.name, required this.emoji, required this.color, required this.efficiency, required this.description, required this.bestFor, required this.pros, required this.cons});
}

class _WaterReq {
  final String name;
  final String emoji;
  final String level;
  final String amount;
  final Color color;
  const _WaterReq(this.name, this.emoji, this.level, this.amount, this.color);
}

class _TechCard extends StatefulWidget {
  final _Technique tech;
  final int index;
  const _TechCard({required this.tech, required this.index});

  @override
  State<_TechCard> createState() => _TechCardState();
}

class _TechCardState extends State<_TechCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.tech;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Text(t.emoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.name, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: t.efficiency / 100,
                                  backgroundColor: t.color.withOpacity(0.12),
                                  valueColor: AlwaysStoppedAnimation(t.color),
                                  minHeight: 6,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text('${t.efficiency}%', style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold, color: t.color)),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text('Water Efficiency', style: GoogleFonts.outfit(fontSize: 10, color: Colors.grey[500])),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: Icon(Icons.expand_more, color: t.color),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.description, style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey[700], height: 1.5)),
                  const SizedBox(height: 10),
                  _MiniSection('✅ Best For', t.bestFor, Colors.green),
                  const SizedBox(height: 6),
                  _MiniSection('👍 Pros', t.pros, Colors.blue),
                  const SizedBox(height: 6),
                  _MiniSection('👎 Cons', t.cons, Colors.red),
                ],
              ),
            ),
            crossFadeState: _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    )
        .animate(delay: Duration(milliseconds: 70 * widget.index))
        .fadeIn(duration: 350.ms)
        .slideY(begin: 0.1, end: 0, duration: 350.ms);
  }
}

class _MiniSection extends StatelessWidget {
  final String label;
  final List<String> items;
  final Color color;
  const _MiniSection(this.label, this.items, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 12, color: color)),
        const SizedBox(height: 4),
        ...items.map((i) => Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.circle, size: 6, color: color),
                  const SizedBox(width: 6),
                  Expanded(child: Text(i, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey[600]))),
                ],
              ),
            )),
      ],
    );
  }
}

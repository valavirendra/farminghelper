import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late int _selectedMonth;
  final _scrollController = ScrollController();

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  static const _monthEmojis = ['❄️', '🥶', '🌸', '☀️', '🌞', '🌧️', '⛈️', '🌧️', '🌤️', '🍂', '🍁', '❄️'];

  static const _calData = {
    1: _MonthData('January', 'Rabi Growing Season',
        sow: ['Vegetables (spring prep): Radish, Carrot, Spinach'],
        harvest: ['Wheat (late sown)', 'Mustard', 'Potato in mild areas'],
        activities: ['Apply top-dress nitrogen to wheat', 'Protect crops from overnight frost', 'Prepare compost for upcoming season']),
    2: _MonthData('February', 'Late Rabi / Harvest Prep',
        sow: ['Okra (in warm areas)', 'Cucumbers (in pots)'],
        harvest: ['Mustard', 'Chickpea', 'Peas'],
        activities: ['Harvest mustard when 75% pods turn yellow', 'Plan Kharif crop selection', 'Service tractors and equipment']),
    3: _MonthData('March', 'Rabi Harvest & Summer Sowing',
        sow: ['Watermelon', 'Muskmelon', 'Bottle gourd', 'Bitter gourd'],
        harvest: ['Wheat', 'Barley', 'Sunflower early crop'],
        activities: ['Harvest wheat at golden maturity', 'Deep plow fields after harvest', 'Soil test for Kharif planning']),
    4: _MonthData('April', 'Summer Crop Growing',
        sow: ['Okra', 'Maize (early Kharif)', 'Moong bean'],
        harvest: ['Summer vegetables begin', 'Wheat (late harvest)'],
        activities: ['Increase irrigation frequency', 'Apply potassium to summer crops', 'Install shade nets for nurseries']),
    5: _MonthData('May', 'Pre-Monsoon Preparation',
        sow: ['Paddy seeds in nursery', 'Maize', 'Groundnut'],
        harvest: ['Onion', 'Garlic', 'Mango season begins'],
        activities: ['Prepare paddy nursery beds', 'Apply green manure crops', 'Service irrigation pumps']),
    6: _MonthData('June', 'Kharif Season Begins',
        sow: ['Paddy transplanting', 'Maize', 'Soybean', 'Cotton', 'Groundnut'],
        harvest: ['Garlic', 'Early mangoes', 'Summer vegetables'],
        activities: ['Sow Kharif crops at first rains', 'Apply DAP and Urea at sowing', 'Set up field bunds for water conservation']),
    7: _MonthData('July', 'Peak Kharif Growth',
        sow: ['Second sowing of maize if first failed', 'Leafy vegetables'],
        harvest: ['Early maize', 'Cowpea'],
        activities: ['Weed control in paddy and maize', 'Foliar spray of micronutrients', 'Monitor for stem borer in paddy']),
    8: _MonthData('August', 'Kharif Crop Care',
        sow: ['Radish', 'Spinach', 'Fenugreek (late monsoon)'],
        harvest: ['Early paddy varieties', 'Ridge gourd', 'Okra'],
        activities: ['Top-dress nitrogen in paddy', 'Drain excess water from fields', 'Scout for blast disease in paddy']),
    9: _MonthData('September', 'Kharif Harvest & Rabi Prep',
        sow: ['Rabi vegetables: Cauliflower, Cabbage transplants', 'Garlic'],
        harvest: ['Soybean', 'Maize', 'Medium-duration paddy'],
        activities: ['Harvest maize and soybean at 15–18% moisture', 'Deep plow for Rabi', 'Order Rabi seeds and fertilizers']),
    10: _MonthData('October', 'Rabi Sowing Begins',
        sow: ['Wheat (timely sowing)', 'Mustard', 'Chickpea', 'Lentil'],
        harvest: ['Late Kharif paddy', 'Cotton first picking', 'Sugarcane begins'],
        activities: ['Treat wheat seeds with Thiram', 'Apply basal dose fertilizer', 'Maintain soil moisture for germination']),
    11: _MonthData('November', 'Main Rabi Season',
        sow: ['Late wheat varieties', 'Potato', 'Onion transplanting'],
        harvest: ['Cotton (continued picking)', 'Sugarcane'],
        activities: ['Irrigate wheat at crown root initiation', 'Earthing up for potato', 'Monitor for aphids in mustard']),
    12: _MonthData('December', 'Rabi Growing & Winter Care',
        sow: ['Spring onion', 'Peas', 'Coriander'],
        harvest: ['Early potato', 'Coriander', 'Spinach'],
        activities: ['Protect crops from heavy frost', 'Apply potassium to wheat', 'Plan crop insurance for next season']),
  };

  @override
  void initState() {
    super.initState();
    _selectedMonth = DateTime.now().month;
  }

  @override
  Widget build(BuildContext context) {
    final data = _calData[_selectedMonth]!;
    return Scaffold(
      appBar: AppBar(title: const Text('Farming Calendar 📅'), elevation: 0),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF2E7D32),
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              itemCount: 12,
              itemBuilder: (ctx, i) {
                final selected = _selectedMonth == i + 1;
                return GestureDetector(
                  onTap: () => setState(() => _selectedMonth = i + 1),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: selected ? Colors.white : Colors.white38),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(_monthEmojis[i], style: const TextStyle(fontSize: 14)),
                        Text(
                          _months[i],
                          style: GoogleFonts.outfit(
                            color: selected ? const Color(0xFF2E7D32) : Colors.white,
                            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              key: ValueKey(_selectedMonth),
              children: [
                Row(
                  children: [
                    Text(_monthEmojis[_selectedMonth - 1], style: const TextStyle(fontSize: 32)),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data.month, style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFF1B5E20))),
                        Text(data.season, style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey[600])),
                      ],
                    ),
                  ],
                ).animate().fadeIn(duration: 300.ms),
                const SizedBox(height: 16),
                _CalSection(
                  emoji: '🌱',
                  title: 'What to Sow',
                  items: data.sow,
                  color: const Color(0xFF43A047),
                  bgColor: const Color(0xFFE8F5E9),
                ).animate().fadeIn(delay: 100.ms, duration: 300.ms).slideY(begin: 0.1),
                const SizedBox(height: 12),
                _CalSection(
                  emoji: '🚜',
                  title: 'What to Harvest',
                  items: data.harvest,
                  color: const Color(0xFFFF8F00),
                  bgColor: const Color(0xFFFFF8E1),
                ).animate().fadeIn(delay: 150.ms, duration: 300.ms).slideY(begin: 0.1),
                const SizedBox(height: 12),
                _CalSection(
                  emoji: '📋',
                  title: 'Key Activities',
                  items: data.activities,
                  color: const Color(0xFF1565C0),
                  bgColor: const Color(0xFFE3F2FD),
                ).animate().fadeIn(delay: 200.ms, duration: 300.ms).slideY(begin: 0.1),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthData {
  final String month;
  final String season;
  final List<String> sow;
  final List<String> harvest;
  final List<String> activities;
  const _MonthData(this.month, this.season, {required this.sow, required this.harvest, required this.activities});
}

class _CalSection extends StatelessWidget {
  final String emoji;
  final String title;
  final List<String> items;
  final Color color;
  final Color bgColor;
  const _CalSection({required this.emoji, required this.title, required this.items, required this.color, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15, color: color)),
            ],
          ),
          const SizedBox(height: 10),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.circle, size: 8, color: color),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item, style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey[700]))),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

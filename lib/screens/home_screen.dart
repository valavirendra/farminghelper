import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final hour = now.hour;
    String greeting;
    if (hour < 12) {
      greeting = 'Good Morning';
    } else if (hour < 17) {
      greeting = 'Good Afternoon';
    } else {
      greeting = 'Good Evening';
    }

    final features = [
      _Feature('Crop Guide', '🌱', 'Learn about crops', const Color(0xFF43A047), '/crops'),
      _Feature('Plant Diseases', '🦠', 'Identify & treat diseases', const Color(0xFFE53935), '/diseases'),
      _Feature('Weather Tips', '🌤️', 'Season-wise guidance', const Color(0xFF1E88E5), '/weather'),
      _Feature('Market Prices', '📈', 'Live price tracker', const Color(0xFFFF8F00), '/market'),
      _Feature('Farm Calendar', '📅', 'Monthly activity guide', const Color(0xFF8E24AA), '/calendar'),
      _Feature('Irrigation', '💧', 'Water-saving techniques', const Color(0xFF00ACC1), '/irrigation'),
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        Row(
                          children: [
                            const Text('🌾', style: TextStyle(fontSize: 36)),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  greeting + ', Farmer!',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  'FarmEase',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '🌿 Your Smart Farming Companion',
                            style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              title: Text('FarmEase', style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold)),
              collapseMode: CollapseMode.parallax,
            ),
            backgroundColor: const Color(0xFF2E7D32),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Season card
                  _SeasonBanner(),
                  const SizedBox(height: 20),
                  Text(
                    'What do you need today?',
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1B5E20),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.15,
                    ),
                    itemCount: features.length,
                    itemBuilder: (ctx, i) {
                      return _FeatureCard(feature: features[i], index: i);
                    },
                  ),
                  const SizedBox(height: 20),
                  _QuickTip(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Feature {
  final String title;
  final String emoji;
  final String subtitle;
  final Color color;
  final String route;
  const _Feature(this.title, this.emoji, this.subtitle, this.color, this.route);
}

class _FeatureCard extends StatelessWidget {
  final _Feature feature;
  final int index;
  const _FeatureCard({required this.feature, required this.index});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, feature.route),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [feature.color.withOpacity(0.12), feature.color.withOpacity(0.03)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: feature.color.withOpacity(0.25), width: 1.5),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: feature.color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(feature.emoji, style: const TextStyle(fontSize: 26)),
              ),
              const Spacer(),
              Text(
                feature.title,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: const Color(0xFF1B5E20),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                feature.subtitle,
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      )
          .animate(delay: Duration(milliseconds: 80 * index))
          .fadeIn(duration: 400.ms)
          .slideY(begin: 0.2, end: 0, duration: 400.ms, curve: Curves.easeOut),
    );
  }
}

class _SeasonBanner extends StatelessWidget {
  String _getSeason() {
    final month = DateTime.now().month;
    if (month >= 3 && month <= 5) return 'Summer 🌞';
    if (month >= 6 && month <= 9) return 'Monsoon 🌧️';
    if (month >= 10 && month <= 11) return 'Post-Monsoon 🍂';
    return 'Winter ❄️';
  }

  String _getSeasonTip() {
    final month = DateTime.now().month;
    if (month >= 3 && month <= 5) return 'Best time to harvest Rabi crops. Prepare fields for Kharif.';
    if (month >= 6 && month <= 9) return 'Ideal for sowing paddy, maize, cotton & soybean.';
    if (month >= 10 && month <= 11) return 'Harvest Kharif crops. Sow Rabi crops like wheat and mustard.';
    return 'Rabi crops like wheat & potato are growing. Protect from frost.';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF33691E), Color(0xFF558B2F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF33691E).withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Season',
                  style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
                ),
                Text(
                  _getSeason(),
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _getSeasonTip(),
                  style: GoogleFonts.outfit(color: Colors.white.withOpacity(0.85), fontSize: 12),
                ),
              ],
            ),
          ),
          const Text('🌱', style: TextStyle(fontSize: 48)),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.1, end: 0);
  }
}

class _QuickTip extends StatelessWidget {
  final tips = const [
    '💡 Rotate crops every season to maintain soil health.',
    '💡 Use compost and organic matter to enrich soil naturally.',
    '💡 Test your soil pH before choosing crops for the season.',
    '💡 Drip irrigation can save up to 50% water vs flood irrigation.',
    '💡 Always use certified seeds for better yield and disease resistance.',
  ];

  @override
  Widget build(BuildContext context) {
    final tip = tips[DateTime.now().day % tips.length];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFCC02), width: 1.5),
      ),
      child: Row(
        children: [
          const Text('🌟', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tip of the Day',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: const Color(0xFFE65100),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tip,
                  style: GoogleFonts.outfit(fontSize: 13, color: Colors.brown[700]),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms, duration: 500.ms);
  }
}

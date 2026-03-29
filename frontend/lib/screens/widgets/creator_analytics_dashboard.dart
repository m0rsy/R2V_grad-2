import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class CreatorAnalyticsDashboard extends StatefulWidget {
  const CreatorAnalyticsDashboard({super.key});

  @override
  State<CreatorAnalyticsDashboard> createState() => _CreatorAnalyticsDashboardState();
}

class _CreatorAnalyticsDashboardState extends State<CreatorAnalyticsDashboard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _metricsFade;
  late Animation<Offset> _metricsSlide;
  late Animation<double> _chartsFade;
  late Animation<Offset> _chartsSlide;
  late Animation<double> _listsFade;
  late Animation<Offset> _listsSlide;

  int _touchedPieIndex = -1;

  final List<Map<String, String>> _mockGigs = [
    {
      "image": "https://images.unsplash.com/photo-1550745165-9bc0b252726f?q=80&w=200&auto=format&fit=crop",
      "title": "Custom Cyberpunk Avatars",
      "views": "4.2K VIEWS",
      "sales": "22 SALES",
      "price": "\$249",
    },
    {
      "image": "https://images.unsplash.com/photo-1544256718-3baf237f3942?q=80&w=200&auto=format&fit=crop",
      "title": "Hover-Bike Concept Rig",
      "views": "3.1K VIEWS",
      "sales": "14 SALES",
      "price": "\$580",
    },
    {
      "image": "https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?q=80&w=200&auto=format&fit=crop",
      "title": "Modular Sci-Fi Street Kit",
      "views": "2.8K VIEWS",
      "sales": "38 SALES",
      "price": "\$120",
    },
  ];

  @override
  void initState() {
    super.initState();
    // 1200ms orchestrates the full waterfall cascade
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

    // Stagger 1 (Top Row)
    _metricsFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.4, curve: Curves.easeOut)));
    _metricsSlide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.4, curve: Curves.easeOut)));

    // Stagger 2 (Charts)
    _chartsFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.6, curve: Curves.easeOut)));
    _chartsSlide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.6, curve: Curves.easeOut)));

    // Stagger 3 (Lists)
    _listsFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.9, curve: Curves.easeOut)));
    _listsSlide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.9, curve: Curves.easeOut)));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _shuffleGigs() {
    setState(() {
      _mockGigs.shuffle();
    });
  }

  void _showClientDirectorySnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          "Routing to Full Client Directory...",
          style: TextStyle(fontFamily: 'Inter', color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF15131D),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.white.withOpacity(0.1)),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Text(
            "Analytics Overview",
            style: TextStyle(
              fontFamily: 'Inter',
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Track your creative impact and financial growth across the R2V Studio ecosystem.",
            style: TextStyle(
              fontFamily: 'Inter',
              color: Color(0xFF9CA3AF),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 48),

          // Top Metrics Row
          FadeTransition(
            opacity: _metricsFade,
            child: SlideTransition(
              position: _metricsSlide,
              child: Row(
                children: [
                  Expanded(
                    child: _buildMetricCard(
                      icon: Icons.payments_rounded,
                      iconColor: const Color(0xFF9333EA),
                      title: "TOTAL EARNINGS",
                      value: "\$42,850.00",
                      trend: "+12.5%",
                      isPositive: true,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: _buildMetricCard(
                      icon: Icons.assignment_rounded,
                      iconColor: const Color(0xFFE879F9),
                      title: "ACTIVE ORDERS",
                      value: "14",
                      trend: "Steady",
                      isPositive: null,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: _buildMetricCard(
                      icon: Icons.check_circle_rounded,
                      iconColor: const Color(0xFF9333EA),
                      title: "COMPLETED",
                      value: "186",
                      trend: "+4",
                      isPositive: true,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: _buildMetricCard(
                      icon: Icons.visibility_rounded,
                      iconColor: const Color(0xFF9333EA),
                      title: "PROFILE VIEWS",
                      value: "12.4K",
                      trend: "-2.1%",
                      isPositive: false,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Dashboard Charts Row
          FadeTransition(
            opacity: _chartsFade,
            child: SlideTransition(
              position: _chartsSlide,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Line Chart
                  Expanded(
                    flex: 15,
                    child: Container(
                      height: 380,
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: const Color(0xFF15131D),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white.withOpacity(0.05)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Revenue Over Time",
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: const [
                                    Text(
                                      "Last 6 Months",
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        color: Color(0xFF9CA3AF),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Icon(Icons.keyboard_arrow_down, color: Color(0xFF9CA3AF), size: 16),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 48),
                          Expanded(child: _buildLineChart()),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),

                  // Donut Chart
                  Expanded(
                    flex: 9,
                    child: Container(
                      height: 380,
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: const Color(0xFF15131D),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white.withOpacity(0.05)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Earnings by Category",
                            style: TextStyle(
                              fontFamily: 'Inter',
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 32),
                          Expanded(child: _buildPieChart()),
                          const SizedBox(height: 24),
                          _buildLegendItem(color: const Color(0xFFA855F7), label: "Avatars", value: "45%"),
                          const SizedBox(height: 12),
                          _buildLegendItem(color: const Color(0xFFC084FC), label: "Vehicles", value: "32%"),
                          const SizedBox(height: 12),
                          _buildLegendItem(color: const Color(0xFFE879F9), label: "Environments", value: "23%"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Detailed Lists Row
          FadeTransition(
            opacity: _listsFade,
            child: SlideTransition(
              position: _listsSlide,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Clients
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: const Color(0xFF15131D),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white.withOpacity(0.05)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Top Clients",
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              MouseRegion(
                                cursor: SystemMouseCursors.click,
                                child: GestureDetector(
                                  onTap: _showClientDirectorySnackbar,
                                  child: const Text(
                                    "VIEW ALL",
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      color: Color(0xFFA855F7),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          _buildClientTile(
                            avatar: "https://images.unsplash.com/photo-1560250097-0b93528c311a?q=80&w=150&auto=format&fit=crop",
                            name: "Nebula Systems",
                            role: "Enterprise Partner",
                            earnings: "\$12,400",
                            projects: "8 PROJECTS",
                          ),
                          const SizedBox(height: 24),
                          _buildClientTile(
                            avatar: "https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=150&auto=format&fit=crop",
                            name: "Elena Vance",
                            role: "Creative Director",
                            earnings: "\$8,920",
                            projects: "3 PROJECTS",
                          ),
                          const SizedBox(height: 24),
                          _buildClientTile(
                            avatar: "https://images.unsplash.com/photo-1622253692010-333f2da6031d?q=80&w=150&auto=format&fit=crop",
                            name: "Aura Labs",
                            role: "Recurring Client",
                            earnings: "\$5,150",
                            projects: "5 PROJECTS",
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),

                  // Most Viewed Gigs
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: const Color(0xFF15131D),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white.withOpacity(0.05)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Most Viewed Gigs",
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Row(
                                children: [
                                  Material(
                                    color: Colors.black.withOpacity(0.3),
                                    shape: const CircleBorder(),
                                    child: InkWell(
                                      onTap: _shuffleGigs,
                                      customBorder: const CircleBorder(),
                                      child: const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Icon(Icons.chevron_left, color: Color(0xFF6B7280), size: 16),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Material(
                                    color: Colors.black.withOpacity(0.3),
                                    shape: const CircleBorder(),
                                    child: InkWell(
                                      onTap: _shuffleGigs,
                                      customBorder: const CircleBorder(),
                                      child: const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Icon(Icons.chevron_right, color: Color(0xFF6B7280), size: 16),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          _buildGigTile(
                            image: _mockGigs[0]["image"]!,
                            title: _mockGigs[0]["title"]!,
                            views: _mockGigs[0]["views"]!,
                            sales: _mockGigs[0]["sales"]!,
                            price: _mockGigs[0]["price"]!,
                          ),
                          const SizedBox(height: 24),
                          _buildGigTile(
                            image: _mockGigs[1]["image"]!,
                            title: _mockGigs[1]["title"]!,
                            views: _mockGigs[1]["views"]!,
                            sales: _mockGigs[1]["sales"]!,
                            price: _mockGigs[1]["price"]!,
                          ),
                          const SizedBox(height: 24),
                          _buildGigTile(
                            image: _mockGigs[2]["image"]!,
                            title: _mockGigs[2]["title"]!,
                            views: _mockGigs[2]["views"]!,
                            sales: _mockGigs[2]["sales"]!,
                            price: _mockGigs[2]["price"]!,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
    required String trend,
    required bool? isPositive,
  }) {
    Color trendColor = const Color(0xFF9CA3AF);
    if (isPositive == true) trendColor = const Color(0xFFA855F7);
    if (isPositive == false) trendColor = const Color(0xFFE879F9);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF15131D),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              Row(
                children: [
                  if (trend != "Steady")
                    Icon(
                      isPositive == true ? Icons.trending_up : Icons.trending_down,
                      color: trendColor,
                      size: 16,
                    ),
                  if (trend != "Steady") const SizedBox(width: 4),
                  Text(
                    trend,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color: trendColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Inter',
              color: Color(0xFF6B7280),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Inter',
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLineChart() {
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: false),
        lineTouchData: LineTouchData(
          handleBuiltInTouches: true,
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((LineBarSpot touchedSpot) {
                return LineTooltipItem(
                  "\$${(touchedSpot.y * 1000).toStringAsFixed(0)}",
                  const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                );
              }).toList();
            },
          ),
        ),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const style = TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 10,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                );
                Widget text;
                switch (value.toInt()) {
                  case 0: text = const Text('JAN', style: style); break;
                  case 1: text = const Text('FEB', style: style); break;
                  case 2: text = const Text('MAR', style: style); break;
                  case 3: text = const Text('APR', style: style); break;
                  case 4: text = const Text('MAY', style: style); break;
                  case 5: text = const Text('JUN', style: style); break;
                  default: text = const Text(''); break;
                }
                return Padding(padding: const EdgeInsets.only(top: 10.0), child: text);
              },
              interval: 1,
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: const [
              FlSpot(0, 3),
              FlSpot(1, 3.2),
              FlSpot(2, 4.5),
              FlSpot(3, 4.1),
              FlSpot(4, 5.8),
              FlSpot(5, 5.0),
            ],
            isCurved: true,
            color: const Color(0xFFA855F7),
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              checkToShowDot: (spot, barData) => true,
              getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                radius: 4,
                color: Colors.white,
                strokeWidth: 2,
                strokeColor: const Color(0xFFA855F7),
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFA855F7).withOpacity(0.3),
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  Widget _buildPieChart() {
    return Stack(
      children: [
        PieChart(
          PieChartData(
            pieTouchData: PieTouchData(
              touchCallback: (FlTouchEvent event, pieTouchResponse) {
                setState(() {
                  if (!event.isInterestedForInteractions ||
                      pieTouchResponse == null ||
                      pieTouchResponse.touchedSection == null) {
                    _touchedPieIndex = -1;
                    return;
                  }
                  _touchedPieIndex = pieTouchResponse.touchedSection!.touchedSectionIndex;
                });
              },
            ),
            sectionsSpace: 4,
            centerSpaceRadius: 60,
            sections: [
              PieChartSectionData(
                color: const Color(0xFFA855F7), // Avatars
                value: 45,
                title: '',
                radius: _touchedPieIndex == 0 ? 18 : 12,
              ),
              PieChartSectionData(
                color: const Color(0xFFC084FC), // Vehicles
                value: 32,
                title: '',
                radius: _touchedPieIndex == 1 ? 18 : 12,
              ),
              PieChartSectionData(
                color: const Color(0xFFE879F9), // Environments
                value: 23,
                title: '',
                radius: _touchedPieIndex == 2 ? 18 : 12,
              ),
            ],
          ),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        ),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                "\$42.8k",
                style: TextStyle(
                  fontFamily: 'Inter',
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "TOTAL",
                style: TextStyle(
                  fontFamily: 'Inter',
                  color: Color(0xFF6B7280),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem({required Color color, required String label, required String value}) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            color: Color(0xFF9CA3AF),
            fontSize: 13,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Inter',
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildClientTile({
    required String avatar,
    required String name,
    required String role,
    required String earnings,
    required String projects,
  }) {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage(avatar),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontFamily: 'Inter',
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              role,
              style: const TextStyle(
                fontFamily: 'Inter',
                color: Color(0xFF6B7280),
                fontSize: 12,
              ),
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              earnings,
              style: const TextStyle(
                fontFamily: 'Inter',
                color: Color(0xFFA855F7),
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              projects,
              style: const TextStyle(
                fontFamily: 'Inter',
                color: Color(0xFF6B7280),
                fontSize: 10,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGigTile({
    required String image,
    required String title,
    required String views,
    required String sales,
    required String price,
  }) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            image,
            width: 60,
            height: 48,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 60,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1825),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: const Icon(Icons.image_not_supported, color: Color(0xFF6B7280), size: 18),
              );
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.visibility_outlined, color: Color(0xFF9CA3AF), size: 12),
                  const SizedBox(width: 4),
                  Text(
                    views,
                    style: const TextStyle(
                      fontFamily: 'Inter', 
                      color: Color(0xFF9CA3AF), 
                      fontSize: 10, 
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.shopping_cart_outlined, color: Color(0xFF9CA3AF), size: 12),
                  const SizedBox(width: 4),
                  Text(
                    sales,
                    style: const TextStyle(
                      fontFamily: 'Inter', 
                      color: Color(0xFF9CA3AF), 
                      fontSize: 10, 
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Text(
          price,
          style: const TextStyle(
            fontFamily: 'Inter',
            color: Color(0xFFA855F7), // Neon purple
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

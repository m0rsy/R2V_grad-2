import 'package:flutter/material.dart';
import 'widgets/web_top_bar.dart';
import 'widgets/freelance_hero_section.dart';
import 'widgets/trending_specialist_card.dart';
import 'widgets/discover_artist_card.dart';
import 'widgets/creator_analytics_dashboard.dart';
import 'widgets/creator_wallet_dashboard.dart';
import 'widgets/creator_order_management.dart';

class FreelanceHubScreen extends StatefulWidget {
  const FreelanceHubScreen({super.key});

  @override
  State<FreelanceHubScreen> createState() => _FreelanceHubScreenState();
}

class _FreelanceHubScreenState extends State<FreelanceHubScreen> {
  int _activeView = 0; // 0 = Discovery Hub, 1 = Analytics Dashboard, 2 = Wallet

  @override
  void initState() {
    super.initState();
    _activeView = 0; // Explicit force default to Marketplace
  }

  final List<Map<String, dynamic>> trendingSpecialists = [
    {
      "heroImage": "https://images.unsplash.com/photo-1620641788421-7a1c342ea42e?q=80&w=600&auto=format&fit=crop",
      "avatar": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=150&auto=format&fit=crop",
      "name": "Elias Thorne",
      "role": "Character Sculptor & Rigger",
      "rating": 4.9,
      "reviews": 124,
      "startingPrice": "\$1,200",
    },
    {
      "heroImage": "https://images.unsplash.com/photo-1550745165-9bc0b252726f?q=80&w=600&auto=format&fit=crop",
      "avatar": "https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=150&auto=format&fit=crop",
      "name": "Mina Volkov",
      "role": "Environment Architect",
      "rating": 5.0,
      "reviews": 89,
      "startingPrice": "\$3,500",
    },
  ];

  final List<Map<String, dynamic>> discoverArtists = [
    {
      "image": "https://images.unsplash.com/photo-1614850523459-c2f4c699c52e?q=80&w=400&auto=format&fit=crop",
      "avatar": "https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=150&auto=format&fit=crop",
      "name": "Tech Prophet",
      "role": "Hard Surface Modeler",
      "hourlyRate": "\$85/hr",
      "rating": 4.7,
    },
    {
      "image": "https://images.unsplash.com/photo-1550751827-4bd374c3f58b?q=80&w=400&auto=format&fit=crop",
      "avatar": "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?q=80&w=150&auto=format&fit=crop",
      "name": "Lumina Studio",
      "role": "Lighting Specialist",
      "hourlyRate": "\$120/hr",
      "rating": 5.0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Mock Data for Trending Specialists
    final List<Map<String, dynamic>> trendingSpecialists = [
      {
        "heroImage": "https://images.unsplash.com/photo-1620641788421-7a1c342ea42e?q=80&w=600&auto=format&fit=crop",
        "avatar": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=150&auto=format&fit=crop",
        "name": "Elias Thorne",
        "role": "Character Sculptor & Rigger",
        "rating": 4.9,
        "reviews": 124,
        "startingPrice": "\$1,200",
      },
      {
        "heroImage": "https://images.unsplash.com/photo-1550745165-9bc0b252726f?q=80&w=600&auto=format&fit=crop",
        "avatar": "https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=150&auto=format&fit=crop",
        "name": "Mina Volkov",
        "role": "Environment Architect",
        "rating": 5.0,
        "reviews": 89,
        "startingPrice": "\$3,500",
      },
      {
        "heroImage": "https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?q=80&w=600&auto=format&fit=crop",
        "avatar": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=150&auto=format&fit=crop",
        "name": "Arlo Chen",
        "role": "VFX & Motion Graphics",
        "rating": 4.8,
        "reviews": 215,
        "startingPrice": "\$900",
      },
    ];

    // Mock Data for Discover Artists
    final List<Map<String, dynamic>> discoverArtists = [
      {
        "image": "https://images.unsplash.com/photo-1614850523459-c2f4c699c52e?q=80&w=400&auto=format&fit=crop",
        "avatar": "https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=150&auto=format&fit=crop",
        "name": "Tech Prophet",
        "role": "Hard Surface Modeler",
        "hourlyRate": "\$85/hr",
        "rating": 4.7,
      },
      {
        "image": "https://images.unsplash.com/photo-1550751827-4bd374c3f58b?q=80&w=400&auto=format&fit=crop",
        "avatar": "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?q=80&w=150&auto=format&fit=crop",
        "name": "Lumina Studio",
        "role": "Lighting Specialist",
        "hourlyRate": "\$120/hr",
        "rating": 5.0,
      },
      {
        "image": "https://images.unsplash.com/photo-1574169208507-84376144848b?q=80&w=400&auto=format&fit=crop",
        "avatar": "https://images.unsplash.com/photo-1544005313-94ddf0286df2?q=80&w=150&auto=format&fit=crop",
        "name": "Rune Carver",
        "role": "Texture Artist",
        "hourlyRate": "\$95/hr",
        "rating": 4.9,
      },
      {
        "image": "https://images.unsplash.com/photo-1518770660439-4636190af475?q=80&w=400&auto=format&fit=crop",
        "avatar": "https://images.unsplash.com/photo-1552058544-f2b08422138a?q=80&w=150&auto=format&fit=crop",
        "name": "Orbit Design",
        "role": "Archviz Specialist",
        "hourlyRate": "\$150/hr",
        "rating": 4.8,
      },
      {
        "image": "https://images.unsplash.com/photo-1558591710-4b4a1ae0f04d?q=80&w=400&auto=format&fit=crop",
        "avatar": "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?q=80&w=150&auto=format&fit=crop",
        "name": "Nova Concepts",
        "role": "Concept Artist",
        "hourlyRate": "\$110/hr",
        "rating": 4.9,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0B0A10), // Deep Dark Background
      body: Column(
        children: [
          // Top Navigation Bar spans full width
          const Padding(
            padding: EdgeInsets.only(top: 24, left: 40, right: 40, bottom: 16),
            child: WebTopBar(activeIndex: 3), // 3 corresponds to 'Freelance'
          ),

          // Main Layout Area
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Persistent Sidebar
                _buildSidebar(context),
                VerticalDivider(width: 1, thickness: 1, color: Colors.white.withOpacity(0.1)),
                
                // 2. Main Selected Nav Content
                Expanded(
                  child: Container(
                    color: const Color(0xFF0B0A10), // Ensures we see the background bounds
                    alignment: Alignment.topCenter, // Anchors children high
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1440), // Ultra-wide cap
                      child: SizedBox(
                        width: double.infinity, // Absolutely prevents layout shrinking to 0 width
                        height: double.infinity,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          switchInCurve: Curves.easeIn,
                          switchOutCurve: Curves.easeOut,
                          transitionBuilder: (child, animation) {
                            return FadeTransition(opacity: animation, child: child);
                          },
                          child: _buildMainContent(),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    switch (_activeView) {
      case 1:
        return const CreatorAnalyticsDashboard(key: ValueKey("analytics"));
      case 2:
        return const CreatorWalletDashboard(key: ValueKey("wallet"));
      case 3:
        return const CreatorOrderManagementDashboard(key: ValueKey("orders"));
      case 0:
      default:
        return _buildDiscoveryView();
    }
  }

  Widget _buildDiscoveryView() {
    return SingleChildScrollView(
      key: const ValueKey("discovery"),
      child: Column(
        children: [
          // Main Hero Section
          const FreelanceHeroSection(),

            // Trending Specialists Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Trending Specialists",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "View All →",
                          style: TextStyle(
                            color: Color(0xFFC084FC),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Artists pushing the boundaries of the digital frontier this week.",
                      style: TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Horizontal List of Cards
                  SizedBox(
                    height: 330,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: trendingSpecialists.length,
                      itemBuilder: (context, index) {
                        final data = trendingSpecialists[index];
                        return TrendingSpecialistCard(
                          heroImage: data["heroImage"],
                          avatar: data["avatar"],
                          name: data["name"],
                          role: data["role"],
                          rating: data["rating"],
                          reviews: data["reviews"],
                          startingPrice: data["startingPrice"],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Discover All Artists Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Discover All Artists",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Row(
                        children: [
                          _buildSortPill("Newest First", true),
                          const SizedBox(width: 8),
                          _buildSortPill("Price: Low to High", false),
                          const SizedBox(width: 8),
                          _buildSortPill("Popularity", false),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Responsive Grid View
                  LayoutBuilder(
                    builder: (context, constraints) {
                      int crossAxisCount = 4; // default for large desktop
                      if (constraints.maxWidth < 600) {
                        crossAxisCount = 1;
                      } else if (constraints.maxWidth < 900) {
                        crossAxisCount = 2;
                      } else if (constraints.maxWidth < 1300) {
                        crossAxisCount = 3;
                      }

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 24,
                          mainAxisSpacing: 24,
                          childAspectRatio: 0.85,
                        ),
                        itemCount: discoverArtists.length,
                        itemBuilder: (context, index) {
                          final data = discoverArtists[index];
                          return DiscoverArtistCard(
                            image: data["image"],
                            avatar: data["avatar"],
                            name: data["name"],
                            role: data["role"],
                            hourlyRate: data["hourlyRate"],
                            rating: data["rating"],
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 48),

                  // Load More Button
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 20),
                      side: BorderSide(color: Colors.white.withOpacity(0.2)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "LOAD MORE TALENTS",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ],
        ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 250,
      color: const Color(0xFF0B0A10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Freelance Menu",
              style: TextStyle(
                color: Color(0xFF9CA3AF),
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
                fontFamily: 'Inter',
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSidebarItem(
            icon: Icons.grid_view_rounded,
            title: "Discover Talents",
            isActive: _activeView == 0,
            onTap: () {
              setState(() => _activeView = 0);
            },
          ),
          const SizedBox(height: 8),
          _buildExpandableSidebarItem(context),
          const SizedBox(height: 8),
          _buildSidebarItem(
            icon: Icons.receipt_long_outlined,
            title: "Manage Orders",
            isActive: _activeView == 3,
            onTap: () {
              setState(() => _activeView = 3);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem({
    required IconData icon,
    required String title,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: isActive ? Colors.white.withOpacity(0.05) : Colors.transparent,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        border: isActive
            ? const Border(left: BorderSide(color: Color(0xFF9333EA), width: 4))
            : const Border(left: BorderSide(color: Colors.transparent, width: 4)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isActive ? Colors.white : const Color(0xFF9CA3AF),
                  size: 20,
                ),
                const SizedBox(width: 16),
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color: isActive ? Colors.white : const Color(0xFF9CA3AF),
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExpandableSidebarItem(BuildContext context) {
    bool isHubActive = _activeView == 1 || _activeView == 2 || _activeView == 3;

    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent, // Remove ExpansionTile borders
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      child: ExpansionTile(
        initiallyExpanded: isHubActive,
        tilePadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
        iconColor: isHubActive ? const Color(0xFF9333EA) : const Color(0xFF9CA3AF),
        collapsedIconColor: const Color(0xFF9CA3AF),
        title: Row(
          children: [
            Icon(Icons.dashboard_customize_outlined, color: isHubActive ? const Color(0xFF9333EA) : const Color(0xFF9CA3AF), size: 20),
            const SizedBox(width: 16),
            Text(
              "My Creator Hub",
              style: TextStyle(
                fontFamily: 'Inter',
                color: isHubActive ? Colors.white : const Color(0xFF9CA3AF),
                fontWeight: isHubActive ? FontWeight.w600 : FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),
        children: [
          _HoverableSidebarSubItem(
            icon: Icons.bar_chart_rounded, 
            title: "Analytics",
            isActive: _activeView == 1,
            onTap: () {
              setState(() => _activeView = 1);
            },
          ),
          _HoverableSidebarSubItem(
            icon: Icons.account_balance_wallet_outlined, 
            title: "Wallet",
            isActive: _activeView == 2,
            onTap: () {
              setState(() => _activeView = 2);
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildSortPill(String text, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFD8B4FE) : Colors.transparent, // Active is light purple
        borderRadius: BorderRadius.circular(20),
        border: isActive
            ? null
            : Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isActive ? Colors.black : const Color(0xFFD1D5DB),
          fontSize: 13,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }
}

class _HoverableSidebarSubItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _HoverableSidebarSubItem({
    required this.icon, 
    required this.title,
    this.isActive = false,
    required this.onTap,
  });

  @override
  State<_HoverableSidebarSubItem> createState() => _HoverableSidebarSubItemState();
}

class _HoverableSidebarSubItemState extends State<_HoverableSidebarSubItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    bool highlight = _isHovered || widget.isActive;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.only(left: 60, top: 12, bottom: 12),
          child: Row(
            children: [
              Icon(
                widget.icon,
                color: highlight ? const Color(0xFF9333EA) : const Color(0xFF9CA3AF),
                size: 16,
              ),
              const SizedBox(width: 12),
              Text(
                widget.title,
                style: TextStyle(
                  fontFamily: 'Inter',
                  color: highlight ? Colors.white : const Color(0xFF9CA3AF),
                  fontSize: 13,
                  fontWeight: highlight ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

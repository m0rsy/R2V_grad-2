import 'package:flutter/material.dart';

class CreatorOrderManagementDashboard extends StatefulWidget {
  const CreatorOrderManagementDashboard({super.key});

  @override
  State<CreatorOrderManagementDashboard> createState() => _CreatorOrderManagementDashboardState();
}

class _CreatorOrderManagementDashboardState extends State<CreatorOrderManagementDashboard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _headerFade;
  late Animation<Offset> _headerSlide;
  late Animation<double> _metricsFade;
  late Animation<Offset> _metricsSlide;
  late Animation<double> _ordersFade;
  late Animation<Offset> _ordersSlide;
  late Animation<double> _timelineFade;
  late Animation<Offset> _timelineSlide;

  // Mock Orders Data
  final List<Map<String, dynamic>> _orders = [
    {
      "title": "Cyberpunk Accessory Pack",
      "client": "NeonArcade VR",
      "tags": ".OBJ • .FBX",
      "progress": 0.60,
      "progressText": "60%",
      "phase": "High Poly Modeling",
      "deadline": "2 days left",
      "isOverdue": true,
      "isArchived": false,
      "icon": Icons.precision_manufacturing_rounded, 
    },
    {
      "title": "Modular Laboratory Kit",
      "client": "Stellar Labs Inc.",
      "tags": ".BLEND • .GLTF",
      "progress": 0.85,
      "progressText": "85%",
      "phase": "Texturing & PBR",
      "deadline": "Aug 24, 2023",
      "isOverdue": false,
      "isArchived": false,
      "icon": Icons.science_rounded,
    },
    {
      "title": "Conceptual NFT Avatar",
      "client": "Metaspace Collective",
      "tags": "ARCHIVED",
      "progress": 1.0,
      "progressText": "100%",
      "phase": "Completed",
      "deadline": "",
      "completedDate": "July 12, 2023",
      "isOverdue": false,
      "isArchived": true,
      "icon": Icons.face_retouching_natural_rounded,
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

    _headerFade = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.4, curve: Curves.easeOut)));
    _headerSlide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.4, curve: Curves.easeOut)));

    _metricsFade = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.6, curve: Curves.easeOut)));
    _metricsSlide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.6, curve: Curves.easeOut)));

    _ordersFade = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.9, curve: Curves.easeOut)));
    _ordersSlide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.9, curve: Curves.easeOut)));

    _timelineFade = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.6, 1.0, curve: Curves.easeOut)));
    _timelineSlide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.6, 1.0, curve: Curves.easeOut)));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showNewProjectDialog() {
    TextEditingController nameController = TextEditingController();
    DateTime? selectedDate;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 450),
                child: Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: const Color(0xFF15131D),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFF9333EA).withOpacity(0.3)),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF9333EA).withOpacity(0.1),
                        blurRadius: 40,
                      )
                    ]
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "New Project",
                            style: TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close, color: Color(0xFF9CA3AF), size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        "PROJECT NAME",
                        style: TextStyle(fontFamily: 'Inter', color: Color(0xFF6B7280), fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.0),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: nameController,
                        style: const TextStyle(color: Colors.white, fontFamily: 'Inter', fontSize: 14),
                        decoration: InputDecoration(
                          hintText: "e.g., Sci-Fi Weapon Concept",
                          hintStyle: const TextStyle(color: Color(0xFF6B7280)),
                          filled: true,
                          fillColor: const Color(0xFF1A1825),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.white.withOpacity(0.05)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.white.withOpacity(0.05)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFF9333EA)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        "DEADLINE",
                        style: TextStyle(fontFamily: 'Inter', color: Color(0xFF6B7280), fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.0),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now().add(const Duration(days: 7)),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2030),
                            builder: (context, child) {
                              return Theme(
                                data: Theme.of(context).copyWith(
                                  colorScheme: const ColorScheme.dark(
                                    primary: Color(0xFF9333EA), // header background color
                                    onPrimary: Colors.white, // header text color
                                    surface: Color(0xFF1A1825), // background color
                                    onSurface: Colors.white, // body text color
                                  ),
                                  dialogBackgroundColor: const Color(0xFF1A1825),
                                ),
                                child: child!,
                              );
                            },
                          );
                          if (picked != null) {
                            setState(() => selectedDate = picked);
                          }
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1825),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withOpacity(0.05)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                selectedDate == null ? "Select deadline date" : "${selectedDate!.month}/${selectedDate!.day}/${selectedDate!.year}",
                                style: TextStyle(
                                  fontFamily: 'Inter', 
                                  color: selectedDate == null ? const Color(0xFF6B7280) : Colors.white, 
                                  fontSize: 14,
                                ),
                              ),
                              const Icon(Icons.calendar_month_rounded, color: Color(0xFF9CA3AF), size: 18),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text(
                                  "Project Created Successfully",
                                  style: TextStyle(fontFamily: 'Inter', color: Colors.white, fontWeight: FontWeight.w600),
                                ),
                                backgroundColor: const Color(0xFF15131D),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  side: BorderSide(color: const Color(0xFF9333EA).withOpacity(0.5)),
                                ),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF9333EA),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Create Project",
                            style: TextStyle(fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
        );
      },
    );
  }

  Widget _buildMetricCard({required String title, required String value, required IconData icon, required Color iconColor, required Color bgColor}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1825).withOpacity(0.6),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontFamily: 'Inter', color: Color(0xFF9CA3AF), fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.5),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ],
        ),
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
          // 1. Header Row
          FadeTransition(
            opacity: _headerFade,
            child: SlideTransition(
              position: _headerSlide,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Order Management",
                        style: TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Manage your ongoing high-fidelity 3D productions",
                        style: TextStyle(fontFamily: 'Inter', color: Color(0xFF9CA3AF), fontSize: 14),
                      ),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: _showNewProjectDialog,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text(
                      "New Project",
                      style: TextStyle(fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF9333EA),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      elevation: 0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 48),

          // 2. Top Metrics Row
          FadeTransition(
            opacity: _metricsFade,
            child: SlideTransition(
              position: _metricsSlide,
              child: Row(
                children: [
                  _buildMetricCard(
                    title: "TOTAL ORDERS",
                    value: "42",
                    icon: Icons.shopping_cart_outlined,
                    iconColor: const Color(0xFFE879F9),
                    bgColor: const Color(0xFF9333EA).withOpacity(0.1),
                  ),
                  const SizedBox(width: 24),
                  _buildMetricCard(
                    title: "ACTIVE PROJECTS",
                    value: "07",
                    icon: Icons.rocket_launch_rounded,
                    iconColor: const Color(0xFFC084FC),
                    bgColor: const Color(0xFF9333EA).withOpacity(0.1),
                  ),
                  const SizedBox(width: 24),
                  _buildMetricCard(
                    title: "COMPLETED MILESTONES",
                    value: "128",
                    icon: Icons.check_circle_outline_rounded,
                    iconColor: const Color(0xFFFCA5A5), // Muted coral/pink
                    bgColor: const Color(0xFFFCA5A5).withOpacity(0.1),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 48),

          // 3. Main Layout Grid (2 Columns)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column (Active Orders Flex 60)
              Expanded(
                flex: 60,
                child: FadeTransition(
                  opacity: _ordersFade,
                  child: SlideTransition(
                    position: _ordersSlide,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Active Orders",
                              style: TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                            ),
                            Row(
                              children: [
                                _buildFilterChip("All Status", true),
                                const SizedBox(width: 8),
                                _buildFilterChip("Recent First", false),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _orders.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 16),
                          itemBuilder: (context, index) {
                            final order = _orders[index];
                            final bool isArchived = order['isArchived'];

                            return Opacity(
                              opacity: isArchived ? 0.5 : 1.0,
                              child: Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1A1825).withOpacity(0.6),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF0B0A10),
                                        shape: BoxShape.circle,
                                        border: Border.all(color: Colors.white.withOpacity(0.05)),
                                      ),
                                      child: Icon(order['icon'] as IconData, color: isArchived ? const Color(0xFF6B7280) : const Color(0xFF818CF8), size: 36),
                                    ),
                                    const SizedBox(width: 24),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                order['title'] as String,
                                                style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                                decoration: BoxDecoration(
                                                  color: isArchived ? Colors.transparent : const Color(0xFF9333EA).withOpacity(0.15),
                                                  borderRadius: BorderRadius.circular(12),
                                                  border: Border.all(color: isArchived ? Colors.white.withOpacity(0.1) : Colors.transparent),
                                                ),
                                                child: Text(
                                                  order['tags'] as String,
                                                  style: TextStyle(
                                                    fontFamily: 'Inter', 
                                                    color: isArchived ? const Color(0xFF9CA3AF) : const Color(0xFFC084FC), 
                                                    fontSize: 10, 
                                                    fontWeight: FontWeight.w700, 
                                                    letterSpacing: 1.0,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            "Client: ${order['client']}",
                                            style: TextStyle(
                                              fontFamily: 'Inter', 
                                              color: isArchived ? const Color(0xFF6B7280) : const Color(0xFFC084FC), 
                                              fontSize: 13,
                                            ),
                                          ),
                                          const SizedBox(height: 20),
                                          
                                          if (!isArchived) ...[
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: ClipRRect(
                                                    borderRadius: BorderRadius.circular(4),
                                                    child: LinearProgressIndicator(
                                                      value: order['progress'] as double,
                                                      minHeight: 6,
                                                      backgroundColor: const Color(0xFF2D2A3D),
                                                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF9333EA)),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 16),
                                                Text(
                                                  order['progressText'] as String,
                                                  style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 16),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    const Icon(Icons.account_tree_outlined, color: Color(0xFF9CA3AF), size: 14),
                                                    const SizedBox(width: 6),
                                                    RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          const TextSpan(text: "Phase: ", style: TextStyle(fontFamily: 'Inter', color: Color(0xFF9CA3AF), fontSize: 12)),
                                                          TextSpan(text: order['phase'], style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    Icon(Icons.schedule_rounded, color: (order['isOverdue'] as bool) ? const Color(0xFFF87171) : const Color(0xFF9CA3AF), size: 14),
                                                    const SizedBox(width: 6),
                                                    RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(text: "Deadline: ", style: TextStyle(fontFamily: 'Inter', color: (order['isOverdue'] as bool) ? const Color(0xFFF87171) : const Color(0xFF9CA3AF), fontSize: 12)),
                                                          TextSpan(text: order['deadline'], style: TextStyle(fontFamily: 'Inter', color: (order['isOverdue'] as bool) ? const Color(0xFFF87171) : Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ] else ...[
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "Completed on ${order['completedDate']}",
                                                  style: const TextStyle(fontFamily: 'Inter', color: Color(0xFF6B7280), fontSize: 12),
                                                ),
                                                const Text(
                                                  "View Delivery",
                                                  style: TextStyle(fontFamily: 'Inter', color: Color(0xFFC084FC), fontSize: 12, fontWeight: FontWeight.w600),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 48),

              // Right Column (Milestone Timeline Flex 40)
              Expanded(
                flex: 40,
                child: FadeTransition(
                  opacity: _timelineFade,
                  child: SlideTransition(
                    position: _timelineSlide,
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: const Color(0xFF16141E),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white.withOpacity(0.03)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Milestone Timeline",
                            style: TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 32),
                          _buildTimelineStep(
                            title: "Concept Approval",
                            description: "Moodboards and references verified.",
                            metaInfo: "Completed Aug 12",
                            state: _TimelineState.completed,
                            isFirst: true,
                          ),
                          _buildTimelineStep(
                            title: "Block-out & Scaling",
                            description: "Basic geometry and scene proportions.",
                            metaInfo: "Completed Aug 15",
                            state: _TimelineState.completed,
                          ),
                          _buildTimelineStep(
                            title: "High Poly Details",
                            description: "Adding microscopic detail and surfacing.",
                            state: _TimelineState.active,
                            hasActions: true,
                          ),
                          _buildTimelineStep(
                            title: "Retopology & UVs",
                            description: "Optimization for real-time performance.",
                            state: _TimelineState.future,
                            isLast: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String text, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.white.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: isActive ? null : Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Inter',
          color: isActive ? Colors.white : const Color(0xFF6B7280),
          fontSize: 12,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildTimelineStep({
    required String title, 
    required String description, 
    String? metaInfo, 
    required _TimelineState state, 
    bool isFirst = false, 
    bool isLast = false,
    bool hasActions = false,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline Path Column
          SizedBox(
            width: 32,
            child: Column(
              children: [
                if (!isFirst)
                  Container(width: 2, height: 16, color: state == _TimelineState.completed || state == _TimelineState.active ? const Color(0xFF9333EA).withOpacity(0.3) : Colors.white.withOpacity(0.05)),
                if (isFirst)
                  const SizedBox(height: 16),
                
                // Dot
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: state == _TimelineState.completed ? const Color(0xFFC084FC) : state == _TimelineState.active ? const Color(0xFF9333EA) : const Color(0xFF2D2A3D),
                    shape: BoxShape.circle,
                    boxShadow: state == _TimelineState.active ? [
                      BoxShadow(color: const Color(0xFF9333EA).withOpacity(0.5), blurRadius: 8, spreadRadius: 2)
                    ] : null,
                  ),
                ),
                
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: state == _TimelineState.completed ? const Color(0xFF9333EA).withOpacity(0.3) : Colors.white.withOpacity(0.05),
                    ),
                  ),
                if (isLast)
                  const SizedBox(height: 32),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Content Column
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 13.0, bottom: 32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: 'Inter', 
                          color: state == _TimelineState.future ? const Color(0xFF6B7280) : Colors.white, 
                          fontSize: 14, 
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (state == _TimelineState.completed)
                        const Icon(Icons.check_circle_rounded, color: Color(0xFFC084FC), size: 14),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontFamily: 'Inter', 
                      color: state == _TimelineState.future ? const Color(0xFF4B5563) : const Color(0xFF9CA3AF), 
                      fontSize: 13,
                    ),
                  ),
                  if (metaInfo != null && metaInfo.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      metaInfo,
                      style: const TextStyle(fontFamily: 'Inter', color: Color(0xFF6B7280), fontSize: 11),
                    ),
                  ],
                  if (hasActions) ...[
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: BorderSide(color: Colors.white.withOpacity(0.1)),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          child: const Text(
                            "Upload File",
                            style: TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE879F9), // Lighter pinkish purple for 'Approve'
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Approve",
                            style: TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _TimelineState {
  completed,
  active,
  future,
}

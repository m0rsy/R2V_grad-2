import 'package:flutter/material.dart';
import 'widgets/workspace_chat_pane.dart';
import 'widgets/workspace_milestones.dart';

class FreelanceWorkspaceScreen extends StatelessWidget {
  const FreelanceWorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0A10), // Deep Dark Background
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Graceful degradation for non-desktop sizes
          if (constraints.maxWidth < 1000) {
            return Column(
              children: [
                // Minimal header for mobile fallback
                Container(
                  padding: const EdgeInsets.all(16),
                  color: const Color(0xFF15131D),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        "Workspace",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),
                ),
                // Only render Chat on Mobile/Tablet for now
                const Expanded(child: WorkspaceChatPane()),
              ],
            );
          }

          // Full 2-Column Desktop Layout
          return Row(
            children: [
              // Column 1: Chat Pane (60%)
              const Expanded(
                flex: 60,
                child: WorkspaceChatPane(),
              ),

              VerticalDivider(width: 1, thickness: 1, color: Colors.white.withOpacity(0.05)),

              // Column 2: Milestones & Tracker (40%)
              const Expanded(
                flex: 40,
                child: WorkspaceMilestones(),
              ),
            ],
          );
        },
      ),
    );
  }
}

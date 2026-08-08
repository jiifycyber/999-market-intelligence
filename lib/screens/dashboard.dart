import 'dart:ui';
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF050914),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _StatusChip(),

            const SizedBox(height: 18),

            const Text(
              'Market Intelligence Command Center',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.8,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'AI-powered lead generation, marketing, automation and predictive growth intelligence.',
              style: TextStyle(
                color: Color(0xFF9CA3AF),
                fontSize: 15,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 22),

            const _MarkeelaCommandCenter(),

            const SizedBox(height: 20),

            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;

                final columns = width >= 1000
                    ? 4
                    : width >= 600
                        ? 2
                        : 2;

                const spacing = 12.0;

                final cardWidth =
                    (width - (spacing * (columns - 1))) / columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    _MetricCard(
                      width: cardWidth,
                      icon: Icons.groups_rounded,
                      value: '2,453',
                      label: 'Total Leads',
                      trend: '+12.4%',
                    ),
                    _MetricCard(
                      width: cardWidth,
                      icon: Icons.local_fire_department_rounded,
                      value: '318',
                      label: 'Hot Leads',
                      trend: '+21.8%',
                    ),
                    _MetricCard(
                      width: cardWidth,
                      icon: Icons.attach_money_rounded,
                      value: '\$318,540',
                      label: 'Pipeline Value',
                      trend: '+18.1%',
                    ),
                    _MetricCard(
                      width: cardWidth,
                      icon: Icons.auto_graph_rounded,
                      value: '24.8%',
                      label: 'Conversion',
                      trend: '+4.6%',
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),

            const _SectionHeader(
              title: 'AI Intelligence',
              subtitle: 'Live opportunities discovered by 999 Intelligence',
            ),

            const SizedBox(height: 12),

            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 750) {
                  return const Column(
                    children: [
                      _AIIntelligencePanel(),
                      SizedBox(height: 14),
                      _RecentActivityPanel(),
                    ],
                  );
                }

                return const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 6,
                      child: _AIIntelligencePanel(),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      flex: 4,
                      child: _RecentActivityPanel(),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),

            const _SectionHeader(
              title: 'Market Command Center',
              subtitle: 'Advanced intelligence and automation modules',
            ),

            const SizedBox(height: 12),

            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;

                final cardWidth = width >= 950
                    ? (width - 24) / 3
                    : width >= 600
                        ? (width - 12) / 2
                        : width;

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _CommandCard(
                      width: cardWidth,
                      icon: Icons.radar_rounded,
                      title: 'Lead Radar',
                      subtitle: 'Discover high-intent prospects',
                    ),
                    _CommandCard(
                      width: cardWidth,
                      icon: Icons.public_rounded,
                      title: 'Market Scanner',
                      subtitle: 'Analyze cities, industries and demand',
                    ),
                    _CommandCard(
                      width: cardWidth,
                      icon: Icons.query_stats_rounded,
                      title: 'Competitor AI',
                      subtitle: 'Analyze competing businesses',
                    ),
                    _CommandCard(
                      width: cardWidth,
                      icon: Icons.language_rounded,
                      title: 'SEO Intelligence',
                      subtitle: 'Find ranking and growth opportunities',
                    ),
                    _CommandCard(
                      width: cardWidth,
                      icon: Icons.campaign_rounded,
                      title: 'AI Campaigns',
                      subtitle: 'Generate personalized outreach',
                    ),
                    _CommandCard(
                      width: cardWidth,
                      icon: Icons.psychology_rounded,
                      title: 'Agent Markeela',
                      subtitle: 'AI market intelligence operator',
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),

            const _SystemStatusPanel(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _MarkeelaCommandCenter extends StatelessWidget {
  const _MarkeelaCommandCenter();

  @override
  Widget build(BuildContext context) {
    return const _GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _GlowIcon(
                icon: Icons.auto_awesome_rounded,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Agent Markeela',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'AI MARKET INTELLIGENCE OPERATOR',
                      style: TextStyle(
                        color: Color(0xFFA78BFA),
                        fontSize: 11,
                        letterSpacing: 0.8,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              _LiveBadge(),
            ],
          ),
          SizedBox(height: 18),
          _AICommandBox(),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _QuickCommand(text: 'Find hot leads'),
              _QuickCommand(text: 'Scan my market'),
              _QuickCommand(text: 'Analyze competitors'),
              _QuickCommand(text: 'Run SEO scan'),
              _QuickCommand(text: 'Create campaign'),
            ],
          ),
        ],
      ),
    );
  }
}

class _AICommandBox extends StatelessWidget {
  const _AICommandBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF070C18),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF8B5CF6).withValues(alpha: .35),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7C3AED).withValues(alpha: .15),
            blurRadius: 25,
          ),
        ],
      ),
      child: TextField(
        style: const TextStyle(
          color: Colors.white,
        ),
        decoration: InputDecoration(
          hintText:
              'Ask Markeela to find leads, analyze a market, build a campaign...',
          hintStyle: const TextStyle(
            color: Color(0xFF64748B),
          ),
          prefixIcon: const Icon(
            Icons.psychology_alt_rounded,
            color: Color(0xFFA78BFA),
          ),
          suffixIcon: Container(
            margin: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF8B5CF6),
                  Color(0xFF4F46E5),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.arrow_upward_rounded,
                color: Colors.white,
              ),
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final double width;
  final IconData icon;
  final String value;
  final String label;
  final String trend;

  const _MetricCard({
    required this.width,
    required this.icon,
    required this.value,
    required this.label,
    required this.trend,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: _GlassPanel(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _GlowIcon(icon: icon),
                const Spacer(),
                Text(
                  trend,
                  style: const TextStyle(
                    color: Color(0xFF34D399),
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AIIntelligencePanel extends StatelessWidget {
  const _AIIntelligencePanel();

  @override
  Widget build(BuildContext context) {
    return const _GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PanelTitle(
            icon: Icons.auto_awesome,
            title: 'AI Market Intelligence',
          ),
          SizedBox(height: 18),
          _IntelRow(
            title: 'High-value prospects detected',
            subtitle: '87 companies match your ideal customer profile',
            score: '94%',
          ),
          _IntelRow(
            title: 'New market opportunity',
            subtitle: 'Growing demand detected in target territory',
            score: '91%',
          ),
          _IntelRow(
            title: 'SEO opportunity found',
            subtitle: '12 low-competition keywords identified',
            score: '88%',
          ),
          _IntelRow(
            title: 'Campaign optimization',
            subtitle: 'AI recommends stronger SMS follow-up',
            score: '84%',
          ),
        ],
      ),
    );
  }
}

class _RecentActivityPanel extends StatelessWidget {
  const _RecentActivityPanel();

  @override
  Widget build(BuildContext context) {
    return const _GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PanelTitle(
            icon: Icons.bolt_rounded,
            title: 'Recent Activity',
          ),
          SizedBox(height: 18),
          _ActivityRow(
            icon: Icons.person_add_alt_1_rounded,
            title: 'New lead captured',
            time: '12 sec ago',
          ),
          _ActivityRow(
            icon: Icons.analytics_rounded,
            title: 'Campaign analyzed',
            time: '1 min ago',
          ),
          _ActivityRow(
            icon: Icons.travel_explore_rounded,
            title: 'SEO opportunity found',
            time: '4 min ago',
          ),
          _ActivityRow(
            icon: Icons.smart_toy_rounded,
            title: 'AI follow-up prepared',
            time: '6 min ago',
          ),
        ],
      ),
    );
  }
}

class _CommandCard extends StatelessWidget {
  final double width;
  final IconData icon;
  final String title;
  final String subtitle;

  const _CommandCard({
    required this.width,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(22),
        child: _GlassPanel(
          child: Row(
            children: [
              _GlowIcon(icon: icon),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 12,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: Color(0xFF64748B),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const _GlassPanel({
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 12,
          sigmaY: 12,
        ),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF151D38).withValues(alpha: .94),
                const Color(0xFF0B1124).withValues(alpha: .94),
              ],
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color(0xFF8B5CF6).withValues(alpha: .28),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6D28D9).withValues(alpha: .12),
                blurRadius: 24,
                spreadRadius: 1,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _GlowIcon extends StatelessWidget {
  final IconData icon;

  const _GlowIcon({
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF8B5CF6),
            Color(0xFF4F46E5),
          ],
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8B5CF6).withValues(alpha: .32),
            blurRadius: 18,
          ),
        ],
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 21,
      ),
    );
  }
}

class _IntelRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final String score;

  const _IntelRow({
    required this.title,
    required this.subtitle,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.auto_awesome_rounded,
            color: Color(0xFFA78BFA),
            size: 17,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            score,
            style: const TextStyle(
              color: Color(0xFF34D399),
              fontSize: 11,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String time;

  const _ActivityRow({
    required this.icon,
    required this.title,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFF8B5CF6).withValues(alpha: .13),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              icon,
              size: 17,
              color: const Color(0xFFC4B5FD),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PanelTitle extends StatelessWidget {
  final IconData icon;
  final String title;

  const _PanelTitle({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFFC4B5FD),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeader({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _QuickCommand extends StatelessWidget {
  final String text;

  const _QuickCommand({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF8B5CF6).withValues(alpha: .10),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: const Color(0xFF8B5CF6).withValues(alpha: .24),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFC4B5FD),
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _LiveBadge extends StatelessWidget {
  const _LiveBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF22C55E).withValues(alpha: .12),
        borderRadius: BorderRadius.circular(50),
      ),
      child: const Text(
        'LIVE',
        style: TextStyle(
          color: Color(0xFF4ADE80),
          fontSize: 10,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF22C55E).withValues(alpha: .08),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(
          color: const Color(0xFF22C55E).withValues(alpha: .35),
        ),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.circle,
            size: 8,
            color: Color(0xFF22C55E),
          ),
          SizedBox(width: 7),
          Text(
            '999 INTELLIGENCE ONLINE',
            style: TextStyle(
              color: Color(0xFF86EFAC),
              fontSize: 10,
              letterSpacing: 0.8,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _SystemStatusPanel extends StatelessWidget {
  const _SystemStatusPanel();

  @override
  Widget build(BuildContext context) {
    return _GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '999 Intelligence Network',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 14),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _SystemNode(text: 'AI Engine'),
              _SystemNode(text: 'Lead Scanner'),
              _SystemNode(text: 'CRM'),
              _SystemNode(text: 'Marketing'),
              _SystemNode(text: 'SEO'),
              _SystemNode(text: 'Automation'),
            ],
          ),
        ],
      ),
    );
  }
}

class _SystemNode extends StatelessWidget {
  final String text;

  const _SystemNode({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF22C55E).withValues(alpha: .08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF22C55E).withValues(alpha: .2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.circle,
            size: 7,
            color: Color(0xFF22C55E),
          ),
          const SizedBox(width: 7),
          Text(
            '$text Online',
            style: const TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}


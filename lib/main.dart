import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primarySlate = Color(0xFF0F172A);
    const accentTeal = Color(0xFF0D9488);
    const surfaceBg = Color(0xFFF8FAFC);

    return MaterialApp(
      title: 'Kad Profil Digital & Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: surfaceBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accentTeal,
          primary: primarySlate,
          secondary: accentTeal,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: primarySlate,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const PortfolioHomeShell(),
    );
  }
}

// ==================== MODEL DATA ====================

class ProjectItem {
  final String title;
  final String role;
  final String period;
  final String summary;
  final List<String> techStack;

  const ProjectItem({
    required this.title,
    required this.role,
    required this.period,
    required this.summary,
    required this.techStack,
  });
}

class SkillItem {
  final String name;
  final String category;
  final double level; // 0.0 - 1.0

  const SkillItem({
    required this.name,
    required this.category,
    required this.level,
  });
}

// ==================== SHELL & NAVIGASI ====================

class PortfolioHomeShell extends StatefulWidget {
  const PortfolioHomeShell({super.key});

  @override
  State<PortfolioHomeShell> createState() => _PortfolioHomeShellState();
}

class _PortfolioHomeShellState extends State<PortfolioHomeShell> {
  int _currentIndex = 0;

  static const String _fullName = 'Muhammad Adli Najmi Bin A Rahim';
  static const String _headline = 'Graduan Diploma Teknologi Maklumat | Flutter Dev';
  static const String _bio =
      'Pelajar tahun akhir yang berfokus kepada pembangunan aplikasi mudah alih '
      'merentas platform, UI yang bersih, dan penyelesaian masalah berstruktur.';
  static const String _email = 'adlinajmi207@gmail.com';
  static const String _phone = '010 434 0000';
  static const String _location = 'Shah Alam, Selangor';
  static const String _linkedIn = 'linkedin.com/in/adli-najmi';

  static const List<SkillItem> _skills = [
    SkillItem(name: 'Flutter & Dart', category: 'Mobile', level: 0.88),
    SkillItem(name: 'UI/UX & Wireframing', category: 'Design', level: 0.82),
    SkillItem(name: 'REST API & Firebase', category: 'Backend', level: 0.78),
    SkillItem(name: 'Git & GitHub', category: 'Tools', level: 0.85),
  ];

  static const List<ProjectItem> _projects = [
    ProjectItem(
      title: 'Aplikasi Tempahan Klinik Komuniti',
      role: 'Lead Flutter Developer (Latihan Industri)',
      period: '2025 - 2026',
      summary:
          'Membangunkan modul janji temu, notifikasi status giliran, dan paparan '
          'rekod ringkas pesakit dengan susun atur responsif.',
      techStack: ['Flutter', 'Dart', 'REST API'],
    ),
    ProjectItem(
      title: 'Sistem Inventori Bengkel TVET',
      role: 'Mobile & QA Developer',
      period: '2025',
      summary:
          'Menjejak keluar masuk peralatan, status penyelenggaraan, dan eksport '
          'ringkasan stok untuk kegunaan penyelia.',
      techStack: ['Flutter', 'SQLite', 'Material 3'],
    ),
    ProjectItem(
      title: 'Portal Resume & QR Card',
      role: 'Solo Developer',
      period: '2026',
      summary:
          'Kad profil digital pantas untuk sesi temuduga dan pameran kerjaya '
          'dengan fungsi salin maklumat hubungan.',
      techStack: ['Dart', 'Responsive UI'],
    ),
  ];

  void _copyToClipboard(String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$label disalin ke papan klip'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      ProfileMainScreen(
        fullName: _fullName,
        headline: _headline,
        bio: _bio,
        email: _email,
        phone: _phone,
        location: _location,
        linkedIn: _linkedIn,
        skills: _skills,
        projectCount: _projects.length,
        onCopy: _copyToClipboard,
        onViewProjects: () => setState(() => _currentIndex = 1),
      ),
      ProjectsSkillsScreen(
        skills: _skills,
        projects: _projects,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _currentIndex == 0 ? 'Kad Profil Digital' : 'Projek & Kemahiran',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            tooltip: 'Kongsi Ringkasan',
            icon: const Icon(Icons.share_outlined),
            onPressed: () => _copyToClipboard(
              'Profil',
              '$_fullName - $_headline | $_email | $_phone',
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: screens,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.badge_outlined),
            selectedIcon: Icon(Icons.badge),
            label: 'Profil',
          ),
          NavigationDestination(
            icon: Icon(Icons.work_outline),
            selectedIcon: Icon(Icons.work),
            label: 'Projek & Skill',
          ),
        ],
      ),
    );
  }
}

// ==================== SKRIN 1: PROFIL UTAMA ====================

class ProfileMainScreen extends StatelessWidget {
  final String fullName;
  final String headline;
  final String bio;
  final String email;
  final String phone;
  final String location;
  final String linkedIn;
  final List<SkillItem> skills;
  final int projectCount;
  final void Function(String label, String value) onCopy;
  final VoidCallback onViewProjects;

  const ProfileMainScreen({
    super.key,
    required this.fullName,
    required this.headline,
    required this.bio,
    required this.email,
    required this.phone,
    required this.location,
    required this.linkedIn,
    required this.skills,
    required this.projectCount,
    required this.onCopy,
    required this.onViewProjects,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 700;
        final horizontalPadding = isWide ? 32.0 : 16.0;
        final avatarSize = isWide ? 88.0 : 72.0;

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 20,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Kad Identiti Utama
                  _SectionCard(
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipOval(
                              child: SizedBox(
                                width: avatarSize,
                                height: avatarSize,
                                child: Image.asset(
                                  'ppr.jpeg',
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: colorScheme.primary,
                                      alignment: Alignment.center,
                                      child: Text(
                                        _initials(fullName),
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: isWide ? 28 : 22,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    fullName,
                                    style: textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    headline,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.secondary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 6,
                                    children: [
                                      _InfoChip(
                                        icon: Icons.location_on_outlined,
                                        label: location,
                                      ),
                                      _InfoChip(
                                        icon: Icons.folder_copy_outlined,
                                        label: '$projectCount Projek',
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          bio,
                          style: textTheme.bodyMedium?.copyWith(
                            height: 1.5,
                            color: const Color(0xFF334155),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: onViewProjects,
                            icon: const Icon(Icons.arrow_forward),
                            label: const Text('Lihat Portfolio & Kemahiran'),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Ringkasan Kemahiran
                  _SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Ringkasan Kemahiran',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextButton(
                              onPressed: onViewProjects,
                              child: const Text('Butiran'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: skills
                              .map(
                                (s) => Chip(
                                  label: Text(
                                    '${s.name} • ${(s.level * 100).round()}%',
                                  ),
                                  backgroundColor: const Color(0xFFF1F5F9),
                                  side: BorderSide.none,
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Maklumat Hubungan
                  _SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Maklumat Hubungan',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _ContactTile(
                          icon: Icons.email_outlined,
                          title: 'E-mel',
                          value: email,
                          onTap: () => onCopy('E-mel', email),
                        ),
                        const Divider(height: 1),
                        _ContactTile(
                          icon: Icons.phone_outlined,
                          title: 'Telefon',
                          value: phone,
                          onTap: () => onCopy('No. Telefon', phone),
                        ),
                        const Divider(height: 1),
                        _ContactTile(
                          icon: Icons.link,
                          title: 'LinkedIn',
                          value: linkedIn,
                          onTap: () => onCopy('Pautan LinkedIn', linkedIn),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}

// ==================== SKRIN 2: PROJEK & KEMAHIRAN ====================

class ProjectsSkillsScreen extends StatefulWidget {
  final List<SkillItem> skills;
  final List<ProjectItem> projects;

  const ProjectsSkillsScreen({
    super.key,
    required this.skills,
    required this.projects,
  });

  @override
  State<ProjectsSkillsScreen> createState() => _ProjectsSkillsScreenState();
}

class _ProjectsSkillsScreenState extends State<ProjectsSkillsScreen> {
  String _selectedCategory = 'Semua';

  @override
  Widget build(BuildContext context) {
    final categories = ['Semua', 'Mobile', 'Design', 'Backend', 'Tools'];
    final filteredSkills = _selectedCategory == 'Semua'
        ? widget.skills
        : widget.skills
            .where((s) => s.category == _selectedCategory)
            .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Kemahiran Teknikal',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((cat) {
                    final selected = cat == _selectedCategory;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(cat),
                        selected: selected,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = cat),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 12),
              _SectionCard(
                child: Column(
                  children: filteredSkills.map((skill) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  skill.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text('${(skill.level * 100).round()}%'),
                            ],
                          ),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(
                            value: skill.level,
                            minHeight: 7,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Senarai Projek & Pengalaman',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 12),
              ...widget.projects.map(
                (project) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                project.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              project.period,
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.secondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          project.role,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF475569),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          project.summary,
                          style: const TextStyle(
                            height: 1.45,
                            color: Color(0xFF334155),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: project.techStack
                              .map(
                                (tech) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF1F5F9),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    tech,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== KOMPONEN BANTUAN ====================

class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFF475569)),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF334155)),
          ),
        ],
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onTap;

  const _ContactTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Theme.of(context).colorScheme.secondary),
      title: Text(title, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
      subtitle: Text(
        value,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      trailing: const Icon(Icons.copy_outlined, size: 18),
      onTap: onTap,
    );
  }
}

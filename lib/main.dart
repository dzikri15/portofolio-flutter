import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:device_preview/device_preview.dart';

void main() => runApp(
  DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => const MyApp(),
  ),
);

// ============================================================
// THEME CONSTANTS
// ============================================================
class AppTheme {
  // Light gradient colors
  static const Color primaryStart = Color(0xFF6366F1);
  static const Color primaryEnd = Color(0xFF8B5CF6);
  static const Color accentGreen = Color(0xFF10B981);
  static const Color accentRed = Color(0xFFEF4444);
  static const Color accentOrange = Color(0xFFF59E0B);

  // Light mode
  static const Color lightBg = Color(0xFFF5F3FF);
  static const Color lightSurface = Colors.white;
  static const Color lightText = Color(0xFF1E1B4B);
  static const Color lightSubtext = Color(0xFF6B7280);
  static const Color lightDivider = Color(0xFFE5E7EB);
  static const Color lightCard = Colors.white;

  // Dark mode
  static const Color darkBg = Color(0xFF0F0E17);
  static const Color darkSurface = Color(0xFF1A1A2E);
  static const Color darkCard = Color(0xFF16213E);
  static const Color darkText = Color(0xFFF1F0FF);
  static const Color darkSubtext = Color(0xFF9CA3AF);
  static const Color darkDivider = Color(0xFF2D2B55);

  static LinearGradient get primaryGradient => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primaryStart, primaryEnd],
      );

  static LinearGradient get heroGradient => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF4F46E5), Color(0xFF7C3AED), Color(0xFF6D28D9)],
      );

  static ThemeData light() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryStart,
        brightness: Brightness.light,
      ),
      useMaterial3: true,
      scaffoldBackgroundColor: lightBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: lightText,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: lightText,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryStart,
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
      scaffoldBackgroundColor: darkBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: darkSurface,
        foregroundColor: darkText,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: darkText,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}

// ============================================================
// THEME NOTIFIER
// ============================================================
class ThemeNotifier extends ValueNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.light);

  void toggle() {
    value = value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }

  bool get isDark => value == ThemeMode.dark;
}

final themeNotifier = ThemeNotifier();

// ============================================================
// APP ROOT
// ============================================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, mode, _) {
        return MaterialApp(
          title: 'MyPorto',
          debugShowCheckedModeBanner: false,
          useInheritedMediaQuery: true,
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: mode,
          initialRoute: '/',
          routes: {
            '/': (context) => const DashboardPage(),
            '/counter': (context) => const CounterPage(),
            '/widget-bertingkat': (context) => const WidgetBertingkatPage(),
            '/user-input': (context) => const UserInputPage(),
            '/dynamic-list': (context) => const DynamicListPage(),
            '/navigasi-sederhana': (context) => const NavigasiSederhanaPage(),
            '/grid-view': (context) => const GridViewPage(),
            '/tentang-saya': (context) => const TentangSayaPage(),
          },
        );
      },
    );
  }
}

// ============================================================
// HELPERS
// ============================================================
extension ThemeContext on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  Color get bg => isDark ? AppTheme.darkBg : AppTheme.lightBg;
  Color get surface => isDark ? AppTheme.darkSurface : AppTheme.lightSurface;
  Color get cardColor => isDark ? AppTheme.darkCard : AppTheme.lightCard;
  Color get textColor => isDark ? AppTheme.darkText : AppTheme.lightText;
  Color get subtextColor => isDark ? AppTheme.darkSubtext : AppTheme.lightSubtext;
  Color get dividerColor => isDark ? AppTheme.darkDivider : AppTheme.lightDivider;
}

// ============================================================
// SHARED WIDGETS
// ============================================================
class IOSAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const IOSAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      backgroundColor: context.surface,
      foregroundColor: context.textColor,
      elevation: 0,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: _ThemeToggleButton(),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0.5),
        child: Container(height: 0.5, color: context.dividerColor),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 0.5);
}

class _ThemeToggleButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, mode, _) {
        return GestureDetector(
          onTap: themeNotifier.toggle,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              mode == ThemeMode.dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
        );
      },
    );
  }
}

// ============================================================
// HALAMAN 1 - DASHBOARD
// ============================================================
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final Set<int> _visitedButtons = {};

  final List<Map<String, dynamic>> _menus = [
    {'label': 'Counter', 'route': '/counter', 'icon': Icons.add_circle_outline_rounded},
    {'label': 'Widget Bertingkat', 'route': '/widget-bertingkat', 'icon': Icons.layers_outlined},
    {'label': 'User Input Example', 'route': '/user-input', 'icon': Icons.edit_outlined},
    {'label': 'Dynamic List Example', 'route': '/dynamic-list', 'icon': Icons.format_list_bulleted_rounded},
    {'label': 'Navigasi Sederhana', 'route': '/navigasi-sederhana', 'icon': Icons.navigation_outlined},
    {'label': 'Grid View', 'route': '/grid-view', 'icon': Icons.grid_view_rounded},
    {'label': 'Tentang Saya', 'route': '/tentang-saya', 'icon': Icons.person_outline_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 140,
            floating: false,
            pinned: true,
            backgroundColor: context.bg,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16, top: 8),
                child: _ThemeToggleButton(),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: ShaderMask(
                shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
                child: const Text(
                  'MyPorto',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),
              ),
              background: Container(color: context.bg),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero card with gradient
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: AppTheme.heroGradient,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF4F46E5).withOpacity(0.4),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Decorative circles
                        Stack(
                          children: [
                            Positioned(
                              right: -20,
                              top: -20,
                              child: Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withOpacity(0.05),
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(Icons.work_outline, color: Colors.white, size: 24),
                                ),
                                const SizedBox(width: 12),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Muhammad Dzikri Sagara',
                                        style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
                                    Text('NPM: 20241320004',
                                        style: TextStyle(color: Colors.white70, fontSize: 12)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text('Cek hasil karyaku disini:',
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700, fontStyle: FontStyle.italic, letterSpacing: -0.3)),
                        const SizedBox(height: 4),
                        const Text('Praktikum Pemrograman Aplikasi Bergerak',
                            style: TextStyle(color: Colors.white60, fontSize: 12)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  Text('PROJEK',
                      style: TextStyle(color: context.subtextColor, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 0.8)),

                  const SizedBox(height: 8),

                  // Menu list
                  Container(
                    decoration: BoxDecoration(
                      color: context.surface,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(context.isDark ? 0.3 : 0.06),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: List.generate(_menus.length, (index) {
                        final menu = _menus[index];
                        final isVisited = _visitedButtons.contains(index);
                        final isLast = index == _menus.length - 1;
                        return _MenuRow(
                          label: menu['label'],
                          icon: menu['icon'],
                          isVisited: isVisited,
                          isLast: isLast,
                          index: index,
                          onTap: () async {
                            setState(() => _visitedButtons.add(index));
                            await Navigator.pushNamed(context, menu['route'] as String);
                          },
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuRow extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool isVisited;
  final bool isLast;
  final int index;
  final VoidCallback onTap;

  const _MenuRow({
    required this.label,
    required this.icon,
    required this.isVisited,
    required this.isLast,
    required this.index,
    required this.onTap,
  });

  @override
  State<_MenuRow> createState() => _MenuRowState();
}

class _MenuRowState extends State<_MenuRow> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.95,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _controller,
      child: GestureDetector(
        onTapDown: (_) => _controller.reverse(),
        onTapUp: (_) {
          _controller.forward();
          widget.onTap();
        },
        onTapCancel: () => _controller.forward(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            gradient: widget.isVisited
                ? LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      AppTheme.primaryStart.withOpacity(context.isDark ? 0.25 : 0.08),
                      AppTheme.primaryEnd.withOpacity(context.isDark ? 0.15 : 0.04),
                    ],
                  )
                : null,
            color: widget.isVisited ? null : Colors.transparent,
            borderRadius: BorderRadius.vertical(
              top: widget.index == 0 ? const Radius.circular(16) : Radius.zero,
              bottom: widget.isLast ? const Radius.circular(16) : Radius.zero,
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    widget.isVisited
                        ? Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primaryStart.withOpacity(0.35),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Icon(widget.icon, color: Colors.white, size: 18),
                          )
                        : Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: context.isDark ? AppTheme.darkCard : const Color(0xFFF2F2F7),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(widget.icon, color: AppTheme.primaryStart, size: 18),
                          ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        widget.label,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: widget.isVisited ? AppTheme.primaryStart : context.textColor,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: widget.isVisited ? AppTheme.primaryStart : context.subtextColor,
                      size: 20,
                    ),
                  ],
                ),
              ),
              if (!widget.isLast)
                Padding(
                  padding: const EdgeInsets.only(left: 66),
                  child: Divider(height: 0.5, thickness: 0.5, color: context.dividerColor),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// HALAMAN 2 - COUNTER
// ============================================================
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> with TickerProviderStateMixin {
  int _counter = 0;
  late AnimationController _animController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
    _scaleAnim = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _updateCounter(int delta) {
    setState(() => _counter += delta);
    _animController.forward().then((_) => _animController.reverse());
  }

  LinearGradient get _counterGradient {
    if (_counter < 0) {
      return const LinearGradient(colors: [Color(0xFFEF4444), Color(0xFFDC2626)]);
    } else if (_counter == 0) {
      return const LinearGradient(colors: [Color(0xFF9CA3AF), Color(0xFF6B7280)]);
    } else {
      return AppTheme.primaryGradient;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: const IOSAppBar(title: 'Counter'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Counter display with gradient ring
            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: context.isDark
                    ? LinearGradient(
                        colors: [AppTheme.darkCard, AppTheme.darkSurface],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: context.isDark ? null : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: (_counter < 0 ? const Color(0xFFEF4444) : AppTheme.primaryStart).withOpacity(0.25),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Gradient ring
                  Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: SweepGradient(
                        colors: [
                          AppTheme.primaryStart.withOpacity(0.3),
                          AppTheme.primaryEnd.withOpacity(0.1),
                          AppTheme.primaryStart.withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    width: 204,
                    height: 204,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: context.isDark ? AppTheme.darkCard : Colors.white,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Counter',
                          style: TextStyle(color: context.subtextColor, fontSize: 14, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 4),
                      ScaleTransition(
                        scale: _scaleAnim,
                        child: ShaderMask(
                          shaderCallback: (bounds) => _counterGradient.createShader(bounds),
                          child: Text(
                            '$_counter',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 72,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -3,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 48),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _GradientCircleButton(
                  icon: Icons.remove_rounded,
                  gradient: const LinearGradient(colors: [Color(0xFFEF4444), Color(0xFFDC2626)]),
                  onTap: () => _updateCounter(-1),
                ),
                const SizedBox(width: 24),
                _GradientCircleButton(
                  icon: Icons.refresh_rounded,
                  gradient: const LinearGradient(colors: [Color(0xFF9CA3AF), Color(0xFF6B7280)]),
                  onTap: () {
                    setState(() => _counter = 0);
                    _animController.forward().then((_) => _animController.reverse());
                  },
                ),
                const SizedBox(width: 24),
                _GradientCircleButton(
                  icon: Icons.add_rounded,
                  gradient: AppTheme.primaryGradient,
                  onTap: () => _updateCounter(1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GradientCircleButton extends StatelessWidget {
  final IconData icon;
  final LinearGradient gradient;
  final VoidCallback onTap;

  const _GradientCircleButton({required this.icon, required this.gradient, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          gradient: gradient,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: gradient.colors.first.withOpacity(0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 30),
      ),
    );
  }
}

// ============================================================
// HALAMAN 3 - WIDGET BERTINGKAT
// ============================================================
class WidgetBertingkatPage extends StatelessWidget {
  const WidgetBertingkatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: const IOSAppBar(title: 'Widget Bertingkat'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryStart.withOpacity(0.15), AppTheme.primaryEnd.withOpacity(0.1)],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.primaryStart.withOpacity(0.3)),
              ),
              child: const Text('Contoh Widget Bertingkat',
                  style: TextStyle(color: AppTheme.primaryStart, fontSize: 12, fontWeight: FontWeight.w600)),
            ),

            const SizedBox(height: 16),

            Container(
              decoration: BoxDecoration(
                color: context.surface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(context.isDark ? 0.3 : 0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.network(
                      'https://picsum.photos/seed/borobudur/600/300',
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          height: 200,
                          color: context.isDark ? AppTheme.darkCard : const Color(0xFFF2F2F7),
                          child: const Center(child: CircularProgressIndicator(color: AppTheme.primaryStart)),
                        );
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppTheme.accentGreen.withOpacity(0.15), AppTheme.accentGreen.withOpacity(0.08)],
                            ),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppTheme.accentGreen.withOpacity(0.3)),
                          ),
                          child: const Text('Destinasi Wisata',
                              style: TextStyle(color: AppTheme.accentGreen, fontSize: 11, fontWeight: FontWeight.w600)),
                        ),
                        const SizedBox(height: 12),
                        Text('Candi Borobudur',
                            style: TextStyle(color: context.textColor, fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: -0.5)),
                        const SizedBox(height: 8),
                        Text(
                          'Candi Borobudur adalah sebuah candi Buddha yang terletak di Magelang, Jawa Tengah. Candi ini merupakan salah satu monumen Buddha terbesar di dunia dan telah ditetapkan sebagai Situs Warisan Dunia UNESCO.',
                          style: TextStyle(color: context.subtextColor, fontSize: 14, height: 1.6),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            _InfoChip(icon: Icons.location_on_outlined, label: 'Magelang, Jawa Tengah'),
                            const SizedBox(width: 12),
                            _InfoChip(icon: Icons.star_rounded, label: '4.9'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: _MiniCard(
                    icon: Icons.layers_outlined,
                    title: 'StatelessWidget',
                    subtitle: 'Widget tanpa state',
                    gradient: AppTheme.primaryGradient,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MiniCard(
                    icon: Icons.sync_rounded,
                    title: 'StatefulWidget',
                    subtitle: 'Widget dengan state',
                    gradient: const LinearGradient(
                      colors: [Color(0xFF7C3AED), Color(0xFF6D28D9)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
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
    return Row(
      children: [
        Icon(icon, size: 14, color: context.subtextColor),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: context.subtextColor, fontSize: 12)),
      ],
    );
  }
}

class _MiniCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final LinearGradient gradient;

  const _MiniCard({required this.icon, required this.title, required this.subtitle, required this.gradient});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(context.isDark ? 0.3 : 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(color: gradient.colors.first.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3)),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 10),
          Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: context.textColor)),
          const SizedBox(height: 2),
          Text(subtitle, style: TextStyle(fontSize: 11, color: context.subtextColor)),
        ],
      ),
    );
  }
}

// ============================================================
// HALAMAN 4 - USER INPUT EXAMPLE
// ============================================================
class UserInputPage extends StatefulWidget {
  const UserInputPage({super.key});

  @override
  State<UserInputPage> createState() => _UserInputPageState();
}

class _UserInputPageState extends State<UserInputPage> {
  String _inputText = '';
  final TextEditingController _controller = TextEditingController();
  int _charCount = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: const IOSAppBar(title: 'User Input Example'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: context.surface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(context.isDark ? 0.3 : 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Masukkan Teks',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: context.textColor)),
                  const SizedBox(height: 4),
                  Text('Ketik sesuatu dan lihat hasilnya secara real-time',
                      style: TextStyle(fontSize: 13, color: context.subtextColor)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _controller,
                    onChanged: (value) {
                      setState(() {
                        _inputText = value;
                        _charCount = value.length;
                      });
                    },
                    maxLines: 3,
                    style: TextStyle(color: context.textColor),
                    decoration: InputDecoration(
                      hintText: 'Enter some text...',
                      hintStyle: TextStyle(color: context.subtextColor.withOpacity(0.5)),
                      filled: true,
                      fillColor: context.isDark ? AppTheme.darkBg : const Color(0xFFF2F2F7),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.primaryStart, width: 2),
                      ),
                      contentPadding: const EdgeInsets.all(16),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('$_charCount karakter', style: TextStyle(color: context.subtextColor, fontSize: 12)),
                      if (_inputText.isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            _controller.clear();
                            setState(() { _inputText = ''; _charCount = 0; });
                          },
                          child: ShaderMask(
                            shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
                            child: const Text('Hapus',
                                style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: _inputText.isEmpty ? null : AppTheme.heroGradient,
                color: _inputText.isEmpty ? context.surface : null,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: _inputText.isEmpty
                        ? Colors.black.withOpacity(context.isDark ? 0.3 : 0.06)
                        : AppTheme.primaryStart.withOpacity(0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.format_quote_rounded,
                          color: _inputText.isEmpty ? context.subtextColor : Colors.white70, size: 20),
                      const SizedBox(width: 8),
                      Text('Output Real-time',
                          style: TextStyle(
                            color: _inputText.isEmpty ? context.subtextColor : Colors.white70,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          )),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _inputText.isEmpty ? 'Teks akan muncul di sini...' : _inputText,
                    style: TextStyle(
                      color: _inputText.isEmpty ? context.subtextColor.withOpacity(0.5) : Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      fontStyle: _inputText.isEmpty ? FontStyle.italic : FontStyle.normal,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            if (_inputText.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(context.isDark ? 0.3 : 0.06), blurRadius: 10)],
                ),
                child: Row(
                  children: [
                    _StatBox(label: 'Karakter', value: '$_charCount',
                        gradient: AppTheme.primaryGradient),
                    _divider(context),
                    _StatBox(label: 'Kata',
                        value: '${_inputText.trim().isEmpty ? 0 : _inputText.trim().split(RegExp(r'\s+')).length}',
                        gradient: const LinearGradient(colors: [Color(0xFF10B981), Color(0xFF059669)])),
                    _divider(context),
                    _StatBox(label: 'Kalimat',
                        value: '${_inputText.split(RegExp(r'[.!?]')).where((s) => s.trim().isNotEmpty).length}',
                        gradient: const LinearGradient(colors: [Color(0xFFF59E0B), Color(0xFFD97706)])),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _divider(BuildContext context) => Container(
        width: 1, height: 40,
        color: context.dividerColor,
        margin: const EdgeInsets.symmetric(horizontal: 16),
      );
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final LinearGradient gradient;

  const _StatBox({required this.label, required this.value, required this.gradient});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => gradient.createShader(bounds),
            child: Text(value,
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(color: context.subtextColor, fontSize: 11)),
        ],
      ),
    );
  }
}

// ============================================================
// HALAMAN 5 - DYNAMIC LIST EXAMPLE
// ============================================================
class DynamicListPage extends StatefulWidget {
  const DynamicListPage({super.key});

  @override
  State<DynamicListPage> createState() => _DynamicListPageState();
}

class _DynamicListPageState extends State<DynamicListPage> {
  final List<Map<String, dynamic>> _items = [
    {'name': 'Apple', 'icon': '🍎'},
    {'name': 'Banana', 'icon': '🍌'},
    {'name': 'Orange', 'icon': '🍊'},
  ];

  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _addItem() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _items.add({'name': text, 'icon': '📦'});
      _textController.clear();
    });
  }

  void _removeItem(int index) {
    setState(() => _items.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: const IOSAppBar(title: 'Dynamic List Example'),
      body: Column(
        children: [
          Container(
            color: context.surface,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppTheme.primaryStart.withOpacity(0.15), AppTheme.primaryEnd.withOpacity(0.1)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.primaryStart.withOpacity(0.3)),
                  ),
                  child: Text('${_items.length} item',
                      style: const TextStyle(color: AppTheme.primaryStart, fontSize: 13, fontWeight: FontWeight.w600)),
                ),
                const Spacer(),
                Text('Geser kiri untuk hapus', style: TextStyle(color: context.subtextColor, fontSize: 12)),
              ],
            ),
          ),

          Expanded(
            child: _items.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox_outlined, size: 64, color: context.subtextColor.withOpacity(0.3)),
                        const SizedBox(height: 12),
                        Text('Daftar kosong', style: TextStyle(color: context.subtextColor, fontSize: 16)),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: _items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      return Dismissible(
                        key: Key('${_items[index]['name']}_$index'),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
                        ),
                        onDismissed: (_) => _removeItem(index),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: context.surface,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(context.isDark ? 0.2 : 0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppTheme.primaryStart.withOpacity(0.15),
                                      AppTheme.primaryEnd.withOpacity(0.08),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Center(child: Text(_items[index]['icon'], style: const TextStyle(fontSize: 22))),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(_items[index]['name'],
                                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: context.textColor)),
                              ),
                              Text('#${index + 1}', style: TextStyle(color: context.subtextColor, fontSize: 13)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),

          Container(
            padding: EdgeInsets.only(
              left: 16, right: 16, top: 12,
              bottom: MediaQuery.of(context).viewInsets.bottom + 12,
            ),
            decoration: BoxDecoration(
              color: context.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(context.isDark ? 0.3 : 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    onSubmitted: (_) => _addItem(),
                    style: TextStyle(color: context.textColor),
                    decoration: InputDecoration(
                      hintText: 'Tambah item baru...',
                      hintStyle: TextStyle(color: context.subtextColor.withOpacity(0.5)),
                      filled: true,
                      fillColor: context.isDark ? AppTheme.darkBg : const Color(0xFFF2F2F7),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: _addItem,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryStart.withOpacity(0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.add_rounded, color: Colors.white),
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

// ============================================================
// HALAMAN 6 - NAVIGASI SEDERHANA
// ============================================================
class NavigasiSederhanaPage extends StatelessWidget {
  const NavigasiSederhanaPage({super.key});

  static const List<Map<String, dynamic>> _categories = [
    {'label': 'Pantai', 'icon': Icons.beach_access, 'gradient': [Color(0xFF0EA5E9), Color(0xFF0284C7)], 'emoji': '🏖️'},
    {'label': 'Gunung', 'icon': Icons.terrain, 'gradient': [Color(0xFF10B981), Color(0xFF059669)], 'emoji': '⛰️'},
    {'label': 'Budaya', 'icon': Icons.museum, 'gradient': [Color(0xFFF59E0B), Color(0xFFD97706)], 'emoji': '🏛️'},
    {'label': 'Kuliner', 'icon': Icons.restaurant, 'gradient': [Color(0xFFEF4444), Color(0xFFDC2626)], 'emoji': '🍜'},
    {'label': 'Alam', 'icon': Icons.nature, 'gradient': [Color(0xFF22C55E), Color(0xFF16A34A)], 'emoji': '🌿'},
    {'label': 'Sejarah', 'icon': Icons.account_balance, 'gradient': [Color(0xFF8B5CF6), Color(0xFF7C3AED)], 'emoji': '🏰'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: const IOSAppBar(title: 'Navigasi Sederhana'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pilih Kategori',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: context.textColor, letterSpacing: -0.5)),
            const SizedBox(height: 4),
            Text('Tap untuk menjelajahi setiap kategori',
                style: TextStyle(color: context.subtextColor, fontSize: 14)),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.1,
                ),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final gradientColors = cat['gradient'] as List<Color>;
                  final gradient = LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradientColors,
                  );
                  return _CategoryCard(
                    label: cat['label'],
                    icon: cat['icon'],
                    gradient: gradient,
                    emoji: cat['emoji'],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => _CategoryDetailPage(
                            title: cat['label'],
                            icon: cat['icon'],
                            gradient: gradient,
                            emoji: cat['emoji'],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatefulWidget {
  final String label;
  final IconData icon;
  final LinearGradient gradient;
  final String emoji;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.label, required this.icon, required this.gradient,
    required this.emoji, required this.onTap,
  });

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 100),
      lowerBound: 0.93, upperBound: 1.0, value: 1.0,
    );
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _ctrl,
      child: GestureDetector(
        onTapDown: (_) => _ctrl.reverse(),
        onTapUp: (_) { _ctrl.forward(); widget.onTap(); },
        onTapCancel: () => _ctrl.forward(),
        child: Container(
          decoration: BoxDecoration(
            gradient: widget.gradient,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: widget.gradient.colors.first.withOpacity(0.4),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -10, bottom: -10,
                child: Text(widget.emoji, style: const TextStyle(fontSize: 64)),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(widget.icon, color: Colors.white, size: 22),
                    ),
                    const Spacer(),
                    Text(widget.label,
                        style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                    const Text('Lihat selengkapnya →',
                        style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryDetailPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final LinearGradient gradient;
  final String emoji;

  const _CategoryDetailPage({required this.title, required this.icon, required this.gradient, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              background: Container(
                decoration: BoxDecoration(gradient: gradient),
                child: Center(child: Text(emoji, style: const TextStyle(fontSize: 80))),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: context.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) => gradient.createShader(bounds),
                      child: Icon(icon, color: Colors.white, size: 48),
                    ),
                    const SizedBox(height: 12),
                    Text('Kategori $title',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: context.textColor)),
                    const SizedBox(height: 8),
                    Text('Ini adalah halaman detail kategori.\nAnda berhasil melakukan navigasi!',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: context.subtextColor, height: 1.5)),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: gradient,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: gradient.colors.first.withOpacity(0.35),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('Kembali',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// HALAMAN 7 - GRID VIEW
// ============================================================
class GridViewPage extends StatelessWidget {
  const GridViewPage({super.key});

  static const List<Map<String, dynamic>> _gridItems = [
    {'label': 'Home', 'icon': Icons.home_rounded, 'gradient': [Color(0xFF0EA5E9), Color(0xFF0284C7)]},
    {'label': 'Search', 'icon': Icons.search_rounded, 'gradient': [Color(0xFF10B981), Color(0xFF059669)]},
    {'label': 'Favorite', 'icon': Icons.favorite_rounded, 'gradient': [Color(0xFFEF4444), Color(0xFFDC2626)]},
    {'label': 'Profile', 'icon': Icons.person_rounded, 'gradient': [Color(0xFF8B5CF6), Color(0xFF7C3AED)]},
    {'label': 'Settings', 'icon': Icons.settings_rounded, 'gradient': [Color(0xFF9CA3AF), Color(0xFF6B7280)]},
    {'label': 'Camera', 'icon': Icons.camera_alt_rounded, 'gradient': [Color(0xFFF59E0B), Color(0xFFD97706)]},
    {'label': 'Music', 'icon': Icons.music_note_rounded, 'gradient': [Color(0xFFEC4899), Color(0xFFDB2777)]},
    {'label': 'Map', 'icon': Icons.map_rounded, 'gradient': [Color(0xFF22C55E), Color(0xFF16A34A)]},
    {'label': 'Notif', 'icon': Icons.notifications_rounded, 'gradient': [Color(0xFF38BDF8), Color(0xFF0284C7)]},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: const IOSAppBar(title: 'Grid View'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Icon Grid',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: context.textColor, letterSpacing: -0.5)),
            const SizedBox(height: 4),
            Text('${_gridItems.length} item dalam format 3 kolom',
                style: TextStyle(color: context.subtextColor, fontSize: 14)),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                children: _gridItems.map((item) {
                  final gradientColors = item['gradient'] as List<Color>;
                  return _GridItem(
                    label: item['label'],
                    icon: item['icon'],
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: gradientColors,
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GridItem extends StatefulWidget {
  final String label;
  final IconData icon;
  final LinearGradient gradient;

  const _GridItem({required this.label, required this.icon, required this.gradient});

  @override
  State<_GridItem> createState() => _GridItemState();
}

class _GridItemState extends State<_GridItem> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 100),
      lowerBound: 0.9, upperBound: 1.0, value: 1.0,
    );
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _ctrl,
      child: GestureDetector(
        onTapDown: (_) { _ctrl.reverse(); setState(() => _pressed = true); },
        onTapUp: (_) {
          _ctrl.forward();
          Future.delayed(const Duration(milliseconds: 300), () => setState(() => _pressed = false));
        },
        onTapCancel: () { _ctrl.forward(); setState(() => _pressed = false); },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            gradient: _pressed ? widget.gradient : null,
            color: _pressed ? null : context.surface,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: _pressed
                    ? widget.gradient.colors.first.withOpacity(0.45)
                    : Colors.black.withOpacity(context.isDark ? 0.2 : 0.06),
                blurRadius: _pressed ? 16 : 10,
                offset: Offset(0, _pressed ? 6.0 : 3.0),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: _pressed ? null : LinearGradient(
                    colors: [
                      widget.gradient.colors.first.withOpacity(context.isDark ? 0.25 : 0.15),
                      widget.gradient.colors.last.withOpacity(context.isDark ? 0.15 : 0.08),
                    ],
                  ),
                  color: _pressed ? Colors.white.withOpacity(0.2) : null,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: _pressed
                    ? Icon(widget.icon, color: Colors.white, size: 26)
                    : ShaderMask(
                        shaderCallback: (bounds) => widget.gradient.createShader(bounds),
                        child: Icon(widget.icon, color: Colors.white, size: 26),
                      ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.label,
                style: TextStyle(
                  color: _pressed ? Colors.white : context.textColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// HALAMAN 8 - TENTANG SAYA
// ============================================================
class TentangSayaPage extends StatelessWidget {
  const TentangSayaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: const IOSAppBar(title: 'Tentang Saya'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header with gradient
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: context.surface,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(context.isDark ? 0.3 : 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 32),
                  // Avatar with gradient ring
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      gradient: AppTheme.heroGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryStart.withOpacity(0.4),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 56,
                      backgroundImage: AssetImage('assets/Saya.jpeg'),
                    ),
                  ),

                  const SizedBox(height: 20),

                  ShaderMask(
                    shaderCallback: (bounds) => AppTheme.heroGradient.createShader(bounds),
                    child: const Text(
                      'Muhammad Dzikri Sagara',
                      style: TextStyle(
                        fontSize: 24, fontWeight: FontWeight.w800,
                        color: Colors.white, letterSpacing: -0.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppTheme.primaryStart.withOpacity(0.15), AppTheme.primaryEnd.withOpacity(0.1)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.primaryStart.withOpacity(0.3)),
                    ),
                    child: const Text('NPM: 20241320004',
                        style: TextStyle(color: AppTheme.primaryStart, fontSize: 14, fontWeight: FontWeight.w600)),
                  ),

                  const SizedBox(height: 12),

                  Text('Mahasiswa Sistem Informasi · UKRI',
                      style: TextStyle(color: context.subtextColor, fontSize: 14)),

                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _SocialButton(icon: Icons.school_outlined, label: 'UKRI',
                          url: 'https://www.instagram.com/universitaskebangsaan.ri/'),
                      const SizedBox(width: 12),
                      _SocialButton(icon: Icons.code_rounded, label: 'GitHub',
                          url: 'https://github.com/dzikri15'),
                      const SizedBox(width: 12),
                      _SocialButton(icon: Icons.phone_android_rounded, label: 'Flutter',
                          url: 'https://flutter.dev'),
                    ],
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('TENTANG',
                      style: TextStyle(color: context.subtextColor, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 0.8)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: context.surface,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(context.isDark ? 0.2 : 0.05), blurRadius: 10, offset: const Offset(0, 4))],
                    ),
                    child: Text(
                      'Mahasiswa Sistem Informasi UKRI yang passionate di bidang teknologi dan pengembangan aplikasi mobile. Saya senang mempelajari hal-hal baru dan terus mengembangkan kemampuan di bidang pemrograman, khususnya Flutter dan mobile development.',
                      style: TextStyle(color: context.textColor.withOpacity(0.85), fontSize: 15, height: 1.6),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text('INFORMASI',
                      style: TextStyle(color: context.subtextColor, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 0.8)),
                  const SizedBox(height: 8),

                  Container(
                    decoration: BoxDecoration(
                      color: context.surface,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(context.isDark ? 0.2 : 0.05), blurRadius: 10, offset: const Offset(0, 4))],
                    ),
                    child: Column(
                      children: [
                        _InfoRow(icon: Icons.badge_outlined, label: 'NPM', value: '20241320004', isFirst: true),
                        _InfoRow(icon: Icons.person_outline_rounded, label: 'Nama', value: 'Muhammad Dzikri Sagara'),
                        _InfoRow(icon: Icons.school_outlined, label: 'Program Studi', value: 'Sistem Informasi'),
                        _InfoRow(icon: Icons.account_balance_outlined, label: 'Universitas', value: 'UKRI'),
                        _InfoRow(icon: Icons.class_outlined, label: 'Kelas', value: 'A1', isLast: true),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text('SKILLS',
                      style: TextStyle(color: context.subtextColor, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 0.8)),
                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ['Flutter', AppTheme.primaryGradient],
                      ['Dart', const LinearGradient(colors: [Color(0xFF0EA5E9), Color(0xFF0284C7)])],
                      ['Laravel', const LinearGradient(colors: [Color(0xFFEF4444), Color(0xFFDC2626)])],
                      ['MySQL', const LinearGradient(colors: [Color(0xFF0EA5E9), Color(0xFF075985)])],
                      ['REST API', const LinearGradient(colors: [Color(0xFF10B981), Color(0xFF059669)])],
                      ['Docker', const LinearGradient(colors: [Color(0xFF38BDF8), Color(0xFF0284C7)])],
                      ['Git', const LinearGradient(colors: [Color(0xFFF97316), Color(0xFFEA580C)])],
                      ['UI/UX', const LinearGradient(colors: [Color(0xFFEC4899), Color(0xFFDB2777)])],
                    ].map((skill) {
                      final label = skill[0] as String;
                      final gradient = skill[1] as LinearGradient;
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: context.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: gradient.colors.first.withOpacity(0.3)),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(context.isDark ? 0.2 : 0.05), blurRadius: 8)],
                        ),
                        child: ShaderMask(
                          shaderCallback: (bounds) => gradient.createShader(bounds),
                          child: Text(label,
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String url;

  const _SocialButton({required this.icon, required this.label, required this.url});

  Future<void> _launchUrl() async {
    if (await canLaunchUrlString(url)) await launchUrlString(url);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: _launchUrl,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppTheme.primaryStart.withOpacity(context.isDark ? 0.25 : 0.1), AppTheme.primaryEnd.withOpacity(context.isDark ? 0.15 : 0.06)],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.primaryStart.withOpacity(0.25)),
        ),
        child: Row(
          children: [
            ShaderMask(
              shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
              child: Icon(icon, size: 16, color: Colors.white),
            ),
            const SizedBox(width: 6),
            ShaderMask(
              shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
              child: Text(label,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isFirst;
  final bool isLast;

  const _InfoRow({
    required this.icon, required this.label, required this.value,
    this.isFirst = false, this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primaryStart.withOpacity(0.2), AppTheme.primaryEnd.withOpacity(0.1)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ShaderMask(
                  shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
                  child: Icon(icon, size: 16, color: Colors.white),
                ),
              ),
              const SizedBox(width: 12),
              Text(label, style: TextStyle(color: context.subtextColor, fontSize: 14)),
              const Spacer(),
              Flexible(
                child: Text(value,
                    textAlign: TextAlign.right,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.textColor)),
              ),
            ],
          ),
        ),
        if (!isLast)
          Padding(
            padding: const EdgeInsets.only(left: 60),
            child: Divider(height: 0.5, thickness: 0.5, color: context.dividerColor),
          ),
      ],
    );
  }
}
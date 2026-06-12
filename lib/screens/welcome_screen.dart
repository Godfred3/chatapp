import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade1;
  late final Animation<double> _fade2;
  late final Animation<double> _fade3;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fade1 = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
    );
    _fade2 = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.2, 0.6, curve: Curves.easeOut),
    );
    _fade3 = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ---------- Header ----------
            Container(
              height: 56,
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.forum, color: colors.primary, size: 28),
                  const SizedBox(width: 8),
                  Text(
                    'Uni-Chat',
                    style: (textTheme.titleLarge ?? textTheme.headlineSmall)
                        ?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.primary,
                        ),
                  ),
                ],
              ),
            ),

            // ---------- Main content ----------
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),

                        // ---------- Animated image card ----------
                        FadeTransition(
                          opacity: _fade1,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.1),
                              end: Offset.zero,
                            ).animate(_fade1),
                            child: AspectRatio(
                              aspectRatio: 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: colors.primary.withOpacity(0.08),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Stack(
                                  children: [
                                    // Soft colour pulse background
                                    AnimatedBuilder(
                                      animation: _controller,
                                      builder: (context, _) {
                                        return Container(
                                          color: colors.primaryContainer
                                              .withOpacity(0.2 + 0.05 * _controller.value),
                                        );
                                      },
                                    ),
                                    // University image
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: Image.network(
                                        'https://lh3.googleusercontent.com/aida-public/AB6AXuBM-a7EZpj1dWa706vwjXPUb-lAc0lWqBubTRIL-jPh6doj3av2AFhzth1TVQY_e2nf35_Lnr-tfUlRQ85nwvnl9HAlSUbKICNyAfJh0aYkAkMGY30GwV4b5f5VzEpLZAQB1P0LiVYL1HtzKWl1Y6OebzFGKTxzb-Mj1PX2DRuah5Nqq0JdP8RKGr4Qwpca934JzsCEN7JVGIglTsziaftqY3wFlOQ_VweF2GR_5jCFRS_nOZwTGN3M1xzJTZ2K99y1FmTRLWZlDWXL',
                                        width: double.infinity,
                                        height: double.infinity,
                                        fit: BoxFit.cover,
                                        loadingBuilder: (context, child, loadingProgress) {
                                          if (loadingProgress == null) return child;
                                          return Center(
                                            child: CircularProgressIndicator(
                                              value: loadingProgress.expectedTotalBytes != null
                                                  ? loadingProgress.cumulativeBytesLoaded /
                                                      loadingProgress.expectedTotalBytes!
                                                  : null,
                                            ),
                                          );
                                        },
                                        errorBuilder: (context, error, stackTrace) => Center(
                                          child: Icon(
                                            Icons.groups_rounded,
                                            size: 120,
                                            color: colors.primary.withOpacity(0.7),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        // ---------- Welcome text ----------
                        FadeTransition(
                          opacity: _fade2,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.1),
                              end: Offset.zero,
                            ).animate(_fade2),
                            child: Column(
                              children: [
                                Text(
                                  'Welcome to Uni-Chat',
                                  textAlign: TextAlign.center,
                                  style: (textTheme.headlineMedium ??
                                          textTheme.headlineSmall)
                                      ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: colors.primary,
                                      ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Secure, real-time messaging for your university journey. Connect with peers, faculty, and campus groups effortlessly.',
                                  textAlign: TextAlign.center,
                                  style: textTheme.bodyLarge?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // ---------- Security badge ----------
                        FadeTransition(
                          opacity: _fade2,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: colors.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.lock,
                                  size: 14,
                                  color: colors.secondary,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'End-to-End Encrypted',
                                  style: textTheme.labelSmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        // ---------- Next button ----------
                        FadeTransition(
                          opacity: _fade3,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.15),
                              end: Offset.zero,
                            ).animate(_fade3),
                            child: SizedBox(
                              width: double.infinity,
                              child: FilledButton.icon(
                                onPressed: () =>
                                    Navigator.pushNamed(context, '/auth'),
                                icon: const Icon(Icons.arrow_forward_rounded),
                                label: const Text('Next'),
                                style: FilledButton.styleFrom(
                                  minimumSize: const Size.fromHeight(54),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(28),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // ---------- Disclaimer ----------
                        FadeTransition(
                          opacity: _fade3,
                          child: Text(
                            'By continuing, you agree to the University Code of Conduct.',
                            textAlign: TextAlign.center,
                            style: textTheme.labelMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
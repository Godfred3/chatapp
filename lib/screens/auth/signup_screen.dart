import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _studentIdController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _studentIdController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width >= 1024; // lg breakpoint

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: Flex(
          direction: Axis.horizontal,
          children: [
            // Left branding pane (only on wide screens)
            if (isWide) Expanded(child: _buildLeftPane(colors, textTheme)),
            // Right form pane
            Expanded(
              child: _buildRightPane(colors, textTheme, isWide),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Left hero pane ----------
  Widget _buildLeftPane(ColorScheme colors, TextTheme textTheme) {
    return Stack(
      children: [
        // Background image
        Positioned.fill(
          child: Image.network(
            'https://lh3.googleusercontent.com/aida-public/AB6AXuCRoEw5YZfCoWkuiZnFuDfuJ1XZtUzlMEuEW5AL3s4-gN2m15UiCgwQzvbcCTn1Q-2NF__7tRVj8pA2GjyJ39aNrgO3gqjeTQtpiK0gvBbejLPgawio-lZn1ycTpfBGx5EPfoQ6tPj0J5RPT7nLF21wiH2k6ubU_N32Xh8pCCkAiGoJrf4wXOtOd-Yz14N0meGQFKV58Q9wQfZxAeLj7OyeNZswZfKEISUuuQl601gzI4zQbDo5K14yKLAAqbk9hcP210LayGjIE21V',
            fit: BoxFit.cover,
            loadingBuilder: (_, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                color: colors.primary,
                child: const Center(child: CircularProgressIndicator()),
              );
            },
            errorBuilder: (_, _, _) => Container(
              color: colors.primary,
              child: Icon(Icons.groups, size: 80, color: colors.onPrimary.withOpacity(0.6)),
            ),
          ),
        ),
        // Gradient overlay
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  colors.primary.withOpacity(0.2),
                  colors.primary,
                ],
              ),
            ),
          ),
        ),
        // Content
        Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              // Logo
              Row(
                children: [
                  Icon(Icons.forum, color: colors.onPrimary, size: 36),
                  const SizedBox(width: 12),
                  Text(
                    'Uni-Chat',
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.onPrimary,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Tagline
              Text(
                'Your campus, connected.',
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.onPrimary,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Join the secure communication network designed exclusively for university students and faculty. Discuss coursework, coordinate projects, and stay updated with official announcements.',
                style: textTheme.bodyLarge?.copyWith(
                  color: colors.primaryFixedDim,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------- Right form pane ----------
  Widget _buildRightPane(ColorScheme colors, TextTheme textTheme, bool isWide) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Mobile logo (visible only when not wide)
              if (!isWide) ...[
                Row(
                  children: [
                    Icon(Icons.forum, color: colors.primary, size: 28),
                    const SizedBox(width: 8),
                    Text(
                      'Uni-Chat',
                      style: (textTheme.headlineSmall ?? textTheme.titleLarge)
                          ?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colors.primary,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],
              // Header
              Text(
                'Create Account',
                style: (textTheme.headlineMedium ?? textTheme.headlineSmall)
                    ?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.onSurface,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter your details to join the university network.',
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),

              // Form
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Full Name
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'Full Name',
                        hintText: 'e.g. Jane Doe',
                        prefixIcon: const Icon(Icons.person_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: colors.surfaceContainerLowest,
                      ),
                      validator: (v) =>
                          v == null || v.trim().isEmpty ? 'Name is required' : null,
                    ),
                    const SizedBox(height: 20),

                    // Student ID and Email row
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _studentIdController,
                            decoration: InputDecoration(
                              labelText: 'Student ID',
                              hintText: '10-digit ID',
                              prefixIcon: const Icon(Icons.badge_outlined),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              filled: true,
                              fillColor: colors.surfaceContainerLowest,
                            ),
                            keyboardType: TextInputType.text,
                            validator: (v) =>
                                v == null || v.trim().isEmpty ? 'Student ID required' : null,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              labelText: 'University Email',
                              hintText: '@university.edu',
                              prefixIcon: const Icon(Icons.mail_outline),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              filled: true,
                              fillColor: colors.surfaceContainerLowest,
                            ),
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) return 'Email required';
                              if (!v.contains('@')) return 'Enter a valid email';
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Password
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: 'Create a strong password',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () =>
                              setState(() => _obscurePassword = !_obscurePassword),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: colors.surfaceContainerLowest,
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Password is required';
                        if (v.length < 6) return 'Minimum 6 characters';
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                    // Confirm Password
                    TextFormField(
                      controller: _confirmPasswordController,
                      obscureText: _obscureConfirmPassword,
                      decoration: InputDecoration(
                        labelText: 'Confirm Password',
                        hintText: 'Repeat your password',
                        prefixIcon: const Icon(Icons.lock_reset),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () => setState(
                              () => _obscureConfirmPassword = !_obscureConfirmPassword),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: colors.surfaceContainerLowest,
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Please confirm your password';
                        if (v != _passwordController.text) return 'Passwords do not match';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Terms checkbox
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: _agreedToTerms,
                          onChanged: (val) =>
                              setState(() => _agreedToTerms = val ?? false),
                          activeColor: colors.primary,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: RichText(
                              text: TextSpan(
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                                children: [
                                  const TextSpan(
                                      text: 'I agree to the '),
                                  TextSpan(
                                    text: 'Terms of Service',
                                    style: TextStyle(
                                      color: colors.primary,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                  const TextSpan(text: ' and '),
                                  TextSpan(
                                    text: 'Privacy Policy',
                                    style: TextStyle(
                                      color: colors.primary,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                  const TextSpan(
                                      text:
                                          '. I confirm I am an active student or faculty member.'),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Submit button
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _onSignUp,
                        icon: const Icon(Icons.arrow_forward_rounded),
                        label: const Text('Create Account'),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          backgroundColor: colors.primary,
                          foregroundColor: colors.onPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Back to login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, '/auth'),
                    style: TextButton.styleFrom(
                      foregroundColor: colors.primary,
                      textStyle: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: const Text('Log in here'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Security badge
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock_outline, size: 16, color: colors.outline),
                  const SizedBox(width: 6),
                  Text(
                    'END-TO-END ENCRYPTED ACCESS',
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.outline,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSignUp() {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You must accept the terms')),
      );
      return;
    }

    // TODO: Connect with Firebase Auth
    Navigator.pushReplacementNamed(context, '/home');
  }
}
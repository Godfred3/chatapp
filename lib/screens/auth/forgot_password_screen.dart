import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.surfaceContainer,
      body: Stack(
        children: [
          // Decorative background blobs
          Positioned(
            top: -MediaQuery.sizeOf(context).height * 0.1,
            left: -MediaQuery.sizeOf(context).width * 0.1,
            child: Container(
              width: MediaQuery.sizeOf(context).width * 0.6,
              height: MediaQuery.sizeOf(context).height * 0.4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.primaryFixed.withOpacity(0.4),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.6,
            right: -MediaQuery.sizeOf(context).width * 0.1,
            child: Container(
              width: MediaQuery.sizeOf(context).width * 0.5,
              height: MediaQuery.sizeOf(context).height * 0.3,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.tertiaryFixed.withOpacity(0.3),
              ),
            ),
          ),

          // Main content
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 448),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Card
                    Container(
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: colors.shadow.withOpacity(0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        border: Border.all(color: colors.surfaceContainerHigh),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          // Top strip
                          Container(
                            height: 4,
                            color: colors.primary,
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                            child: Column(
                              children: [
                                // Icon container
                                Container(
                                  width: 64,
                                  height: 64,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: colors.primaryContainer,
                                    boxShadow: [
                                      BoxShadow(
                                        color: colors.primary.withOpacity(0.15),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.lock_reset_rounded,
                                    size: 32,
                                    color: colors.onPrimaryContainer,
                                  ),
                                ),
                                const SizedBox(height: 24),

                                // Title
                                Text(
                                  'Forgot Password?',
                                  style: (textTheme.headlineMedium ??
                                          textTheme.headlineSmall)
                                      ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: colors.primary,
                                      ),
                                ),
                                const SizedBox(height: 8),

                                // Subtitle
                                Text(
                                  "We'll send a link to your student email to reset your password.",
                                  textAlign: TextAlign.center,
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
                                      // Email field
                                      TextFormField(
                                        controller: _emailController,
                                        keyboardType: TextInputType.emailAddress,
                                        textInputAction: TextInputAction.done,
                                        decoration: InputDecoration(
                                          labelText: 'University Email *',
                                          hintText: 'student@university.edu',
                                          prefixIcon: const Icon(
                                              Icons.mail_outline_rounded),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          filled: true,
                                          fillColor: colors.surface,
                                        ),
                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
                                            return 'Email is required';
                                          }
                                          if (!value.contains('@')) {
                                            return 'Enter a valid email';
                                          }
                                          return null;
                                        },
                                      ),
                                      const SizedBox(height: 24),

                                      // Send reset link button
                                      SizedBox(
                                        width: double.infinity,
                                        child: FilledButton.icon(
                                          onPressed: () {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              // TODO: Send reset email
                                              Navigator.pop(context);
                                            }
                                          },
                                          icon: const Icon(
                                              Icons.arrow_forward_rounded),
                                          label: const Text('Send Reset Link'),
                                          style: FilledButton.styleFrom(
                                            minimumSize:
                                                const Size.fromHeight(52),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(24),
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

                                // Divider
                                const Divider(
                                    color: Color(0xFFD9E4EC),
                                    height: 1,
                                    thickness: 1),
                                const SizedBox(height: 16),

                                // Back to login
                                TextButton.icon(
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(
                                      Icons.arrow_back_rounded,
                                      size: 18),
                                  label: const Text('Back to login'),
                                  style: TextButton.styleFrom(
                                    foregroundColor: colors.primary,
                                    textStyle: textTheme.labelMedium?.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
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
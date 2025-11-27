import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import '../../../core/config/fire_chat_settings.dart';
import '../../../core/utils/responsive_utils.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return Scaffold(
      backgroundColor: settings.backgroundColor,
      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(ResponsiveUtils.spacing24),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 60.h),
                    Icon(
                      settings.chatIcon,
                      size: 100.w,
                      color: settings.primaryColor,
                    ),
                    SizedBox(height: ResponsiveUtils.verticalSpacing24),
                    Text(
                      'Welcome to FireChat',
                      style: ResponsiveUtils.getAppBarTitleStyle().copyWith(
                        fontSize: 32.sp,
                        color: settings.primaryColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 48.h),
                    TextFormField(
                      controller: _emailController,
                      style: ResponsiveUtils.getChatMessageStyle(),
                      decoration: InputDecoration(
                        labelText: 'Email',
                        labelStyle: ResponsiveUtils.getHintTextStyle(),
                        prefixIcon: Icon(
                          Icons.email,
                          size: ResponsiveUtils.iconSize,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            ResponsiveUtils.borderRadius12,
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: ResponsiveUtils.spacing16,
                          vertical: ResponsiveUtils.verticalSpacing16,
                        ),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!value.contains('@')) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: ResponsiveUtils.verticalSpacing16),
                    TextFormField(
                      controller: _passwordController,
                      style: ResponsiveUtils.getChatMessageStyle(),
                      decoration: InputDecoration(
                        labelText: 'Password',
                        labelStyle: ResponsiveUtils.getHintTextStyle(),
                        prefixIcon: Icon(
                          Icons.lock,
                          size: ResponsiveUtils.iconSize,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            ResponsiveUtils.borderRadius12,
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: ResponsiveUtils.spacing16,
                          vertical: ResponsiveUtils.verticalSpacing16,
                        ),
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: ResponsiveUtils.verticalSpacing24),
                    SizedBox(
                      height: ResponsiveUtils.buttonHeight,
                      child: ElevatedButton(
                        onPressed: state is AuthLoading
                            ? null
                            : () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AuthBloc>().add(
                                    SignInWithEmailRequested(
                                      email: _emailController.text.trim(),
                                      password: _passwordController.text,
                                    ),
                                  );
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: settings.primaryColor,
                          foregroundColor: settings.onPrimaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              ResponsiveUtils.borderRadius12,
                            ),
                          ),
                        ),
                        child: state is AuthLoading
                            ? SizedBox(
                                height: 20.w,
                                width: 20.w,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.w,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                ),
                              )
                            : Text(
                                'Sign In',
                                style: ResponsiveUtils.getButtonTextStyle(),
                              ),
                      ),
                    ),
                    SizedBox(height: ResponsiveUtils.verticalSpacing16),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(color: settings.onSurfaceColor),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: ResponsiveUtils.spacing16,
                          ),
                          child: Text(
                            'OR',
                            style: ResponsiveUtils.getCaptionTextStyle(),
                          ),
                        ),
                        Expanded(
                          child: Divider(color: settings.onSurfaceColor),
                        ),
                      ],
                    ),
                    SizedBox(height: ResponsiveUtils.verticalSpacing16),
                    SizedBox(
                      height: ResponsiveUtils.buttonHeight,
                      child: OutlinedButton.icon(
                        onPressed: state is AuthLoading
                            ? null
                            : () {
                                context.read<AuthBloc>().add(
                                  SignInWithGoogleRequested(),
                                );
                              },
                        icon: Icon(
                          Icons.g_mobiledata,
                          size: ResponsiveUtils.iconSize,
                        ),
                        label: Text(
                          'Sign in with Google',
                          style: ResponsiveUtils.getButtonTextStyle(),
                        ),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              ResponsiveUtils.borderRadius12,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: ResponsiveUtils.verticalSpacing12),
                    SizedBox(
                      height: ResponsiveUtils.buttonHeight,
                      child: OutlinedButton.icon(
                        onPressed: state is AuthLoading
                            ? null
                            : () {
                                context.read<AuthBloc>().add(
                                  SignInWithAppleRequested(),
                                );
                              },
                        icon: Icon(
                          settings.addStoryIcon,
                          size: ResponsiveUtils.iconSize,
                        ),
                        label: Text(
                          'Sign in with Apple',
                          style: ResponsiveUtils.getButtonTextStyle(),
                        ),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              ResponsiveUtils.borderRadius12,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: ResponsiveUtils.verticalSpacing24),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignUpPage(),
                          ),
                        );
                      },
                      child: Text(
                        'Don\'t have an account? Sign Up',
                        style: TextStyle(color: settings.primaryColor),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

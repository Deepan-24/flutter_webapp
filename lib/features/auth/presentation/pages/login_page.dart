import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../bloc/auth_bloc.dart';
import '../../bloc/auth_event.dart';
import '../../bloc/auth_state.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscurePassword = true;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00325F), Color(0x9900325F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            // GLOBAL BACKGROUND: Lottie Animation covering the whole screen
            Positioned.fill(
              right: 500.w,
              child: Lottie.asset(
                'assets/lottiejson/loginanimation.json',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.error_outline, color: Colors.white));
                },
              ),
            ),
            // GLOBAL OVERLAY: Subtle dark fade for readability across the whole screen
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.3),
              ),
            ),
            // CONTENT LAYER: Transparent Row sitting on top of the background
            Row(
              children: [
                // Left Side - Info/Visual (Hidden on small screens)
                if (MediaQuery.of(context).size.width > 800)
                  Expanded(
                    flex: 5,
                    child: Center(
                      child: FadeInDown(
                        duration: const Duration(milliseconds: 1000),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 24.h),
                            Text(
                              'Welcome Back!',
                              style: GoogleFonts.poppins(
                                fontSize: 48.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'Start your journey with us today.',
                              style: GoogleFonts.poppins(
                                fontSize: 18.sp,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

            // Right Side - Login Form
            Expanded(
              flex: 4,
              child: BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state is AuthAuthenticated) {

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const DashboardPage()),
                    );
                  } else if (state is AuthFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.error), backgroundColor: Colors.red),
                    );
                  }
                },
                builder: (context, state) {
                  return Center(
                    child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(20.r)
                    ),
                      padding: EdgeInsets.all(20.w),
                      constraints: BoxConstraints(maxWidth: 500.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FadeInDown(
                            child:  Text(
                              'Login',
                              style: GoogleFonts.poppins(fontSize: 32.sp, fontWeight: FontWeight.bold, color: Colors.black),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          FadeInDown(
                            delay: const Duration(milliseconds: 200),
                            child: Text(
                              'Enter your credentials to access your account',
                              style: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                color: Colors.black.withOpacity(0.7),
                              ),
                            ),
                          ),
                          SizedBox(height: 48.h),
                          FadeInLeft(
                            delay: const Duration(milliseconds: 400),
                            child: TextField(
                              controller: _emailController,
    
                              // 👇 typing text color
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontSize: 16.sp,
                              ),
    
                              // 👇 cursor color (optional but recommended)
                              cursorColor: Colors.black,
    
                              decoration: InputDecoration(
                                labelText: 'Email Address',
                                labelStyle: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 16.sp,
                                ),
                                prefixIcon: const Icon(Icons.email_outlined,   color: Colors.black,),
                                // 👇 background color
                                filled: true,
                                fillColor: const Color(0x3300325f),
                                // 👇 NORMAL border (important)
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide:  BorderSide(
                                    color: Colors.transparent,
                                    width: 1.w,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide:  BorderSide(
                                    color: Colors.transparent,
                                    width: 1.w,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide:  BorderSide(
                                    color: Colors.transparent,
                                    width: 1.w,
                                  ),
                                ),
                              ),
                            ),
                          ),
                           SizedBox(height: 24.h),
                          FadeInLeft(
                            delay: const Duration(milliseconds: 600),
                            child: TextField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                labelStyle: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 16.sp,
                                ),
                                filled: true,
                                fillColor: const Color(0x3300325f),
                                // 👇 NORMAL border (important)
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide:  BorderSide(
                                    color: Colors.transparent,
                                    width: 1.w,
                                  ),
                                ),

                                // 👇 CLICK / FOCUS border (important)
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide:  BorderSide(
                                    color: Colors.transparent,
                                    width: 1.w,
                                  ),
                                ),
                                prefixIcon:  Icon(Icons.lock_outline,   color: Colors.black,),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                    color: Colors.black,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                              ),
                            ),
                          ),
                          // const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child:  Text('Forgot Password?',style: GoogleFonts.poppins(
                                color: Colors.black,
                                height: 5.h
                              ),),
                            ),
                          ),
                          // const SizedBox(height: 24),
                          FadeInUp(
                            delay: const Duration(milliseconds: 800),
                            child: SizedBox(
                              width: double.infinity,
                              child:HoverBuilder(
                                builder: (isHovered) {
                                  return AnimatedScale(
                                      scale: isHovered ? 1.01 : 1.0,
                                      duration: const Duration(milliseconds: 100),
                                      child: MouseRegion(
                                        cursor: SystemMouseCursors.click,
                                        child: GestureDetector(
                                          onTap: state is AuthLoading
                                              ? null
                                              : () {
                                            context.read<AuthBloc>().add(
                                              LoginRequested(
                                                _emailController.text,
                                                _passwordController.text,
                                              ),
                                            );
                                          },
                                          child: Container(
                                            height: 50.h,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(10.r),
                                              gradient: LinearGradient(
                                                colors: isHovered
                                                    ? [Colors.black.withOpacity(0.7), Colors.black.withOpacity(0.3)]
                                                    : [Colors.black.withOpacity(0.3), Colors.black.withOpacity(0.7)],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              ),
                                            ),
                                            child: state is AuthLoading
                                                ? const Center(
                                              child: CircularProgressIndicator(color: Colors.white),
                                            )
                                                : Center(
                                              child: Text(
                                                'Login',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 15.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                  );
                                  },
                              )
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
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

class HoverBuilder extends StatefulWidget {
  final Widget Function(bool isHovered) builder;

  const HoverBuilder({super.key, required this.builder});

  @override
  State<HoverBuilder> createState() => _HoverBuilderState();
}

class _HoverBuilderState extends State<HoverBuilder> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: widget.builder(_isHovered),
    );
  }
}
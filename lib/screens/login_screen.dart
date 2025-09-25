import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_signin_button/flutter_signin_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';
import 'register_screen.dart'; // Import the RegisterScreen

class LoginScreen extends StatefulWidget {
  final VoidCallback? onLogin;
  final VoidCallback? showRegister;
  const LoginScreen({Key? key, this.onLogin, this.showRegister}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  Future<void> _loginWithGoogle() async {
    setState(() => _isLoading = true);
    try {
      if (kIsWeb) {
        // Web: ใช้ signInWithPopup
        await FirebaseAuth.instance.signInWithPopup(GoogleAuthProvider());
      } else {
        // Android/iOS: ใช้ GoogleSignIn()
        final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
        if (googleUser == null) {
          setState(() => _isLoading = false);
          return; // User canceled
        }
        final GoogleSignInAuthentication? googleAuth = await googleUser.authentication;
        final credential = GoogleAuthProvider.credential(
          idToken: googleAuth?.idToken,
        );
        await FirebaseAuth.instance.signInWithCredential(credential);
      }
      if (widget.onLogin != null) widget.onLogin!();
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('เข้าสู่ระบบด้วย Google ไม่สำเร็จ'),
          content: Text(e.toString()),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('ตกลง'))],
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _loginWithGitHub() async {
    setState(() => _isLoading = true);
    try {
      if (kIsWeb) {
        await FirebaseAuth.instance.signInWithPopup(GithubAuthProvider());
        if (widget.onLogin != null) widget.onLogin!();
        if (mounted) Navigator.of(context).pop(true);
      } else {
        throw UnimplementedError('GitHub login รองรับเฉพาะบนเว็บเท่านั้น');
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'account-exists-with-different-credential') {
        // แนะนำผู้ใช้ให้ login ด้วย Google ก่อน แล้วจะเชื่อม GitHub ให้อัตโนมัติ
        final pendingCredential = e.credential;
        final email = e.email;
        final providers = await FirebaseAuth.instance.fetchSignInMethodsForEmail(email!);
        if (providers.contains('google.com')) {
          // แจ้งผู้ใช้ให้ login ด้วย Google ก่อน
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('บัญชีนี้เคยสมัครด้วย Google'),
              content: const Text('กรุณาเข้าสู่ระบบด้วย Google ก่อน แล้วระบบจะเชื่อม GitHub ให้อัตโนมัติ'),
              actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('ตกลง'))],
            ),
          );
          // รอผู้ใช้ login Google แล้วค่อย link (ต้อง implement เพิ่มเติมใน flow จริง)
        } else {
          // provider อื่น
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('เข้าสู่ระบบด้วย GitHub ไม่สำเร็จ'),
              content: Text('บัญชีนี้เคยสมัครด้วย provider อื่น กรุณาเข้าสู่ระบบด้วย provider เดิมก่อน'),
              actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('ตกลง'))],
            ),
          );
        }
      } else {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('เข้าสู่ระบบด้วย GitHub ไม่สำเร็จ'),
            content: Text(e.toString()),
            actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('ตกลง'))],
          ),
        );
      }
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('เข้าสู่ระบบด้วย GitHub ไม่สำเร็จ'),
          content: Text(e.toString()),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('ตกลง'))],
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      if (widget.onLogin != null) widget.onLogin!();
      if (mounted) Navigator.of(context).pop(true);
    } catch (e, _) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('เข้าสู่ระบบไม่สำเร็จ'),
          content: Text(e.toString()),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('ตกลง'))],
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'lib/images/acbg.gif',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          color: Colors.black.withOpacity(0.45),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                        onPressed: () => Navigator.of(context).pop(),
                        tooltip: 'กลับไปหน้า Home',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white24, width: 1.2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 12,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text('เข้าสู่ระบบ',
                            style: GoogleFonts.kanit(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 32),
                          Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                TextFormField(
                                  controller: _emailController,
                                  style: const TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    labelText: 'อีเมล',
                                    labelStyle: const TextStyle(color: Colors.white70),
                                    filled: true,
                                    fillColor: Colors.white.withOpacity(0.13),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    prefixIcon: const Icon(Icons.email, color: Colors.white54),
                                  ),
                                  validator: (value) => value == null || value.isEmpty ? 'กรุณากรอกอีเมล' : null,
                                ),
                                const SizedBox(height: 16),
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: _obscurePassword,
                                  style: const TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    labelText: 'รหัสผ่าน',
                                    labelStyle: const TextStyle(color: Colors.white70),
                                    filled: true,
                                    fillColor: Colors.white.withOpacity(0.13),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    prefixIcon: const Icon(Icons.lock, color: Colors.white54),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                        color: Colors.white54,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                    ),
                                  ),
                                  validator: (value) => value == null || value.isEmpty ? 'กรุณากรอกรหัสผ่าน' : null,
                                ),
                                const SizedBox(height: 24),
                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.redAccent,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                    onPressed: _isLoading ? null : _login,
                                    child: _isLoading
                                        ? const CircularProgressIndicator(color: Colors.white)
                                        : Text('เข้าสู่ระบบ', style: GoogleFonts.kanit(fontSize: 20, color: Colors.white)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                          Row(
                            children: [
                              Expanded(child: Divider(color: Colors.white24)),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                child: Text('หรือเข้าสู่ระบบด้วย', style: GoogleFonts.kanit(color: Colors.white)),
                              ),
                              Expanded(child: Divider(color: Colors.white24)),
                            ],
                          ),
                          const SizedBox(height: 24),
                          SignInButton(
                            Buttons.Google,
                            onPressed: _isLoading ? null : _loginWithGoogle,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          const SizedBox(height: 12),
                          SignInButton(
                            Buttons.GitHub,
                            onPressed: _isLoading ? null : _loginWithGitHub,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          const SizedBox(height: 24),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => RegisterScreen()),
                              );
                            },
                            child: Text(
                              'ยังไม่มีบัญชี? สมัครสมาชิก',
                              style: GoogleFonts.kanit(
                                color: Colors.redAccent,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                decoration: TextDecoration.underline,
                              ),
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
        ),
      ],
    );
  }
}

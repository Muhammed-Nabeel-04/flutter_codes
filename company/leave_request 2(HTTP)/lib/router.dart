import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:leave_request/data_model.dart';
import 'package:leave_request/form_fill_screen.dart';
import 'package:leave_request/form_list_screen.dart';
import 'package:leave_request/autentication/login_screen.dart';
import 'package:leave_request/autentication/sign_up.dart';

final router = GoRouter(
  // initialLocation: '/',
  redirect: (context, state) {
    final loggedIn = FirebaseAuth.instance.currentUser != null;
    final loc = state.matchedLocation;
    final onAuthPage = loc == '/' || loc == '/signin';

    if (!loggedIn && !onAuthPage) return '/';
    if (loggedIn && onAuthPage) return '/formlist';
      return null;

  },
  
  routes: [
  GoRoute(path: '/',
  builder: (context, state) => LoginScreen(),
  ),

  GoRoute(path: '/signin',
  builder: (context, state) => SignIn(),
  ),

  GoRoute(path: '/formlist',
  builder: (context, state) => FormListScreen(),
  ),

  GoRoute(path: '/formfill',
  builder: (context, state) {
   final input = state.extra as DataModel?;
    return FormFillScreen(input: input);} 
  )

  
]);
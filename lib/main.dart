import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Import Firebase
import 'package:myapp/core/app_theme.dart';
import 'package:myapp/features/auth/presentation/screens/splash_screen.dart';
import 'package:myapp/features/auth/presentation/screens/login_screen.dart';
import 'package:myapp/features/auth/presentation/screens/register_screen.dart';
import 'package:myapp/features/auth/presentation/screens/profile_setup_screen.dart';
import 'package:myapp/features/home/presentation/screens/home_screen.dart';
import 'package:myapp/features/explore/presentation/screens/community_detail_screen.dart';
import 'package:myapp/features/feed/presentation/screens/create_post_screen.dart';
import 'package:myapp/features/feed/presentation/screens/post_detail_screen.dart';
import 'package:myapp/features/chat/presentation/screens/chat_detail_screen.dart';
import 'package:myapp/features/chat/presentation/screens/call_screen.dart';
import 'package:myapp/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:myapp/features/profile/presentation/screens/settings_screen.dart';
import 'package:myapp/features/search/presentation/screens/search_screen.dart';
import 'package:myapp/features/meetups/presentation/screens/meetups_list_screen.dart';
import 'package:myapp/features/meetups/presentation/screens/create_meetup_screen.dart';
import 'package:myapp/features/meetups/presentation/screens/meetup_detail_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
  }
  
  runApp(const CirclApp());
}

class CirclApp extends StatelessWidget {
  const CirclApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Circl',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(builder: (_) => const SplashScreen());
        }
        if (settings.name == '/login') {
          return MaterialPageRoute(builder: (_) => const LoginScreen());
        }
        if (settings.name == '/register') {
          return MaterialPageRoute(builder: (_) => const RegisterScreen());
        }
        if (settings.name == '/profile-setup') {
          return MaterialPageRoute(builder: (_) => const ProfileSetupScreen());
        }
        if (settings.name == '/home') {
          return MaterialPageRoute(builder: (_) => const HomeScreen());
        }
        if (settings.name == '/create-post') {
          return MaterialPageRoute(builder: (_) => const CreatePostScreen());
        }
        if (settings.name == '/edit-profile') {
          return MaterialPageRoute(builder: (_) => const EditProfileScreen());
        }
        if (settings.name == '/settings') {
          return MaterialPageRoute(builder: (_) => const SettingsScreen());
        }
        if (settings.name == '/search') {
          return MaterialPageRoute(builder: (_) => const SearchScreen());
        }
        if (settings.name == '/meetups') {
          return MaterialPageRoute(builder: (_) => const MeetupsListScreen());
        }
        if (settings.name == '/create-meetup') {
          return MaterialPageRoute(builder: (_) => const CreateMeetupScreen());
        }
        
        // Dynamic routes
        var uri = Uri.parse(settings.name!);
        if (uri.pathSegments.length >= 2) {
          final id = uri.pathSegments[1];
          switch (uri.pathSegments[0]) {
            case 'community':
              return MaterialPageRoute(builder: (_) => CommunityDetailScreen(communityId: id));
            case 'post':
              return MaterialPageRoute(builder: (_) => PostDetailScreen(postId: id));
            case 'chat':
              return MaterialPageRoute(builder: (_) => ChatDetailScreen(conversationId: id));
            case 'meetup':
              return MaterialPageRoute(builder: (_) => MeetupDetailScreen(meetupId: id));
            case 'call':
              final isVideo = uri.queryParameters['video'] == 'true';
              return MaterialPageRoute(builder: (_) => CallScreen(conversationId: id, isVideo: isVideo));
          }
        }
        
        return null;
      },
    );
  }
}

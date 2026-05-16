import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../services/auth_service.dart';
import '../admin/admin_home_screen.dart';
import '../admin/export_screen.dart';
import '../admin/interviewer_management_screen.dart';
import '../admin/question_editor_screen.dart';
import '../admin/questionnaire_form_screen.dart';
import '../interviewer/interview_screen.dart';
import '../interviewer/interviewer_home_screen.dart';
import '../interviewer/questionnaire_list_screen.dart';
import '../interviewer/sync_status_screen.dart';
import 'login_screen.dart';

GoRouter buildRouter(AuthService auth) => GoRouter(
      initialLocation: '/login',
      routes: [
        GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
        GoRoute(path: '/admin', builder: (_, __) => const AdminHomeScreen()),
        GoRoute(path: '/admin/interviewers', builder: (_, __) => const InterviewerManagementScreen()),
        GoRoute(path: '/admin/questionnaire', builder: (_, __) => const QuestionnaireFormScreen()),
        GoRoute(path: '/admin/questions', builder: (_, __) => const QuestionEditorScreen()),
        GoRoute(path: '/admin/export', builder: (_, __) => const ExportScreen()),
        GoRoute(path: '/interviewer', builder: (_, __) => const InterviewerHomeScreen()),
        GoRoute(path: '/interviewer/questionnaires', builder: (_, __) => const QuestionnaireListScreen()),
        GoRoute(path: '/interviewer/interview', builder: (_, __) => const InterviewScreen()),
        GoRoute(path: '/interviewer/sync', builder: (_, __) => const SyncStatusScreen()),
      ],
      redirect: (_, state) {
        if (!auth.isLogged && state.uri.path != '/login') return '/login';
        return null;
      },
    );

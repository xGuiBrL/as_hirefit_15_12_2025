import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'utils/app_theme.dart';
import 'viewmodels/upload_cv_viewmodel.dart';
import 'viewmodels/job_offer_viewmodel.dart';
import 'viewmodels/analysis_viewmodel.dart';
import 'viewmodels/settings_viewmodel.dart';
import 'views/home_view.dart';

void main() {
  runApp(const HireFitApp());
}

class HireFitApp extends StatelessWidget {
  const HireFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UploadCvViewModel()),
        ChangeNotifierProvider(create: (_) => JobOfferViewModel()),
        ChangeNotifierProvider(create: (_) => AnalysisViewModel()),
        ChangeNotifierProvider(create: (_) => SettingsViewModel()),
      ],
      child: MaterialApp(
        title: 'HireFit',
        theme: AppTheme.theme,
        home: const HomeView(),
      ),
    );
  }
}

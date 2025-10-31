import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hopon_hopoff_app/core/constants/color_constants.dart';
import 'package:hopon_hopoff_app/features/home/view/custom_bottom_nav.dart';
import 'package:hopon_hopoff_app/features/home/view/map_page.dart';
import 'package:hopon_hopoff_app/features/home/view/thing_to_do_page.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import 'dashboard_page.dart';
import 'tickets_page.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final List<Widget> _pages = [
    const DashboardPage(),
    const TicketsPage(),
    const MapPage(),
    const ThingToDoPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: ColorConstant.primaryColor,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: Colors.white,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
      );
    });
    return BlocProvider(
      create: (_) => HomeBloc(),
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final bloc = context.read<HomeBloc>();

          return Scaffold(
            body: _pages[state.currentIndex],
            bottomNavigationBar: CustomBottomNav(
              currentIndex: state.currentIndex,
              onTap: (index) => bloc.add(HomeTabChanged(index)),
            ),
          );
        },
      ),
    );
  }
}

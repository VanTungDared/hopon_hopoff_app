import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hopon_hopoff_app/core/constants/color_constants.dart';
import 'package:hopon_hopoff_app/features/home/bloc/tab_bloc.dart';
import 'package:hopon_hopoff_app/features/home/bloc/tab_event.dart';
import 'package:hopon_hopoff_app/features/home/bloc/tab_state.dart';
import 'package:hopon_hopoff_app/features/home/widget/tab_button.dart';
import 'package:hopon_hopoff_app/features/home/widget/ticket_card.dart';

final List<Map<String, dynamic>> ticketData = [
  {
    "title": "Discover Ticket",
    "duration": "24 HOURS",
    "discount": "30% OFF!",
    "oldPrice": 59.00,
    "newPrice": 39.99,
    "backgroundColor": const Color(0xFFFFF7E5),
    "sideColor": const Color(0xFF9A8356),
    "includeText": "",
  },
  {
    "title": "Essential Ticket",
    "duration": "48 HOURS",
    "discount": "20% OFF!",
    "oldPrice": 79.00,
    "newPrice": 62.99,
    "backgroundColor": Colors.white,
    "sideColor": const Color(0xFF97A7B9),
    "includeText": "INCLUDES MILLIONAIRE'S ROW BOAT CRUISE!",
  },
];

final List<Map<String, dynamic>> ticketData2 = [
  {
    "title": "Deluxe Ticket",
    "duration": "48 HOURS",
    "discount": "25% OFF!",
    "oldPrice": 89.00,
    "newPrice": 66.75,
    "backgroundColor": const Color(0xFFF0E8FF),
    "sideColor": const Color(0xFF8C6DD0),
    "includeText": "INCLUDES NIGHT TOUR + MUSEUM ENTRY!",
  },
  {
    "title": "Family Ticket",
    "duration": "24 HOURS",
    "discount": "SAVE 40%",
    "oldPrice": 149.00,
    "newPrice": 89.40,
    "backgroundColor": const Color(0xFFFFF0F0),
    "sideColor": const Color(0xFFE57373),
    "includeText": "UP TO 2 ADULTS + 2 CHILDREN!",
  },
];

class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color yellowMain = Color(0xFFFFCC00);

    return BlocProvider(
      create: (_) => TabBloc(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                color: ColorConstant.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 18),
                alignment: Alignment.center,
                child: const Text(
                  "Buy Tickets",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // 🟡 Thanh vàng quảng cáo
              Container(
                width: double.infinity,
                color: yellowMain,
                padding: const EdgeInsets.symmetric(vertical: 10),
                alignment: Alignment.center,
                child: const Text(
                  "Save over 30% on selected tickets!",
                  style: TextStyle(
                    color: ColorConstant.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // 📜 Phần nội dung chính
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        color: ColorConstant.primaryColor,
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Miami Tickets & Passes",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Explore Miami the Big Bus way. Get the Discover Ticket for our best value Miami sightseeing experience!",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                height: 1.4,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      BlocBuilder<TabBloc, TabState>(
                        builder: (context, state) {
                          final bloc = context.read<TabBloc>();
                          return Container(
                            color: ColorConstant.primaryColor,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                TabButton(
                                  title: "Bus Tours",
                                  isSelected: state.selectedIndex == 0,
                                  onTap: () => bloc.add(const TabChanged(0)),
                                ),
                                TabButton(
                                  title: "Everglades Experiences",
                                  isSelected: state.selectedIndex == 1,
                                  onTap: () => bloc.add(const TabChanged(1)),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: 12,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.black.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 14,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(
                                Icons.grid_view_rounded,
                                color: ColorConstant.primaryColor,
                                size: 22,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Show detailed view",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder:
                            (Widget child, Animation<double> animation) {
                              final offsetAnimation = Tween<Offset>(
                                begin: const Offset(0.1, 0),
                                end: Offset.zero,
                              ).animate(animation);

                              return SlideTransition(
                                position: offsetAnimation,
                                child: child,
                              );
                            },
                        child: BlocBuilder<TabBloc, TabState>(
                          builder: (context, state) {
                            return state.selectedIndex == 0
                                ? _buildPageContent(
                                    key: const ValueKey(0),
                                    ticketData: ticketData,
                                  )
                                : _buildPageContent(
                                    key: const ValueKey(1),
                                    ticketData: ticketData2,
                                  );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildPageContent({
  Key? key,
  required List<Map<String, dynamic>> ticketData,
}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    decoration: BoxDecoration(
      color: ColorConstant.colorBackground,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      children: [
        for (int i = 0; i < ticketData.length; i++)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 10 : 0),
            child: TicketCard(ticket: ticketData[i]),
          ),
      ],
    ),
  );
}

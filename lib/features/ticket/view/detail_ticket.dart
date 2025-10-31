import 'package:flutter/material.dart';
import 'package:hopon_hopoff_app/core/constants/asset_constants.dart';
import 'package:hopon_hopoff_app/core/constants/color_constants.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:my_ui_kit/utils/image_utils.dart';

class DetailTicket extends StatelessWidget {
  const DetailTicket({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: ColorConstant.primaryColor,
            pinned: true,
            expandedHeight: 220,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  ImageUtils.loadFromAsset(
                    AssetConstant.background,
                    fit: BoxFit.cover,
                  ),
                  Container(color: Colors.black.withOpacity(0.4)),
                  Positioned(
                    left: 16,
                    bottom: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Everglades Tour',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Everglades Holiday Park, 21940 Griffin Rd,\nFort Lauderdale, FL 33332',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nút BOOK TICKETS
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(LucideIcons.ticket),
                      label: const Text(
                        'BOOK TICKETS',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        foregroundColor: ColorConstant.primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        textStyle: const TextStyle(fontSize: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Discover the wild beauty of Florida’s Everglades with Big Bus Tours. The Everglades Experience takes you on an unforgettable half-day adventure to Everglades Holiday Park, located within the stunning Everglades National Park. Your expe...',
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      '... Read More',
                      style: TextStyle(color: ColorConstant.primaryColor),
                    ),
                  ),
                  const Divider(height: 32),
                  const Text(
                    'Visitor Information',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'The Everglades Experience tour is offered in English and Spanish, with departures from Miami Beach and Bayside Marketplace. Please visit our Everglades Tour Timetable page for more information. You will choose your departure date, time and location during purchase. Please check your booking confirmation email for confirmation of these...',
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

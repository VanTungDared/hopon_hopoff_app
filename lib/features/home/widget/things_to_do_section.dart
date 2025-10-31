import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hopon_hopoff_app/core/constants/color_constants.dart';
import 'package:hopon_hopoff_app/routers/routerName.dart';
import 'package:my_ui_kit/my_ui_kit.dart';

class ThingsToDoSection extends StatelessWidget {
  const ThingsToDoSection({super.key, required bool isdescription});

  @override
  Widget build(BuildContext context) {
    final tours =
        [
              {
                'title': 'Everglades Tour',
                'image': 'assets/images/tour_1.jpg',
                'desc':
                    'Discover the wild beauty of Florida’s Everglades with Big Bus Tours. The Everglades Experience takes you on an unforgettable airboat adventure!',
                'active': true,
              },
              {
                'title': 'Island Queen Millionaire’s Row Cruise',
                'image': 'assets/images/tour_2.jpg',
                'desc':
                    "Discover the sights of Miami from the water on Island Queen's signature 90-minute sightseeing cruise. Narrated in both English and Spanish, this highly-rated cruise will introduce you to the glamorous waterfront homes of Millionaire's Row, and give you the perfect view of the downtown Miami skyline. Departing from Bayside Marketplace, the cruise passes the Port of Miami, and circles luxurious enclaves like Fisher Island, Star Island, Palm Island, Hibiscus Island and more. ",
                'active': false,
              },
              {
                'title': 'Thriller Miami Speedboat Experience',
                'image': 'assets/images/tour_3.jpg',
                'active': false,
                'desc':
                    "All aboard for an unforgettable Miami Vice-style speedboat thrill ride! Feel the wind in your hair as you zoom around Biscayne Bay on one of Thriller Miami's custom built speedboats. You'll see celebrity mansions on Star and Fisher Islands, get exclusive views of the South Beach Art Deco district and journey out into the Atlantic Ocean on this exciting 45-minute tour. There are live guides on board all boats.",
              },
            ]
            as List<Map<String, dynamic>>;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: tours.length,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemBuilder: (context, index) {
            final tour = tours[index];
            return GestureDetector(
              onTap: () {
                Get.toNamed(RouterName.detailTicket);
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: tour['active']
                      ? ColorConstant.primaryColor
                      : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Ảnh tour
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16.r),
                            topRight: Radius.circular(16.r),
                          ),
                          child: ImageUtils.loadFromAsset(
                            tour['image']!,
                            height: 140.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: ColorConstant.primaryColorText,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(16.r),
                                bottomLeft: Radius.circular(10.r),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.confirmation_number_outlined,
                                  color: ColorConstant.primaryColor,
                                  size: 16,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  "BUY",
                                  style: TextStyle(
                                    color: ColorConstant.primaryColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Tiêu đề + nút BUY
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tour['title']!,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 16,
                                    color: tour['active']
                                        ? ColorConstant.primaryColorText
                                        : Colors.black,
                                  ),
                                ),
                                Text(
                                  tour['desc']!,
                                  maxLines: tour['active'] ? 3 : 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: tour['active']
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          tour['active']
                              ? Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(999),
                                    ),
                                    color: ColorConstant.primaryColor,
                                    border: Border.all(
                                      width: 3,
                                      color: ColorConstant.primaryColorText,
                                    ),
                                  ),
                                  padding: EdgeInsets.all(2),
                                  child: Icon(
                                    Icons.star_sharp,
                                    color: ColorConstant.primaryColorText,
                                    size: 20,
                                  ),
                                )
                              : SizedBox(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

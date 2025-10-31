import 'package:get/get.dart';
import 'package:hopon_hopoff_app/features/not_found/view/not_found_screen.dart';
import 'package:hopon_hopoff_app/features/ticket/view/detail_ticket.dart';
import 'package:hopon_hopoff_app/routers/routerName.dart';

var pages = [
  GetPage(name: RouterName.notfound, page: () => NotFoundScreen()),
  GetPage(name: RouterName.detailTicket, page: () => DetailTicket()),
];

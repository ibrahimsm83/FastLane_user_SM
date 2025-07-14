import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TicketScreen extends StatefulWidget {
  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  bool isCurrentSelected = true;

  final List<Map<String, dynamic>> myEventsList = [
    {
      'isQR': false,
      'image': ImageAssets.kClub4,
      'title': 'Oliver Tree Concert',
      'date': '29 December, 2025',
      'time': '10:00 PM',
      'venue': 'Budapest, Hungary',
      'ticket': '01',
    },
    {
      'isQR': false,
      'image': ImageAssets.kClub1,
      //'https://your-image-url.com/image1.jpg',
      'title': 'Cocktail Night',
      'date': '29 December, 2025',
      'time': '10:00 PM',
      'venue': 'Budapest, Hungary',
      'ticket': '01',
    },
    {
      'isQR': false,
      'image': ImageAssets.kClub2, //'https://your-image-url.com/image2.jpg',
      'title': 'International Band Music',
      'date': '29 December, 2025',
      'time': '10:00 PM',
      'venue': 'Budapest, Hungary',
      'ticket': '01',
    },
    {
      'isQR': false,
      'image': ImageAssets.kClub3, //'https://your-image-url.com/image3.jpg',
      'title': 'Gala Night',
      'date': '29 December, 2025',
      'time': '10:00 PM',
      'venue': 'Budapest, Hungary',
      'ticket': '01',
    },
    {
      'isQR': false,
      'image': ImageAssets.kClub2, //'https://your-image-url.com/image2.jpg',
      'title': 'International Band Music',
      'date': '29 December, 2025',
      'time': '10:00 PM',
      'venue': 'Budapest, Hungary',
      'ticket': '01',
    },
    {
      'isQR': false,
      'image': ImageAssets.kClub4, //'https://your-image-url.com/image2.jpg',
      'title': 'International Band Music',
      'date': '29 December, 2025',
      'time': '10:00 PM',
      'venue': 'Budapest, Hungary',
      'ticket': '01',
    },
  ];

  final List<Map<String, dynamic>> pastTickets = [
    {
      'isQR': false,
      'image': ImageAssets.kClub4,
      'title': 'Past Event A',
      'date': '01 November, 2024',
      'time': '9:00 PM',
      'venue': 'Paris, France',
      'ticket': '01',
    },
    {
      'isQR': false,
      'title': 'Oliver Tree Concert',
      'date': '29 December, 2025',
      'time': '10:00 PM',
      'venue': 'Budapest, Hungary',
      'ticket': '01',
    },
    {
      'isQR': false,
      'image': ImageAssets.kClub1,
      //'https://your-image-url.com/image1.jpg',
      'title': 'Cocktail Night',
      'date': '29 December, 2025',
      'time': '10:00 PM',
      'venue': 'Budapest, Hungary',
      'ticket': '01',
    },
    {
      'isQR': false,
      'image': ImageAssets.kClub2, //'https://your-image-url.com/image2.jpg',
      'title': 'International Band Music',
      'date': '29 December, 2025',
      'time': '10:00 PM',
      'venue': 'Budapest, Hungary',
      'ticket': '01',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: myEventsList.length,
            separatorBuilder: (_, __) => const SizedBox(height: 15),
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(
                  top: index == 0 ? 20 : 0.0,
                  bottom: index == myEventsList.length - 1 ? 20 : 0.0,
                ),
                child: TicketCard(
                  ticket: myEventsList[index],
                  onTap: () {
                    print(index);
                    // Navigate or show details
                    // Get.toNamed(AppRoutes.kTicketDetailsScreen);
                    // Get.toNamed(
                    //   AppRoutes.kTicketDetailsScreen,
                    //   arguments: myEventsList[index],
                    // );
                    //Get.toNamed('/ticketDetails', arguments: tickets[index]);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class TicketCard extends StatelessWidget {
  final Map<String, dynamic> ticket;
  final VoidCallback? onTap;

  const TicketCard({super.key, required this.ticket, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(

        decoration: BoxDecoration(
          color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
        child: Row(
          children: [
            Container(
              width: 120,
              height: 120,
              padding: const EdgeInsets.all(6),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12), // <-- Set your desired radius here
                child: Image.asset(
                  ticket['image'],
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ticket['title'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            //date
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Date: ",
                                  style: getRegularStyle(color: Colors.grey),
                                ),
                                Text(
                                  ticket['date'],
                                  style: getRegularStyle(
                                    color: ColorManager.kBlackColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            //Location
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Venue",
                                  style: getRegularStyle(color: Colors.grey),
                                ),
                                Text(ticket['venue']),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Time",
                                  style: getRegularStyle(color: Colors.grey),
                                ),
                                Text(
                                  ticket['time'],
                                  style: getRegularStyle(
                                    color: ColorManager.kBlackColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            SizedBox.shrink(),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const double cornerRadius = 12.0;
    const double notchRadius = 10.0;

    final path = Path();

    // Start at top-left corner
    path.moveTo(cornerRadius, 0);

    // Top edge and top-right corner
    path.lineTo(size.width - cornerRadius, 0);
    path.quadraticBezierTo(size.width, 0, size.width, cornerRadius);

    // Right edge with top notch
    path.lineTo(size.width, size.height * 0.20 - notchRadius);
    path.arcToPoint(
      Offset(size.width, size.height * 0.20 + notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    // Continue right edge
    path.lineTo(size.width, size.height * 0.80 - notchRadius);
    path.arcToPoint(
      Offset(size.width, size.height * 0.80 + notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    // Bottom-right corner
    path.lineTo(size.width, size.height - cornerRadius);
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - cornerRadius,
      size.height,
    );

    // Bottom edge and bottom-left corner
    path.lineTo(cornerRadius, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - cornerRadius);

    // Left edge with bottom notch
    path.lineTo(0, size.height * 0.80 + notchRadius);
    path.arcToPoint(
      Offset(0, size.height * 0.80 - notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    // Continue left edge with top notch
    path.lineTo(0, size.height * 0.20 + notchRadius);
    path.arcToPoint(
      Offset(0, size.height * 0.20 - notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    // Top-left corner
    path.lineTo(0, cornerRadius);
    path.quadraticBezierTo(0, 0, cornerRadius, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class DashLineVertical extends StatelessWidget {
  final double height;
  final double dashHeight;
  final double dashSpacing;
  final Color color;
  final double thickness;

  const DashLineVertical({
    Key? key,
    required this.height,
    this.dashHeight = 6.0,
    this.dashSpacing = 4.0,
    this.color = Colors.grey,
    this.thickness = 1.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(thickness, height),
      painter: _DashLinePainter(
        dashHeight: dashHeight,
        dashSpacing: dashSpacing,
        color: color,
        thickness: thickness,
      ),
    );
  }
}

class _DashLinePainter extends CustomPainter {
  final double dashHeight;
  final double dashSpacing;
  final Color color;
  final double thickness;

  _DashLinePainter({
    required this.dashHeight,
    required this.dashSpacing,
    required this.color,
    required this.thickness,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = color
          ..strokeWidth = thickness
          ..style = PaintingStyle.stroke;

    double startY = 0;
    while (startY < size.height) {
      canvas.drawLine(
        Offset(size.width / 2, startY),
        Offset(size.width / 2, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpacing;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

import 'package:flutter/material.dart';
import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TicketInfoDialog extends StatelessWidget {
  final String title;
  final String totalTickets;
  final String remainingTickets;
  final List<String> perks;

  const TicketInfoDialog({
    super.key,
    required this.title,
    required this.totalTickets,
    required this.remainingTickets,
    this.perks = const [], // Optional, defaults to empty
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21.0),
      child: Dialog(
        backgroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
          side: const BorderSide(color: Colors.amber, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Close button
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: const Icon(Icons.close, color: Colors.white),
                ),
              ),

              const SizedBox(height: 10),
              Text(
               title,
                style: getboldStyle(color: ColorManager.primary, fontSize: 18),
              ),
              // Icon(Icons.info_outlined, color: ColorManager.primary),
              const SizedBox(height: 20),

              // Styled Info Section
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: ColorManager.kHintTextColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    _buildStyledTicketRow(
                      Icons.confirmation_num_outlined,
                      "Total Tickets",
                      totalTickets,
                    ),
                    const SizedBox(height: 12),
                    _buildStyledTicketRow(
                      Icons.event_available_outlined,
                      "Remaining Tickets",
                      remainingTickets,
                    ),
                  ],
                ),
              ),

              // _buildTicketRow("Total Tickets", totalTickets),
              // _buildTicketRow("Remaining Tickets", remainingTickets),
              if (perks.isNotEmpty) ...[
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Perks",
                    style: TextStyle(
                      color: Colors.amber,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:
                      perks
                          .map(
                            (perk) => Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 4.0,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.check,
                                    color: Colors.amber,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      perk,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStyledTicketRow(IconData icon, String label, String value) {
    return Row(
      children: [
        SvgPicture.asset(ImageAssets.kEntryType),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: getsemiboldStyle(color: Colors.white, fontSize: 14),
          ),
        ),
        Text(value, style: getboldStyle(color: Colors.amber, fontSize: 16)),
      ],
    );
  }
}

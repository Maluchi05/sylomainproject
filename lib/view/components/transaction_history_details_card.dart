import 'package:flutter/material.dart';
//
// class TransactionHistoryDetailsCard extends StatelessWidget {
//   const TransactionHistoryDetailsCard({
//     super.key,
//     this.width,
//     this.child,
//   });
//
//   final double? width;
//   final Widget? child;
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(top: 5.h),
//       child: Container(
//         height: 53.h,
//         width: width,
//         color: AppColors.kTransparent,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             child ?? const SizedBox.shrink(),
//             SizedBox(
//               height: 1.h,
//               width: width,
//               child: Divider(
//                 color: AppColors.kDisabledButton,
//                 thickness: 1.h,
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
//
//

import 'package:flutter/material.dart';

class TransactionHistoryDetailsCard extends StatelessWidget {
  final String amount;
  final String status;
  final bool isCancelled;
  final String escrowStatus;
  final String contact;
  final String createdDate;
  final String bank;
  final String account;
  final String transactionId;
  final String description;
  final VoidCallback onViewWaybill;
  final VoidCallback? onComplete;
  final VoidCallback? onFund;
  final VoidCallback onCancel;

  const TransactionHistoryDetailsCard({
    super.key,
    required this.amount,
    required this.status,
    required this.isCancelled,
    required this.escrowStatus,
    required this.contact,
    required this.createdDate,
    required this.bank,
    required this.account,
    required this.transactionId,
    required this.description,
    required this.onViewWaybill,
    this.onComplete,
    this.onFund,
    required this.onCancel,
  });

  Color getStatusColor() {
    if (isCancelled) return Colors.red;
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.amber;
      case 'completed':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1C1E24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("No participant yet",
                        style: TextStyle(color: Colors.white70, fontSize: 13)),
                    Text("BUYER TRANSACTION",
                        style: TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: getStatusColor(),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    isCancelled ? "CANCELLED" : status.toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Amount
            Text(
              "₦$amount",
              style: const TextStyle(
                  color: Colors.lightBlueAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Escrow Info
            infoRow("ESCROW STATUS", escrowStatus),
            infoRow("Contact", contact),
            infoRow("Created", createdDate),
            infoRow("Bank", bank),
            infoRow("Account", account),

            const SizedBox(height: 8),

            // Transaction ID
            const Text("Transaction ID",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 4),
            SelectableText(
              transactionId,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),

            const SizedBox(height: 8),

            // Description
            const Text("Description",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 4),
            TextField(
              controller: TextEditingController(text: description),
              readOnly: true,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF2A2D35),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
            ),

            const SizedBox(height: 16),

            // Action Buttons
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton(
                  onPressed: onViewWaybill,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text("📦 View Waybill"),
                ),
                if (!isCancelled) ...[
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: onComplete,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text("✅ Complete Transaction"),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: onFund,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber[700],
                    ),
                    child: const Text("💰 Fund Transaction"),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: onCancel,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    child: const Text("❌ Cancel Transaction"),
                  ),
                ]
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text(value,
              style: const TextStyle(color: Colors.white70, fontSize: 13)),
        ],
      ),
    );
  }
}


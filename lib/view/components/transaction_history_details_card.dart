import 'package:flutter/material.dart';
import 'package:sylo/model/response/transaction_history_response.dart';
import 'package:sylo/utils/custom_print.dart';
class TransactionHistoryDetailsCard extends StatelessWidget {

  final Transaction trxResponseModel;

  const TransactionHistoryDetailsCard({
    super.key,
    required this.trxResponseModel,
  });

  Color getStatusColor() {
    if (trxResponseModel.status == "cancelled") return Colors.red;
    switch (trxResponseModel.status.toString().toLowerCase()) {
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
    logger.w(trxResponseModel.toJson());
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
                    trxResponseModel.status.toString() == 'cancelled' ? "CANCELLED" : trxResponseModel.status.toString().toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Amount
            Text(
              "₦${trxResponseModel.paymentAmount }",
              style: const TextStyle(
                  color: Colors.lightBlueAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Escrow Info
            infoRow("ESCROW STATUS", trxResponseModel.status.toString() ),
            infoRow("Contact", trxResponseModel.status.toString() ),
            infoRow("Created", trxResponseModel.status.toString() ),
            infoRow("Bank",  trxResponseModel.status.toString() ),
            infoRow("Account",  trxResponseModel.status.toString() ),

            const SizedBox(height: 8),

            // Transaction ID
            const Text("Transaction ID",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 4),
            SelectableText(
              trxResponseModel.id.toString() ,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),

            const SizedBox(height: 8),

            // Description
            const Text("Description",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 4),
            TextField(
              controller: TextEditingController(text:  trxResponseModel.productDetails.toString() ),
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
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text("📦 View Waybill"),
                ),
                if (! (trxResponseModel.status.toString() == 'cancelled')) ...[
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text("✅ Complete Transaction"),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber[700],
                    ),
                    child: const Text("💰 Fund Transaction"),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: (){},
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


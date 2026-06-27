import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../data/app_data_service.dart';

class AdminDashboardController extends GetxController {
  final data = Get.find<AppDataService>();
  final selectedFY = 'FY 2023-24'.obs;
  final selectedCaForAssign = Rxn<String>();

  // Real chart data calculated from AppDataService by month
  List<double> get individualFilingStats {
    final now = DateTime.now();
    List<double> monthlyCounts = List.filled(6, 0.0);
    
    for (int i = 0; i < 6; i++) {
      final targetMonth = DateTime(now.year, now.month - (5 - i), 1);
      monthlyCounts[i] = data.tickets.where((t) => 
        (t.returnType.contains('ITR-1') || t.returnType.contains('ITR-2')) &&
        t.createdAt.year == targetMonth.year && 
        t.createdAt.month == targetMonth.month
      ).length.toDouble();
    }
    return monthlyCounts;
  }

  List<double> get corporateFilingStats {
    final now = DateTime.now();
    List<double> monthlyCounts = List.filled(6, 0.0);
    
    for (int i = 0; i < 6; i++) {
      final targetMonth = DateTime(now.year, now.month - (5 - i), 1);
      monthlyCounts[i] = data.tickets.where((t) => 
        t.returnType.contains('ITR-6') &&
        t.createdAt.year == targetMonth.year && 
        t.createdAt.month == targetMonth.month
      ).length.toDouble();
    }
    return monthlyCounts;
  }

  int get totalActiveTickets => data.totalActiveTickets;
  int get unassignedCount => data.unassignedCount;
  int get filedCount => data.filedCount;
  String get totalRevenueFormatted =>
      '₹${NumberFormat('#,##,###').format(data.totalRevenue)}';

  void assignCA(String ticketId, String caId) {
    data.assignCA(ticketId, caId);
    Get.snackbar(
      'CA Assigned',
      '${data.getCA(caId)?.name ?? caId} assigned successfully.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> createCA({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    // In a production app, we would use a Cloud Function to create users
    // to avoid signing out the admin. For this demo, we'll simulate it
    // or use a second Firebase app instance if really needed.
    
    // For now, let's add it to our local data service first
    final newCa = CAUser(
      id: 'ca_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      role: role,
      avatarUrl: 'https://i.pravatar.cc/150?u=$email',
      activeClients: 0,
    );
    
    data.addCA(newCa);
    
    Get.snackbar(
      'Success',
      'CA $name created successfully.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }
}

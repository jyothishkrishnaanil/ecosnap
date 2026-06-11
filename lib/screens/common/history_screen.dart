// import 'package:ecosnap/providers/historyprovider.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:intl/intl.dart';
// import '../../providers/auth_provider.dart';


// class HistoryScreen extends StatefulWidget {
//   final bool isCitizen;
//   const HistoryScreen({super.key, required this.isCitizen});

//   @override
//   State<HistoryScreen> createState() => _HistoryScreenState();
// }

// class _HistoryScreenState extends State<HistoryScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadHistory();
//     });
//   }

//  Future<void> _loadHistory() async {
//   final authProvider = Provider.of<AuthProvider>(context, listen: false);
//   if (authProvider.user?.id != null) {
//     await Provider.of<HistoryProvider>(context, listen: false)
//         .fetchUserHistory(authProvider.user!.id);
//   } else {
//     print("Error: User ID is null. Cannot fetch history.");
//   }
// }

//   // Format Date: 2026-01-30T00... -> Jan 30, 2026
//   String _formatDate(String? dateString) {
//     if (dateString == null || dateString.isEmpty) return 'N/A';
//     try {
//       final DateTime date = DateTime.parse(dateString);
//       return DateFormat('MMM dd, yyyy').format(date);
//     } catch (e) {
//       return dateString;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<HistoryProvider>(context);

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         title: const Text("History", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         centerTitle: true,
//         iconTheme: const IconThemeData(color: Colors.black),
//       ),
//       body: RefreshIndicator(
//         onRefresh: _loadHistory,
//         child: Builder(
//           builder: (context) {
//             if (provider.isLoading) {
//               return const Center(child: CircularProgressIndicator());
//             }

//             if (provider.error != null) {
//               return Center(child: Text(provider.error!, style: TextStyle(color: Colors.grey.shade600)));
//             }

//             if (provider.history.isEmpty) {
//               return Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.history, size: 64, color: Colors.grey.shade300),
//                     const SizedBox(height: 16),
//                     Text("No history found.", style: TextStyle(color: Colors.grey.shade500, fontSize: 16)),
//                   ],
//                 ),
//               );
//             }

//             return ListView.builder(
//               padding: const EdgeInsets.all(16),
//               itemCount: provider.history.length,
//               itemBuilder: (context, index) {
//                 final item = provider.history[index];

//                 // --- DATA EXTRACTION ---
//                 final String status = item['status'] ?? 'Pending';
                
//                 // Prioritize collectionDate, fallback to createdAt
//                 final String rawDate = item['collectionDate'] ?? item['createdAt'];
//                 final String displayDate = _formatDate(rawDate);
                
//                 final String type = item['type'] ?? 'Waste Collection';
//                 final bool isDonation = type.toLowerCase().contains('donation');

//                 return Container(
//                   margin: const EdgeInsets.only(bottom: 12),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.04),
//                         blurRadius: 8,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: ListTile(
//                     contentPadding: const EdgeInsets.all(16),
//                     leading: Container(
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: isDonation ? Colors.purple.shade50 : Colors.green.shade50,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Icon(
//                         isDonation ? Icons.volunteer_activism_rounded : Icons.recycling_rounded,
//                         color: isDonation ? Colors.purple : Colors.green,
//                         size: 24,
//                       ),
//                     ),
//                     title: Text(
//                       type.toUpperCase(), 
//                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)
//                     ),
//                     subtitle: Padding(
//                       padding: const EdgeInsets.only(top: 8.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Icon(Icons.calendar_today_rounded, size: 14, color: Colors.grey.shade500),
//                               const SizedBox(width: 4),
//                               Text(displayDate, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
//                             ],
//                           ),
//                           if (item['name'] != null) ...[
//                             const SizedBox(height: 4),
//                              Text("User: ${item['name']}", style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
//                           ]
//                         ],
//                       ),
//                     ),
//                     trailing: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                       decoration: BoxDecoration(
//                         color: _getStatusColor(status).withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(color: _getStatusColor(status).withOpacity(0.2)),
//                       ),
//                       child: Text(
//                         status.toUpperCase(),
//                         style: TextStyle(
//                           color: _getStatusColor(status),
//                           fontSize: 11,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed': return Colors.green;
//       case 'assigned': return Colors.blue;
//       case 'pending': return Colors.orange;
//       case 'cancelled': return Colors.red;
//       default: return Colors.grey;
//     }
//   }
// }

// import 'package:eco_snap/data/models/historymodel.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:intl/intl.dart';
// import '../../providers/auth_provider.dart';
// import '../../providers/historyprovider.dart';


// class HistoryScreen extends StatefulWidget {
//   final bool isCitizen;
//   const HistoryScreen({super.key, required this.isCitizen});

//   @override
//   State<HistoryScreen> createState() => _HistoryScreenState();
// }

// class _HistoryScreenState extends State<HistoryScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadHistory();
//     });
//   }

//   Future<void> _loadHistory() async {
//     final authProvider = Provider.of<AuthProvider>(context, listen: false);
//     // Prefer ID from AuthProvider
//     String? userId = authProvider.user?.id;
    
//     // Fallback: If AuthProvider is empty (during dev), use the ID from your example
//     userId ??= "697c872594a65e273d480e2c"; 

//     if (userId != null) {
//       if (widget.isCitizen) {
//         await Provider.of<HistoryProvider>(context, listen: false)
//             .fetchCitizenHistory(userId);
//       } else {
//         await Provider.of<HistoryProvider>(context, listen: false)
//             .fetchWorkerHistory(userId);
//       }
//     } else {
//       debugPrint("Error: User ID is null. Cannot fetch history.");
//     }
//   }

//   String _formatDate(DateTime date) {
//     try {
//       return DateFormat('MMM dd, yyyy').format(date);
//     } catch (e) {
//       return "Invalid Date";
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<HistoryProvider>(context);

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
     
//       body: RefreshIndicator(
//         onRefresh: _loadHistory,
//         child: Builder(
//           builder: (context) {
//             if (provider.isLoading) {
//               return const Center(child: CircularProgressIndicator());
//             }

//             if (provider.error != null) {
//               return Center(child: Text(provider.error!, style: TextStyle(color: Colors.grey.shade600)));
//             }

//             final historyList = widget.isCitizen 
//                 ? provider.citizenHistory 
//                 : provider.workerHistory;

//             if (historyList.isEmpty) {
//               return Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.history, size: 64, color: Colors.grey.shade300),
//                     const SizedBox(height: 16),
//                     Text("No history found.", style: TextStyle(color: Colors.grey.shade500, fontSize: 16)),
//                   ],
//                 ),
//               );
//             }

//             return ListView.builder(
//               padding: const EdgeInsets.all(16),
//               itemCount: historyList.length,
//               itemBuilder: (context, index) {
//                 // Get strictly typed item
//                 final historyList = widget.isCitizen 
//                     ? provider.citizenHistory 
//                     : provider.workerHistory;
//                 final HistoryItem item = historyList[index];

//                 final String displayDate = _formatDate(item.date);
//                 final bool isDonation = item.isDonation;

//                 return Container(
//                   margin: const EdgeInsets.only(bottom: 12),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.04),
//                         blurRadius: 8,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: ListTile(
//                     contentPadding: const EdgeInsets.all(16),
//                     leading: Container(
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: isDonation ? Colors.purple.shade50 : Colors.green.shade50,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Icon(
//                         isDonation ? Icons.volunteer_activism_rounded : Icons.recycling_rounded,
//                         color: isDonation ? Colors.purple : Colors.green,
//                         size: 24,
//                       ),
//                     ),
//                     title: Text(
//                       item.typeLabel.toUpperCase(), 
//                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)
//                     ),
//                     subtitle: Padding(
//                       padding: const EdgeInsets.only(top: 8.0),
//                       child: Row(
//                         children: [
//                           Icon(Icons.calendar_today_rounded, size: 14, color: Colors.grey.shade500),
//                           const SizedBox(width: 4),
//                           Text(displayDate, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
//                         ],
//                       ),
//                     ),
//                     trailing: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                       decoration: BoxDecoration(
//                         color: _getStatusColor(item.status).withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(color: _getStatusColor(item.status).withOpacity(0.2)),
//                       ),
//                       child: Text(
//                         item.status.toUpperCase(),
//                         style: TextStyle(
//                           color: _getStatusColor(item.status),
//                           fontSize: 11,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed': return Colors.green;
//       case 'assigned': return Colors.blue;
//       case 'accepted': return Colors.blue; // Added accepted
//       case 'pending': return Colors.orange;
//       case 'cancelled': return Colors.red;
//       default: return Colors.grey;
//     }
//   }
// }
import 'package:eco_snap/data/models/historymodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/auth_provider.dart';
import '../../providers/historyprovider.dart';

class HistoryScreen extends StatefulWidget {
  final bool isCitizen;
  const HistoryScreen({super.key, required this.isCitizen});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadHistory();
    });
  }

  Future<void> _loadHistory() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    String? userId = authProvider.user?.id;
    
    // Fallback for dev
    userId ??= "697c872594a65e273d480e2c"; 

    if (widget.isCitizen) {
      await Provider.of<HistoryProvider>(context, listen: false)
          .fetchCitizenHistory(userId);
    } else {
      await Provider.of<HistoryProvider>(context, listen: false)
          .fetchWorkerHistory(userId);
    }
    }

  // --- COMPLAINT DIALOG LOGIC ---
  void _showComplaintDialog(HistoryItem item) {
    final TextEditingController descriptionController = TextEditingController();
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final historyProvider = Provider.of<HistoryProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("File a Complaint", style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Regarding: ${item.typeLabel}", 
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
            const SizedBox(height: 15),
            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Describe the issue...",
                hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade400),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () async {
              if (descriptionController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please enter a description")),
                );
                return;
              }

              // Use hardcoded IDs if model fields are missing for testing, 
              // but ideally use item.id and item.workerId
              final success = await historyProvider.submitComplaint(
                userId: authProvider.user?.id ?? "696b52544e41501d622cefea",
                employeeId: item.employeeId ?? "696b5789f5b46c635e68210a",
                wasteRequestId: item.id, // Assuming item.id is the wasteRequestId
                description: descriptionController.text.trim(),
                complaintType: widget.isCitizen ? "user-against-employee" : "employee-against-user",
              );

              if (mounted) {
                Navigator.pop(context); // Close dialog
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(success ? "Complaint Submitted" : "Submission Failed"),
                    backgroundColor: success ? Colors.green : Colors.red,
                  ),
                );
              }
            },
            child: const Text("Submit", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    try {
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return "Invalid Date";
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HistoryProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: RefreshIndicator(
        onRefresh: _loadHistory,
        child: Builder(
          builder: (context) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.error != null) {
              return Center(child: Text(provider.error!));
            }

            final historyList = widget.isCitizen 
                ? provider.citizenHistory 
                : provider.workerHistory;

            if (historyList.isEmpty) {
              return const Center(child: Text("No history found."));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: historyList.length,
              itemBuilder: (context, index) {
                // Fixed the list item logic
                final item = historyList[index];
                final String displayDate = _formatDate(item.date);
                final bool isDonation = item.isDonation;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2)),
                    ],
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDonation ? Colors.purple.shade50 : Colors.green.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isDonation ? Icons.volunteer_activism_rounded : Icons.recycling_rounded,
                            color: isDonation ? Colors.purple : Colors.green,
                          ),
                        ),
                        title: Text(item.typeLabel.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Row(
                            children: [
                              Icon(Icons.calendar_today_rounded, size: 14, color: Colors.grey.shade500),
                              const SizedBox(width: 4),
                              Text(displayDate, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                            ],
                          ),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: _getStatusColor(item.status).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            item.status.toUpperCase(),
                            style: TextStyle(color: _getStatusColor(item.status), fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const Divider(height: 1, indent: 16, endIndent: 16),
                      // COMPLAINT ACTION
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton.icon(
                              onPressed: () => _showComplaintDialog(item),
                              icon: const Icon(Icons.report_gmailerrorred_rounded, size: 18, color: Colors.redAccent),
                              label: const Text("Complaint", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed': return Colors.green;
      case 'assigned': return Colors.blue;
      case 'accepted': return Colors.blue;
      case 'pending': return Colors.orange;
      case 'cancelled': return Colors.red;
      default: return Colors.grey;
    }
  }
}
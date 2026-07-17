import 'package:flutter/material.dart';

class UserProfile {
  final String name;
  final String email;
  final String role;
  UserProfile({required this.name, required this.email, required this.role});
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final UserProfile _currentUser = UserProfile(
    name: "David Rith",
    email: "david.rith@example.com",
    role: "Administrator",
  );

  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Check if the screen is a phone screen (width less than 600 pixels)
    bool isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock & Finance', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.blue.shade200,
              child: Text(_currentUser.name[0], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
            ),
          ),
        ],
      ),
      // Mobile View: Bottom Navigation Bar
      bottomNavigationBar: isMobile 
        ? BottomNavigationBar(
            currentIndex: _selectedNavIndex,
            type: BottomNavigationBarType.fixed,
            onTap: (index) => setState(() => _selectedNavIndex = index),
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Overview'),
              BottomNavigationBarItem(icon: Icon(Icons.inventory), label: 'Stock'),
              BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: 'Finance'),
              BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
            ],
          )
        : null,
      body: Row(
        children: [
          // Desktop View: Sidebar Navigation Rail
          if (!isMobile) ...[
            NavigationRail(
              selectedIndex: _selectedNavIndex,
              onDestinationSelected: (index) => setState(() => _selectedNavIndex = index),
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(icon: Icon(Icons.dashboard), label: Text('Overview')),
                NavigationRailDestination(icon: Icon(Icons.inventory), label: Text('Stock')),
                NavigationRailDestination(icon: Icon(Icons.attach_money), label: Text('Finance')),
                NavigationRailDestination(icon: Icon(Icons.settings), label: Text('Settings')),
              ],
            ),
            const VerticalDivider(thickness: 1, width: 1),
          ],

          // Main Screen Workspace (Scrollable to prevent ANY bottom overflow)
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome, ${_currentUser.name}',
                    style: TextStyle(fontSize: isMobile ? 20 : 24, fontWeight: FontWeight.bold),
                  ),
                  Text(_currentUser.role, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 20),

                  // Dynamic Layout Grid: 1 column on Mobile, 2 on Tablet, 4 on Desktop
                  GridView.count(
                    crossAxisCount: isMobile ? 1 : (MediaQuery.of(context).size.width < 900 ? 2 : 4),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: isMobile ? 2.5 : 1.4,
                    children: [
                      _buildKpiCard('Total Valuation', '\$42,500.00', Icons.account_balance_wallet, Colors.green),
                      _buildKpiCard('Net Profit', '\$8,340.00', Icons.trending_up, Colors.blue),
                      _buildKpiCard('Total SKU Items', '1,240 Pcs', Icons.inventory_2, Colors.orange),
                      _buildKpiCard('Low Stock Alerts', '5 Items', Icons.warning_amber_rounded, Colors.red),
                    ],
                  ),
                  const SizedBox(height: 24),

                  Text('Recent History', style: TextStyle(fontSize: isMobile ? 18 : 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  
                  // Wrap Table in SingleChildScrollView horizontally so it never clips on thin screens
                  Card(
                    elevation: 2,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columnSpacing: isMobile ? 20 : 40,
                        columns: const [
                          DataColumn(label: Text('Item Detail')),
                          DataColumn(label: Text('Type')),
                          DataColumn(label: Text('Qty')),
                          DataColumn(label: Text('Net Impact')),
                        ],
                        rows: const [
                          DataRow(cells: [
                            DataCell(Text('Premium Loose Leaf Box')),
                            DataCell(Text('Return')),
                            DataCell(Text('+50')),
                            DataCell(Text('\$0.00')),
                          ]),
                          DataRow(cells: [
                            DataCell(Text('Matcha Green Powder Base')),
                            DataCell(Text('Deduction')),
                            DataCell(Text('-12')),
                            DataCell(Text('-\$240.00', style: TextStyle(color: Colors.red))),
                          ]),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKpiCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            Icon(icon, color: color, size: 28),
          ],
        ),
      ),
    );
  }
}
import 'package:blue_pumpkin/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _menuItems = [
    {'icon': Icons.grid_view_outlined, 'title': 'Dashboard'},
    {'icon': Icons.account_balance_wallet_outlined, 'title': 'Portfolio'},
    {'icon': Icons.inventory_2_outlined, 'title': 'Inventory'},
    {'icon': Icons.person_outline, 'title': 'Profile'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: context.isMobile
          ? AppBar(
              backgroundColor: Colors.white,
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipOval(
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.grey.withOpacity(0.2),
                    ),
                    child: Icon(
                      Icons.person,
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withOpacity(0.7),
                    ),
                  ),
                ),
              ),
              title: Text(
                'Finance Track',
                style: GoogleFonts.poppins(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              elevation: 1,
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.notifications_none,
                      size: 25,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            )
          : null,
      bottomNavigationBar: context.isMobile
          //Mobile BottomNavigator
          ? _buildBottomNavigator(context)
          : null,
      body: Row(
        children: [
          if (!context.isMobile) _buildSidebar(context),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: context.width(220, tabletWidth: 240, desktopWidth: 260),
      color: Theme.of(context).colorScheme.surface,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              'Blue Pumpkin',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: List.generate(_menuItems.length, (index) {
                final item = _menuItems[index];
                final isSelected = _selectedIndex == index;
                return ListTile(
                  selected: isSelected,
                  selectedTileColor: Theme.of(
                    context,
                  ).colorScheme.primaryContainer,
                  leading: Icon(
                    isSelected ? item['activeIcon'] : item['icon'],
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : null,
                  ),
                  title: Text(
                    item['title'],
                    style: TextStyle(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : null,
                      fontWeight: isSelected ? FontWeight.bold : null,
                    ),
                  ),
                  onTap: () => setState(() => _selectedIndex = index),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _DashboardHome();
      case 1:
        return _UsersScreen();
      case 2:
        return _MessagesScreen();
      case 3:
        return _SettingsScreen();
      default:
        return _DashboardHome();
    }
  }

  //widget for the navBar mobile
  Widget _buildBottomNavigator(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) => setState(() {
        _selectedIndex = index;
      }),
      type: BottomNavigationBarType.shifting,
      items: _menuItems.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        final isSelected = index == _selectedIndex;
        return BottomNavigationBarItem(
          icon: _buildNavIcon(
            icon: item['icon'] as IconData,
            isSelected: isSelected,
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.grey,
            backgroundColor: isSelected
                ? Theme.of(context).colorScheme.primary.withOpacity(0.12)
                : Colors.transparent,
            title: item['title'].toString(),
          ),
          label: '',
        );
      }).toList(),
    );
  }

  //background navIcon color
  Widget _buildNavIcon({
    required IconData icon,
    required bool isSelected,
    required Color color,
    required Color backgroundColor,
    required String title,
  }) {
    return Container(
      width: 100,
      height: 58,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(19),
        color: backgroundColor,
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(7.0),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//dashboard
class _DashboardHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, Mr FatCock',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Here is your portfolio summary for today.',
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    spreadRadius: 1,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 20,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.indigoAccent.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.account_balance,
                            color: Colors.indigoAccent.withOpacity(0.6),
                            size: 25,
                          ),
                        ),
                        Spacer(),
                        Container(
                          width: 60,
                          height: 25,
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(
                            child: Text(
                              'Active',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Total Valuation',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      '\$42,500.00',
                      style: GoogleFonts.poppins(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Icon(Icons.trending_up_rounded, color: Colors.green),
                        SizedBox(width: 5),
                        Text(
                          '+12.5% from last month',
                          style: GoogleFonts.poppins(
                            color: Colors.green,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          spreadRadius: 1,
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.trending_up_outlined,
                              color: Colors.green,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            'Net Profit',
                            style: GoogleFonts.poppins(fontSize: 12),
                          ),
                          SizedBox(height: 10),
                          Text(
                            '\$8,340.00',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          spreadRadius: 1,
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.brown.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.inventory_2_outlined,
                              color: Colors.brown,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            'Total Items',
                            style: GoogleFonts.poppins(fontSize: 12),
                          ),
                          SizedBox(height: 10),
                          Text(
                            '1,240 Pcs',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'Recent Activity',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 15),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    spreadRadius: 2,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: card.length,
                  itemBuilder: (context, index) {
                    final item = card[index];
                    return Padding(
                      padding: const EdgeInsets.only(top: 15, bottom: 15),
                      child: ListTile(
                        leading: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: item.color,
                            shape: BoxShape.circle,
                          ),
                          child: item.icon,
                        ),
                        title: Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: Text(
                            '${item.name}',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        subtitle: Text(
                          '${item.time}',
                          style: GoogleFonts.poppins(
                            fontSize: 8,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[600],
                          ),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Text(
                                '${item.price}',
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w400,
                                  color: item.price.contains('-')
                                      ? Colors.redAccent
                                      : Colors.green,
                                ),
                              ),
                            ),
                            Container(
                              width: 70,
                              height: 23,
                              decoration: BoxDecoration(
                                color: item.status.toLowerCase() == 'pending'
                                    ? Colors.grey[500]
                                    : Colors.green,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              child: Text(
                                '${item.status}',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, color: Colors.white, size: 20),
              label: const Text(
                'Add New Transaction',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 24, 43, 141),
                elevation: 2, // Set to 0 if you don't want a drop shadow
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UsersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Users',
        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _MessagesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Messages',
        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Settings',
        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class RecentActivity {
  Color color;
  Icon icon;
  String name;
  String time;
  String price;
  String status;

  RecentActivity({
    required this.color,
    required this.icon,
    required this.name,
    required this.time,
    required this.price,
    required this.status,
  });
}

List<RecentActivity> card = [
  RecentActivity(
    color: Colors.blueAccent.withOpacity(0.1),
    icon: Icon(Icons.shopping_cart_outlined, color: Colors.blueAccent),
    name: 'Inventory Restock',
    time: 'Today, 10:45 AM',
    price: '-\$1.200.00',
    status: 'Pending',
  ),
  RecentActivity(
    color: Colors.green.withOpacity(0.1),
    icon: Icon(
      Icons.payments_outlined,
      color: const Color.fromARGB(255, 51, 121, 53),
    ),
    name: 'Client Payment',
    time: 'Yesterday, 04:20 PM',
    price: '+\$450,00',
    status: 'Success',
  ),
  RecentActivity(
    color: Colors.brown.withOpacity(0.1),
    icon: Icon(Icons.sell_outlined, color: Colors.brown),
    name: 'Bulk Sale #429',
    time: 'Jul 20, 2024',
    price: '+\$2,890.00',
    status: 'Success',
  ),
];

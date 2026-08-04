import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ND Sports Live'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sports_cricket),
            tooltip: 'Cricket Demo',
            onPressed: () => Navigator.pushNamed(context, '/cricket'),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 800;
          return Row(
            children: [
              if (isDesktop)
                NavigationRail(
                  selectedIndex: 0,
                  onDestinationSelected: (int index) {},
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.event),
                      label: Text('Tournaments'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.gavel),
                      label: Text('Auctions'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.account_balance_wallet),
                      label: Text('Wallet'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.card_membership),
                      label: Text('Plans'),
                    ),
                  ],
                ),
              Expanded(
                child: GridView.count(
                  padding: const EdgeInsets.all(16),
                  crossAxisCount: constraints.maxWidth > 600 ? 3 : 1,
                  childAspectRatio: constraints.maxWidth > 600 ? 1.5 : 2.5,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    _buildDashboardCard(context, 'Tournaments', Icons.event, 'Manage live sports tournaments'),
                    _buildDashboardCard(context, 'Digital Auctions', Icons.gavel, 'Player auctions and squad limits'),
                    _buildDashboardCard(context, 'Wallet', Icons.account_balance_wallet, 'Manage credits and tickets'),
                    _buildDashboardCard(context, 'Plans & Subscriptions', Icons.card_membership, 'Scoring ticker plans'),
                    _buildDashboardCard(context, 'Scorers', Icons.person, 'Assign dedicated scorers'),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: MediaQuery.of(context).size.width <= 800
          ? BottomNavigationBar(
              currentIndex: 0,
              type: BottomNavigationBarType.fixed,
              onTap: (index) {},
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Tournaments'),
                BottomNavigationBarItem(icon: Icon(Icons.gavel), label: 'Auctions'),
                BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: 'Wallet'),
                BottomNavigationBarItem(icon: Icon(Icons.card_membership), label: 'Plans'),
              ],
            )
          : null,
    );
  }

  Widget _buildDashboardCard(BuildContext context, String title, IconData icon, String description) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: () {
          if (title == 'Tournaments') {
            Navigator.pushNamed(context, '/cricket');
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 16),
              Text(title, style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(description, style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

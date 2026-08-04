import 'package:flutter/material.dart';

class CricketScreen extends StatelessWidget {
  const CricketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Cricket Tournament Management'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Matches'),
              Tab(text: 'Teams'),
              Tab(text: 'Points Table'),
              Tab(text: 'Statistics'),
              Tab(text: 'Scoring Control'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            MatchesView(),
            TeamsView(),
            PointsTableView(),
            Center(child: Text('Tournament Statistics (Batting, Bowling)')),
            ScoringControlView(),
          ],
        ),
      ),
    );
  }
}

class MatchesView extends StatelessWidget {
  const MatchesView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: const Icon(Icons.sports_cricket),
            title: Text('Match ${index + 1}: Mumbai Indians vs Royal Challengers Bangalore'),
            subtitle: const Text('Group Match | 10 Overs | Live'),
            trailing: const Chip(label: Text('Live Scoring'), backgroundColor: Colors.redAccent),
          ),
        );
      },
    );
  }
}

class TeamsView extends StatelessWidget {
  const TeamsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          leading: const CircleAvatar(child: Text('MI')),
          title: const Text('Mumbai Indians'),
          subtitle: const Text('15 Players'),
          trailing: IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
        ),
        ListTile(
          leading: const CircleAvatar(child: Text('RCB')),
          title: const Text('Royal Challengers Bangalore'),
          subtitle: const Text('15 Players'),
          trailing: IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
        ),
      ],
    );
  }
}

class PointsTableView extends StatelessWidget {
  const PointsTableView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('Team')),
          DataColumn(label: Text('M')),
          DataColumn(label: Text('W')),
          DataColumn(label: Text('L')),
          DataColumn(label: Text('Pts')),
          DataColumn(label: Text('NRR')),
        ],
        rows: const [
          DataRow(cells: [
            DataCell(Text('MI')),
            DataCell(Text('5')),
            DataCell(Text('4')),
            DataCell(Text('1')),
            DataCell(Text('8')),
            DataCell(Text('+1.250')),
          ]),
          DataRow(cells: [
            DataCell(Text('RCB')),
            DataCell(Text('5')),
            DataCell(Text('3')),
            DataCell(Text('2')),
            DataCell(Text('6')),
            DataCell(Text('+0.850')),
          ]),
        ],
      ),
    );
  }
}

class ScoringControlView extends StatelessWidget {
  const ScoringControlView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Live Match Controls', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var score in ['0', '1', '2', '3', '4', '6'])
                ElevatedButton(
                  onPressed: () {},
                  child: Text(score),
                ),
              ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text('WICKET', style: TextStyle(color: Colors.white))),
              ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), child: const Text('WIDE', style: TextStyle(color: Colors.white))),
              ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), child: const Text('NO BALL', style: TextStyle(color: Colors.white))),
            ],
          ),
          const SizedBox(height: 32),
          Text('Broadcast Overlay Controls', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Show Lower Third Scoreboard'),
            value: true,
            onChanged: (v) {},
          ),
          SwitchListTile(
            title: const Text('Show Manhattan Chart'),
            value: false,
            onChanged: (v) {},
          ),
        ],
      ),
    );
  }
}

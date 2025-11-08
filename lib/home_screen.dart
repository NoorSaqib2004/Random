import 'package:flutter/material.dart';
import 'flashcard.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Flashcard> cards = [
    Flashcard(question: 'What is Flutter?', answer: 'UI toolkit by Google.'),
    Flashcard(question: 'Language?', answer: 'Dart'),
    Flashcard(question: 'Hot reload means?', answer: 'Instant UI update'),
  ];
  int learned = 0;

  Future<void> _refresh() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      learned = 0;
    });
  }

  void _addCard() {
    setState(() {
      cards.insert(0, Flashcard(question: 'New Q', answer: 'New A'));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              expandedHeight: 120,
              flexibleSpace: FlexibleSpaceBar(
                title: Text('$learned of ${cards.length} learned'),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                    (ctx, i) {
                  var card = cards[i];
                  bool show = false;
                  return Dismissible(
                    key: ValueKey(card.question),
                    onDismissed: (_) => setState(() => learned++),
                    background: Container(color: Colors.green),
                    child: StatefulBuilder(
                      builder: (ctx, setInner) => ListTile(
                        title: Text(show ? card.answer : card.question),
                        onTap: () => setInner(() => show = !show),
                      ),
                    ),
                  );
                },
                childCount: cards.length,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton:
      FloatingActionButton(onPressed: _addCard, child: const Icon(Icons.add)),
    );
  }
}
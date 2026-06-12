import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/match.dart';
import '../../domain/usecases/get_matches_by_date_usecase.dart';
import '../../domain/usecases/get_match_detail_usecase.dart';
import '../widgets/match_card.dart';

class HomeScreen extends StatefulWidget {
  final GetMatchesByDateUseCase getMatchesUseCase;
  final GetMatchDetailUseCase getMatchDetailUseCase;

  const HomeScreen({
    Key? key,
    required this.getMatchesUseCase,
    required this.getMatchDetailUseCase,
  }) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late DateTime _selectedDate;
  late Future<List<Match>> _matchesFuture;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _loadMatches();
  }

  void _loadMatches() {
    _matchesFuture = widget.getMatchesUseCase(_selectedDate);
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2026, 6, 11),
      lastDate: DateTime(2026, 7, 19),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _loadMatches();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const fifaBlue = Color(0xFF01002C);
    const surfaceHigh = Color(0xFFE7E8E9);
    const outline = Color(0xFF77767F);
    const surfaceColor = Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: surfaceColor,
      appBar: AppBar(
        backgroundColor: fifaBlue,
        elevation: 4,
        shadowColor: Colors.black26,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuBJ2EeLP5JHs3XdRyb4q8JiRIJ2Uzz0XEBq5liqgN201qs5jcKt_HJ6SwFJNe0hprThYUNeYFEBbMhN78WtvAbJTf26Ei2HRZ1w8hL0zQXYQJwkllF4xphr8x5nhMyIpZ7Ny_W_CYc7To9CU1KjSQy4Iq4scxLTyb94_XFEBp31CSvzYC05TnOK5TfP88s7Nqv-KfiIs4eZdSRQps7GSayuPsl0tv7FRKEckiqkFi1MH7Hdd6u-OZEBI5iPZfVIkZAbtSfBBaNRfmgc',
                width: 32,
                height: 32,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.public, color: Colors.white),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'WORLD CUP 2026',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20, color: Colors.white, letterSpacing: -1.0),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today, color: Colors.white),
            onPressed: () => _selectDate(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Selector de Fechas estilo Píldora
            Container(
              height: 50,
              margin: const EdgeInsets.only(top: 16, bottom: 8),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: 7,
                itemBuilder: (context, index) {
                  final date = DateTime(2026, 6, 11).add(Duration(days: index));
                  final isSelected = date.day == _selectedDate.day && date.month == _selectedDate.month;
                  
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDate = date;
                        _loadMatches();
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? fifaBlue : surfaceHigh,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        '${DateFormat('MMM').format(date).toUpperCase()} ${date.day}',
                        style: TextStyle(
                          color: isSelected ? Colors.white : outline,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Text(
                'OPENING MATCHDAY • MEXICO CITY',
                style: TextStyle(color: outline, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2),
              ),
            ),
            
            FutureBuilder<List<Match>>(
              future: _matchesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(40.0),
                    child: Center(child: CircularProgressIndicator(color: Color(0xFF4ED8A0))),
                  );
                } else if (snapshot.hasError) {
                  return Container(
                    padding: const EdgeInsets.all(24),
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFDAD6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Error: ${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Color(0xFF93000A), fontWeight: FontWeight.bold),
                    ),
                  );
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.sports_soccer, size: 64, color: outline.withOpacity(0.5)),
                          const SizedBox(height: 16),
                          const Text(
                            'No hay partidos del Mundial en esta fecha',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF47464E)),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final matches = snapshot.data!;
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: matches.length,
                  itemBuilder: (context, index) {
                    return MatchCard(
                      match: matches[index],
                      getMatchDetailUseCase: widget.getMatchDetailUseCase,
                    );
                  },
                );
              },
            ),
            
            // Sección Inside the World Cup
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Inside the World Cup', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: fifaBlue)),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 320,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 5,
                          child: Container(
                            decoration: BoxDecoration(
                              color: fifaBlue,
                              borderRadius: BorderRadius.circular(12),
                              image: const DecorationImage(
                                image: NetworkImage('https://images.unsplash.com/photo-1574629810360-7efbbe195018?auto=format&fit=crop&q=80&w=1000'),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                gradient: const LinearGradient(
                                  colors: [Colors.black87, Colors.transparent],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                              ),
                              padding: const EdgeInsets.all(16),
                              alignment: Alignment.bottomLeft,
                              child: const Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('EXCLUSIVE', style: TextStyle(color: Color(0xFF4ED8A0), fontSize: 10, fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text('Opening Ceremony preparations in Mexico City', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 4,
                          child: Column(
                            children: [
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: surfaceHigh,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Align(alignment: Alignment.topRight, child: Icon(Icons.stadium, color: Colors.black12, size: 32)),
                                      Text('Stadium Guide: BC Place Vancouver', style: TextStyle(color: fifaBlue, fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF74FBC0),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Icon(Icons.confirmation_number, color: Color(0xFF00734F)),
                                      SizedBox(height: 8),
                                      Text('Last Minute Tickets', style: TextStyle(color: Color(0xFF00734F), fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF4ED8A0),
        child: const Icon(Icons.notifications_active, color: fifaBlue),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: surfaceColor,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -4))],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  decoration: BoxDecoration(color: const Color(0xFF74FBC0), borderRadius: BorderRadius.circular(30)),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.sports_soccer, color: Color(0xFF00734F)),
                      Text('Matches', style: TextStyle(fontSize: 12, color: Color(0xFF00734F), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.leaderboard, color: outline),
                    Text('Standings', style: TextStyle(fontSize: 12, color: outline)),
                  ],
                ),
                const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.article, color: outline),
                    Text('News', style: TextStyle(fontSize: 12, color: outline)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/match.dart';
import '../../domain/usecases/get_match_detail_usecase.dart';
import '../widgets/match_card.dart';

class MatchDetailScreen extends StatefulWidget {
  final String matchId;
  final GetMatchDetailUseCase useCase;

  const MatchDetailScreen({
    Key? key,
    required this.matchId,
    required this.useCase,
  }) : super(key: key);

  @override
  State<MatchDetailScreen> createState() => _MatchDetailScreenState();
}

class _MatchDetailScreenState extends State<MatchDetailScreen> {
  late Future<Match> _matchFuture;

  @override
  void initState() {
    super.initState();
    _matchFuture = widget.useCase(widget.matchId);
  }

  @override
  Widget build(BuildContext context) {
    const fifaBlue = Color(0xFF01002C);
    const surfaceColor = Color(0xFFF8F9FA);
    const outline = Color(0xFF77767F);
    const pitchGreen = Color(0xFF4ED8A0);

    return Scaffold(
      backgroundColor: surfaceColor,
      appBar: AppBar(
        backgroundColor: fifaBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('MATCH DETAIL', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: FutureBuilder<Match>(
        future: _matchFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: pitchGreen));
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Color(0xFF93000A))));
          } else if (!snapshot.hasData) {
            return const Center(child: Text('No match data found'));
          }

          final match = snapshot.data!;
          final isLive = match.scoreOrVs != 'V S';
          final homeFlag = MatchCard.getFlagUrl(match.homeTeam);
          final awayFlag = MatchCard.getFlagUrl(match.awayTeam);
          
          final homeAbbr = match.homeTeam.length >= 3 ? match.homeTeam.substring(0, 3).toUpperCase() : match.homeTeam;
          final awayAbbr = match.awayTeam.length >= 3 ? match.awayTeam.substring(0, 3).toUpperCase() : match.awayTeam;

          return SingleChildScrollView(
            child: Column(
              children: [
                // Header (Hero)
                Container(
                  width: double.infinity,
                  color: fifaBlue,
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
                  child: Column(
                    children: [
                      // Badge LIVE o Fecha
                      if (isLive)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(color: const Color(0xFFFF0F50), borderRadius: BorderRadius.circular(12)),
                          child: const Text('LIVE • 74\'', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                        )
                      else
                        Text(DateFormat('dd MMM yyyy - HH:mm').format(match.date.toLocal()), style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                      
                      const SizedBox(height: 12),
                      Text(match.phase.toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
                      const SizedBox(height: 24),
                      
                      // Equipos y Marcador
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Container(
                                  width: 80, height: 80,
                                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: pitchGreen, width: 2)),
                                  child: homeFlag != null
                                      ? ClipOval(child: Image.network(homeFlag, fit: BoxFit.cover))
                                      : Center(child: Text(homeAbbr, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                                ),
                                const SizedBox(height: 12),
                                Text(homeAbbr, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              isLive ? match.scoreOrVs.replaceAll('-', ':') : 'VS',
                              style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Container(
                                  width: 80, height: 80,
                                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                                  child: awayFlag != null
                                      ? ClipOval(child: Image.network(awayFlag, fit: BoxFit.cover))
                                      : Center(child: Text(awayAbbr, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                                ),
                                const SizedBox(height: 12),
                                Text(awayAbbr, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      // Glass Panel de Goleadores
                      if (isLive)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withOpacity(0.2)),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(children: [Icon(Icons.sports_soccer, color: Colors.white, size: 14), SizedBox(width: 8), Text('Vinícius Júnior 22\'', style: TextStyle(color: Colors.white, fontSize: 12))]),
                                  SizedBox(height: 4),
                                  Row(children: [Icon(Icons.sports_soccer, color: Colors.white, size: 14), SizedBox(width: 8), Text('Rodrygo 61\'', style: TextStyle(color: Colors.white, fontSize: 12))]),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Row(children: [Text('Mbappé 45+2\'', style: TextStyle(color: Colors.white, fontSize: 12)), SizedBox(width: 8), Icon(Icons.sports_soccer, color: Colors.white, size: 14)]),
                                ],
                              )
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                
                // Información del Partido
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Match Information', style: TextStyle(color: fifaBlue, fontSize: 20, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 16),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFC8C5CF).withOpacity(0.3)),
                          boxShadow: [BoxShadow(color: fifaBlue.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 4))],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(child: _buildInfoCell('TOURNAMENT PHASE', match.phase.toUpperCase())),
                                Container(width: 1, height: 60, color: const Color(0xFFC8C5CF).withOpacity(0.2)),
                                Expanded(child: _buildInfoCell('COMPETITION', match.group ?? 'World Cup 2026')),
                              ],
                            ),
                            Divider(height: 1, color: const Color(0xFFC8C5CF).withOpacity(0.2)),
                            _buildInfoCell('STADIUM', match.stadium ?? 'Sede por Definir', icon: Icons.location_on),
                            Divider(height: 1, color: const Color(0xFFC8C5CF).withOpacity(0.2)),
                            Row(
                              children: [
                                Expanded(child: _buildInfoCell('DATE', DateFormat('MMMM dd, yyyy').format(match.date.toLocal()))),
                                Container(width: 1, height: 60, color: const Color(0xFFC8C5CF).withOpacity(0.2)),
                                Expanded(child: _buildInfoCell('LOCAL TIME', '${DateFormat('HH:mm').format(match.date.toLocal())} EDT')),
                              ],
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      // Stadium Map Visual
                      Container(
                        height: 160,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: const DecorationImage(
                            image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuBGGk6XtjoPsTD-2x8WFRjLSui64tdwcqYGxPCswuydXB43ksQlkWYOI2uyFtZ973jGBDteW6L6IaUdR2bwF2GMG66SvOX0NhnMA8YbXqDNkDU3UCBF7sDC6_e7ZVsYpnCQvjB8fqetmznwfaognNwTLZB_2glJeoqxEddtQhi-aSng-orUCOrAUb0XAvTngHmZIyGbyT5MJlGCu6uQrIBCv7w9c6LjjWUMW464WrT0zOC0XerOW7IYY-U_IhoP0nneDmLMXdKZXH4o'),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              colors: [fifaBlue.withOpacity(0.8), Colors.transparent],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                          padding: const EdgeInsets.all(16),
                          alignment: Alignment.bottomCenter,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Stadium Map', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(color: pitchGreen, borderRadius: BorderRadius.circular(20)),
                                child: const Text('VIEW DETAILS', style: TextStyle(color: fifaBlue, fontSize: 10, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                      // Lineups Mockup (Visual)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Lineups', style: TextStyle(color: fifaBlue, fontSize: 20, fontWeight: FontWeight.w800)),
                          Text('FULL LINEUP', style: TextStyle(color: const Color(0xFF006C4A), fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(color: Colors.white, border: Border.all(color: const Color(0xFFC8C5CF).withOpacity(0.3)), borderRadius: BorderRadius.circular(12)),
                              child: Row(
                                children: [
                                  ClipOval(child: Image.network('https://lh3.googleusercontent.com/aida-public/AB6AXuBf5OJTREGcm-bLZmq1p2ejpX5CYnk4nhq5v6LIXxA4oK-qc4UwUtIj_C1pAKb2w6hkcbYxU6y1EEPv5QpdqLlL5WUFlvo1ulfulR4waesam-xbX_4SIK_VJP1bodB9FAEl3cXUKdGKyD3-vDu2Op034FDqi5eUz1xJ1S6Xy_XsvstuwKNIkIYZaM7uzXtdC6HDnXArobycjueHo1eeDpNysO2jwdiJrYAgLvJ-iKsIJvV5u1qD563RJ-wp8Oea2td-8xoBk6KfOhav', width: 40, height: 40, fit: BoxFit.cover)),
                                  const SizedBox(width: 8),
                                  const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Vinícius', style: TextStyle(fontWeight: FontWeight.bold, color: fifaBlue, fontSize: 12)), Text('CAPTAIN', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold))])
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(color: Colors.white, border: Border.all(color: const Color(0xFFC8C5CF).withOpacity(0.3)), borderRadius: BorderRadius.circular(12)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  const Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('Mbappé', style: TextStyle(fontWeight: FontWeight.bold, color: fifaBlue, fontSize: 12)), Text('CAPTAIN', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold))]),
                                  const SizedBox(width: 8),
                                  ClipOval(child: Image.network('https://lh3.googleusercontent.com/aida-public/AB6AXuCXS9Ftk3OFLXlvEmjeHk56tJ5y3TKNVWj_3GVDkiqqj_WnURwZyVPeFtS_X5ofngCYOBDsczd1mx2uCm0Qk2J5P3g4FHIwxSzLZZF0meHLE9oYBOVICKLmg0Cf_73ebya6SLqV81QJbVImuXHL4Li4_pbTQOGme2yZ0wr8hcpm8-uY2M5oh0ZgLlfgs14sLPQw9ZWzzPd6-XyjyWYnaR8rhdSAylZeatonSxPDvTgBN8ibRtcHdH0bY10sk0lE6OFUpJQbESZxOGB-', width: 40, height: 40, fit: BoxFit.cover)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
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

  Widget _buildInfoCell(String title, String value, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 10, color: Color(0xFF6C757D), fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 4),
          if (icon != null)
            Row(
              children: [
                Icon(icon, color: const Color(0xFF006C4A), size: 16),
                const SizedBox(width: 4),
                Expanded(child: Text(value, style: const TextStyle(color: Color(0xFF01002C), fontWeight: FontWeight.bold, fontSize: 14))),
              ],
            )
          else
            Text(value, style: const TextStyle(color: Color(0xFF01002C), fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}

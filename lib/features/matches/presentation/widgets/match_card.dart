import 'dart:ui';
import 'package:flutter/material.dart';
import '../../domain/entities/match.dart';
import '../screens/match_detail_screen.dart';
import '../../domain/usecases/get_match_detail_usecase.dart';

class MatchCard extends StatelessWidget {
  final Match match;
  final GetMatchDetailUseCase getMatchDetailUseCase;

  const MatchCard({
    Key? key,
    required this.match,
    required this.getMatchDetailUseCase,
  }) : super(key: key);

  static String? getFlagUrl(String teamName) {
    final name = teamName.toLowerCase();
    
    // Banderas HD Proporcionadas por el usuario
    if (name.contains('mexico') || name.contains('méxico')) {
      return 'https://lh3.googleusercontent.com/aida-public/AB6AXuDb71sBxbPvdoU3BcKYHsUvTuXn3wNWZURPwaW6KzH6f0C9KT-D2qizrT5eePybYVBTlHA5GCzc788WoyHy55L-b_0M2wLfaHlWFNHJN8MCSx3P71yiXltqJ381NSFfu7_fH25bxWKYwAaprMPRrx6Yeh2LO6qcZA79rTiwEg0GrEkmlA1oz_0AMH1wYyhMMi7OcIytaqEsXFHU-8uwyOYhBkFU4sl4C3o-QmihiCFZWd0PDr2eI7kmBKwd8HV5bNO6x8NLSbadFQyS';
    }
    if (name.contains('canada') || name.contains('canadá')) {
      return 'https://lh3.googleusercontent.com/aida-public/AB6AXuB77Rh035OtJK3Kwh28XM5XxDACcUguifwrve_S_RznIOg2n-rXWiYxoB7chOMbkSI6U1Q2PNVRoGTyuppB1hgbWZLGqeyUPRNjR4UUI8OknXmbi52Fb-2HiJpAZGgdLtVokBVe-crNV1L40EhDf5Diad7GuJuya6-onFmckOZeeEI5dQYDhn2k7EHp6sCQ1rui5e5GJy7_W5GL24PsXqD18kcbzrASv3L-D2SO7lclEkZewai7p4lJEKPOtR6bwzFZEc9IuJdAcL1s';
    }
    if (name.contains('usa') || name.contains('united states') || name.contains('estados unidos')) {
      return 'https://lh3.googleusercontent.com/aida-public/AB6AXuAPSDHR3pBqRy5IIQ8YtIjbMURBACkr4O-nm3tjDw5y5_wQJklyJjmkjcJ0eqXN7xuQpH5h1xBW-xh6ViuXk2CfhyM6YjOnp-gk_lI8dfZhAJXRUB61cTwMDEDu-rFrcSHHlVdg2oHA2rcPhiLRmKkE8dr7QhJXZvXC5V40W4OP7Cop6_ZjZzM_3hwGYlKGzNQPZz2hn7Q2IyUXQV7HRjLHDYGrc26uqHdZMYycMFZqEiDVrDiLoms0swEp6Lb_ehddUX3CvmFtzlYm';
    }
    if (name.contains('brazil') || name.contains('brasil')) {
      return 'https://lh3.googleusercontent.com/aida-public/AB6AXuB1fDbs6vYnwalRQvwKkoJ9ysZnpqrB6V1PE_3SKH1X4GJSriZs54haP77f1Y31_9X2riBtq57w3wIEfmToy0hl9WOGJxMStZHVFPr1u6Y-S7DBPbi3B1ULMrpFwOyJLyFrX1CKppCF4asu-rbtXldIJ5iuWob91K17l589Agcv0j1-S3j_SPL1n_VwLFCQ8n-HA5OT9wh0N-RAjopdFEizYItPFZ8RGpPYa1vDLLB0f-sUkIXzQNDpm98e5IhScQC9GkfVVIon4JVl';
    }
    if (name.contains('france') || name.contains('francia')) {
      return 'https://lh3.googleusercontent.com/aida-public/AB6AXuCgul6P57m1qfvdhdNfgWNvWnt32xm5DB_57TCvrdQf1QfT_0YfPHVwQU8Rajt1I8X9CLQnIF3eWpgsCnNGSdh39ypi02ptOoHuQ9rgZs6GVPvfVhmPDye6byZXu984M0h90LngT5QT04SBR10cN9PwKN3jL4AT7DVQLgvbpfLUZfsceZcLXln9kXEPL9OrqmR_b0LuX9kZce80Tjip7KsJP0-_NhHIbHyu6CARPqcUvLLuA8WS5ES_ZnlnmDdf_IsZeokRPmdUxHfy';
    }

    // Mapa de países comunes del Mundial para usar FlagCDN (PNGs estables)
    final Map<String, String> countryCodes = {
      'argentina': 'ar', 'england': 'gb-eng', 'inglaterra': 'gb-eng',
      'spain': 'es', 'españa': 'es', 'germany': 'de', 'alemania': 'de',
      'portugal': 'pt', 'netherlands': 'nl', 'países bajos': 'nl', 'holanda': 'nl',
      'italy': 'it', 'italia': 'it', 'belgium': 'be', 'bélgica': 'be',
      'croatia': 'hr', 'croacia': 'hr', 'uruguay': 'uy', 'colombia': 'co',
      'japan': 'jp', 'japón': 'jp', 'south korea': 'kr', 'corea del sur': 'kr',
      'morocco': 'ma', 'marruecos': 'ma', 'senegal': 'sn', 'switzerland': 'ch', 'suiza': 'ch',
      'ecuador': 'ec', 'saudi arabia': 'sa', 'arabia saudita': 'sa', 'poland': 'pl', 'polonia': 'pl',
      'chile': 'cl', 'peru': 'pe', 'perú': 'pe', 'paraguay': 'py', 'venezuela': 've',
      'bolivia': 'bo', 'australia': 'au', 'wales': 'gb-wls', 'gales': 'gb-wls',
      'denmark': 'dk', 'dinamarca': 'dk', 'tunisia': 'tn', 'túnez': 'tn',
      'serbia': 'rs', 'cameroon': 'cm', 'camerún': 'cm', 'ghana': 'gh',
      'costa rica': 'cr', 'qatar': 'qa', 'iran': 'ir', 'irán': 'ir',
      'bosnia': 'ba', 'costa de marfil': 'ci', 'ivory coast': 'ci', "cote d'ivoire": 'ci'
    };

    for (var entry in countryCodes.entries) {
      if (name.contains(entry.key)) {
        return 'https://flagcdn.com/w160/${entry.value}.png';
      }
    }

    // Si no se encuentra, retornamos una bandera genérica o null
    return null;
  }

  @override
  Widget build(BuildContext context) {
    const fifaBlue = Color(0xFF01002C);
    const surfaceHigh = Color(0xFFE7E8E9);
    const outlineVariant = Color(0xFFC8C5CF);
    const liveRed = Color(0xFFFF0F50);
    
    final homeAbbr = match.homeTeam.length >= 3 ? match.homeTeam.substring(0, 3).toUpperCase() : match.homeTeam;
    final awayAbbr = match.awayTeam.length >= 3 ? match.awayTeam.substring(0, 3).toUpperCase() : match.awayTeam;

    final isLive = match.scoreOrVs != 'V S';
    final homeFlag = getFlagUrl(match.homeTeam);
    final awayFlag = getFlagUrl(match.awayTeam);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: outlineVariant.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: fifaBlue.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Indicador LIVE lateral
            if (isLive)
              Container(width: 4, color: liveRed)
            else
              const SizedBox(width: 4),
              
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MatchDetailScreen(
                          matchId: match.id,
                          useCase: getMatchDetailUseCase,
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        // Encabezado de la tarjeta
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${match.group} • ${match.stadium ?? "Sede por definir"}'.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF77767F),
                                letterSpacing: 0.5,
                              ),
                            ),
                            if (isLive)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: liveRed,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'LIVE 64\'',
                                  style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                ),
                              )
                            else
                              const Text(
                                '20:00',
                                style: TextStyle(color: fifaBlue, fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        // Equipos y Marcador
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Home Team
                            Expanded(
                              child: Column(
                                children: [
                                  Container(
                                    width: 64,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: surfaceHigh,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    alignment: Alignment.center,
                                    child: homeFlag != null
                                        ? ClipRRect(
                                            borderRadius: BorderRadius.circular(6),
                                            child: Image.network(homeFlag, width: 64, height: 48, fit: BoxFit.cover),
                                          )
                                        : Text(homeAbbr, style: const TextStyle(fontWeight: FontWeight.bold, color: fifaBlue)),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    match.homeTeam,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                                  ),
                                ],
                              ),
                            ),
                            
                            // Marcador
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: isLive 
                                ? Text(
                                    match.scoreOrVs, // Quitamos el replaceAll problemático
                                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: fifaBlue, letterSpacing: -2),
                                  )
                                : Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: surfaceHigh,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text(
                                      'VS',
                                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF47464E)),
                                    ),
                                  ),
                            ),
                            
                            // Away Team
                            Expanded(
                              child: Column(
                                children: [
                                  Container(
                                    width: 64,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: surfaceHigh,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    alignment: Alignment.center,
                                    child: awayFlag != null
                                        ? ClipRRect(
                                            borderRadius: BorderRadius.circular(6),
                                            child: Image.network(awayFlag, width: 64, height: 48, fit: BoxFit.cover),
                                          )
                                        : Text(awayAbbr, style: const TextStyle(fontWeight: FontWeight.bold, color: fifaBlue)),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    match.awayTeam,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

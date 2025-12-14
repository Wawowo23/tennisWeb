

import 'package:go_router/go_router.dart';
import 'package:tenis_web/models/jugador_model.dart';
import 'package:tenis_web/models/partido_model.dart';
import 'package:tenis_web/presentation/screens/home_screen.dart';
import 'package:tenis_web/presentation/screens/inserta_jugador_screen.dart';
import 'package:tenis_web/presentation/screens/inserta_partido_screen.dart';
import 'package:tenis_web/presentation/screens/jugador_detalles_screen.dart';
import 'package:tenis_web/presentation/screens/jugadores_screen.dart';
import 'package:tenis_web/presentation/screens/partido_pendiente_detalles_screen.dart';
import 'package:tenis_web/presentation/screens/partidos_pendientes_screen.dart';
import 'package:tenis_web/presentation/screens/partidos_terminados_screen.dart';
import 'package:tenis_web/presentation/screens/resultados_partido_screen.dart';
import 'package:tenis_web/presentation/screens/splash_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => HomeScreen(),
      ),
      GoRoute(
      path: '/inserta_jugador',
      builder: (context, state) => InsertaJugadorScreen(),
      ),
      GoRoute(
      path: '/inserta_partido',
      builder: (context, state) => InsertaPartidoScreen(),
      ),
      GoRoute(
      path: '/splash',
      builder: (context, state) {
        final String link = state.extra as String;
        return SplashScreen(link: link);
      },
      ),
      GoRoute(
      path: '/partidos_terminados',
      builder: (context, state) {
        final List<Partido> partidosTerminados = state.extra as List<Partido>;
        return PartidosTerminadosScreen(partidos: partidosTerminados);
      },
      ),
      GoRoute(
      path: '/partidos_pendientes',
      builder: (context, state) {
        final List<Partido> partidosPendientes = state.extra as List<Partido>;
        return PartidosPendientesScreen(partidos: partidosPendientes);
      },
      ),
      GoRoute(
      path: '/jugadores',
      builder: (context, state) {
        final List<Jugador> jugadores = state.extra as List<Jugador>;
        return JugadoresScreen(jugadores: jugadores);
      },
      ),
      GoRoute(
      path: '/partido_resultados',
      builder: (context, state) {
        final Partido partido = state.extra as Partido;
        return ResultadosPartidoScreen(partido: partido);
      },
      ),
      GoRoute(
      path: '/partido_pendiente_detalles',
      builder: (context, state) {
        final Partido partido = state.extra as Partido;
        return PartidoPendienteDetallesScreen(partido: partido);
      },
      ),
      GoRoute(
      path: '/detalle_jugador',
      builder: (context, state) {
        final Jugador jugador = state.extra as Jugador;
        return JugadorDetallesScreen(jugador: jugador);
      },
      ),
  ]
  );
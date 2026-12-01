import 'package:arena_game/app/routes.dart';
import 'package:flutter/material.dart';

import '../../models/models.dart';
import '../../theme/arena_assets.dart';
import '../../theme/arena_theme.dart';
import '../../utils/clase_visual.dart';

/// EJERCICIO 3 · Contenido del Inicio: DISEÑO + NAVEGACIÓN.
///
/// Los datos ya llegan cargados en [jugador] (lo hace `pantalla_inicio.dart`).
/// Diseño de referencia: Diseno_completo_Arena.pdf, pantalla «Inicio».
class ContenidoInicio extends StatelessWidget {
  const ContenidoInicio({
    super.key,
    required this.jugador,
    required this.alVolver,
  });

  final Jugador jugador;

  /// Llámala al volver de otra pantalla para recargar los datos.
  final VoidCallback alVolver;

  // TODO 6 (navegación): método que abre una ruta y, al volver, llama a alVolver():
  Future<void> _ir(BuildContext context, String ruta) async {
    await Navigator.pushNamed(context, ruta);
    alVolver();
  }

  @override
  Widget build(BuildContext context) {
    final clase = claseVisual(jugador.clase);
    final configurado = jugador.configurado;

    // TODO 1: ListView con padding ArenaMedidas.s16 y, en orden: tarjeta, escena, aviso y menú.
    return ListView(
      padding: const EdgeInsets.all(ArenaMedidas.s16),
      children: [
        // TODO 2: TARJETA DEL JUGADOR
        _TarjetaJugador(jugador: jugador, clase: clase),

        // TODO 3: ESCENA
        const SizedBox(height: ArenaMedidas.s16),
        _Escena(jugador: jugador, clase: clase),

        // TODO 4: AVISO si !jugador.configurado
        if (!configurado) ...[
          const SizedBox(height: ArenaMedidas.s16),
          Text(
            'Aún no tienes personaje. Créalo para poder combatir.',
            textAlign: TextAlign.center,
            style: ArenaTextos.cuerpoSuave,
          ),
        ],

        // TODO 5: MENÚ 2×2
        const SizedBox(height: ArenaMedidas.s16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: ArenaMedidas.s16,
          crossAxisSpacing: ArenaMedidas.s16,
          childAspectRatio: 1.5,
          children: [
            _Opcion(
              icono: Icons.sports_kabaddi,
              texto: 'Combatir',
              onTap: configurado ? () => _ir(context, Routes.rival) : null,
            ),
            _Opcion(
              icono: Icons.person,
              texto: 'Mi personaje',
              resaltado: !configurado,
              onTap: () => _ir(context, Routes.personaje),
            ),
            _Opcion(
              icono: Icons.emoji_events,
              texto: 'Ranking',
              onTap: () => _ir(context, Routes.ranking),
            ),
            _Opcion(
              icono: Icons.history,
              texto: 'Historial',
              onTap: () => _ir(context, Routes.historial),
            ),
          ],
        ),
      ],
    );
  }
}

class _TarjetaJugador extends StatelessWidget {
  const _TarjetaJugador({
    required this.jugador,
    required this.clase,
  });

  final Jugador jugador;
  final String clase;

  @override
  Widget build(BuildContext context) {
    final colorClase = ArenaColors.deClase(clase);

    return Container(
      padding: const EdgeInsets.all(ArenaMedidas.s16),
      decoration: BoxDecoration(
        color: ArenaColors.superficie,
        borderRadius: BorderRadius.circular(ArenaMedidas.radioTarjeta),
        border: Border.all(
          color: jugador.configurado ? colorClase : ArenaColors.borde,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: colorClase, width: 2),
            ),
            child: ClipOval(
              child: jugador.configurado
                  ? Image.asset(
                ArenaAssets.avatar(clase),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person),
              )
                  : const Icon(Icons.person),
            ),
          ),
          const SizedBox(width: ArenaMedidas.s16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  jugador.nick,
                  style: ArenaTextos.subtitulo,
                ),
                const SizedBox(height: ArenaMedidas.s4),
                Text(
                  jugador.configurado
                      ? '${nombreClase(jugador.clase)} · ${jugador.victorias}V · ${jugador.derrotas}D'
                      : 'Sin personaje',
                  style: ArenaTextos.cuerpoSuave,
                ),
              ],
            ),
          ),
          const SizedBox(width: ArenaMedidas.s8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${jugador.puntos}',
                style: ArenaTextos.puntos,
              ),
              Text(
                'puntos',
                style: ArenaTextos.cuerpoSuave,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Escena extends StatelessWidget {
  const _Escena({
    required this.jugador,
    required this.clase,
  });

  final Jugador jugador;
  final String clase;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(ArenaMedidas.radioTarjeta),
      child: SizedBox(
        height: 220,
        width: double.infinity,
        child: jugador.configurado
            ? Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              ArenaAssets.fondo,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: ArenaColors.superficie),
            ),
            Align(
              alignment: const Alignment(0, 0.72),
              child: Image.asset(
                ArenaAssets.plataforma,
                width: 210,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                const SizedBox(),
              ),
            ),
            Align(
              alignment: const Alignment(0, 0.35),
              child: Image.asset(
                ArenaAssets.personaje(clase),
                height: 150,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person, size: 64),
              ),
            ),
          ],
        )
            : Container(
          color: ArenaColors.superficie,
          child: const Center(
            child: Icon(
              Icons.question_mark,
              size: 56,
            ),
          ),
        ),
      ),
    );
  }
}

class _Opcion extends StatelessWidget {
  const _Opcion({
    required this.icono,
    required this.texto,
    required this.onTap,
    this.resaltado = false,
  });

  final IconData icono;
  final String texto;
  final VoidCallback? onTap;
  final bool resaltado;

  @override
  Widget build(BuildContext context) {
    final desactivado = onTap == null;
    final colorFondo = resaltado
        ? ArenaColors.dorado
        : ArenaColors.superficie;
    final colorContenido = desactivado
        ? Colors.grey
        : resaltado
        ? ArenaColors.textoSobreDorado
        : Colors.white;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(ArenaMedidas.radioTarjeta),
      child: Container(
        padding: const EdgeInsets.all(ArenaMedidas.s16),
        decoration: BoxDecoration(
          color: colorFondo,
          borderRadius: BorderRadius.circular(ArenaMedidas.radioTarjeta),
          border: Border.all(
            color: resaltado ? ArenaColors.dorado : ArenaColors.borde,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 32, color: colorContenido),
            const SizedBox(height: ArenaMedidas.s8),
            Text(
              texto,
              textAlign: TextAlign.center,
              style: ArenaTextos.cuerpo.copyWith(color: colorContenido),
            ),
          ],
        ),
      ),
    );
  }
}
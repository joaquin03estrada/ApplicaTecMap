import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'Map.dart'; // Ajusta la ruta si tu Map.dart está en otra carpeta

class Services extends StatelessWidget {
  const Services({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final listaServicios = [
      {
        'titulo': 'Servicios Médicos',
        'icono': Icons.medical_services_outlined,
        'subservicios': [
          {
            'titulo': 'Consultorio Médico (Edificio H)',
            'icono': Icons.local_hospital_outlined,
            'informacion':
                'Consulta general, valoración médica y primeros auxilios.\n• Atendido por 3 médicos en turnos matutino y vespertino.',
            'horario':
                'Lunes a Viernes: 7:00 AM - 11:00 AM\nLunes a Viernes: 2:00 PM - 4:00 PM\nLunes a Jueves: 4:00 PM - 7:00 PM',
            'contacto': 'Atención directa en el Edificio H',
            'ubicacion': const LatLng(24.788490997092154, -107.39724202849737),
            'etiquetaMapa': 'Consultorio Médico',
            'enlace': '',
          },
          {
            'titulo': 'Consultorio Médico (Edficio G)',
            'icono': Icons.local_hospital_outlined,
            'informacion':
                'Consulta general, valoración médica y primeros auxilios.',
            'horario': 'Lunes a Viernes: 2:00 PM - 7:00 PM',
            'contacto': 'Atención directa en el Edificio G',
            'ubicacion': const LatLng(24.787344050691495, -107.3975872842104),
            'etiquetaMapa': 'Consultorio Médico',
            'enlace': '',
          },
          {
            'titulo': 'Dentista General',
            'icono': Icons.health_and_safety_outlined,
            'informacion': 'Atención solo para limpiezas en general.',
            'horario': 'Lunes a Viernes: 8:00 AM - 12:00 PM',
            'contacto': 'Atención directa en el Edificio H',
            'ubicacion': const LatLng(24.788490997092154, -107.39724202849737),
            'etiquetaMapa': 'Consultorio Dental',
            'enlace': '',
          },
          {
            'titulo': 'Psicóloga Alma Lorena López Ríos',
            'icono': Icons.psychology_outlined,
            'informacion': '•Gratuito \n•Anonimo\n•Confidencial',
            'horario': 'Cita previa',
            'contacto': 'Agendar cita en el siguiente enlace',
            'ubicacion': const LatLng(24.78864136288585, -107.39628716211007),
            'etiquetaMapa': 'Psicología',
            'enlace': 'https://consultas-lorena-tec.youcanbook.me/',
          },
          {
            'titulo': 'Psicólogo Misael Alejandro Burgos Bayliss',
            'icono': Icons.psychology_outlined,
            'informacion': '•Gratuito \n•Anonimo\n•Confidencial',
            'horario': 'Cita previa',
            'contacto': 'Agendar cita en el siguiente enlace',
            'ubicacion': const LatLng(24.78864136288585, -107.39628716211007),
            'etiquetaMapa': 'Psicología',
            'enlace': 'https://misael-burgos.youcanbook.me/',
          },
        ],
      },
      {
        'titulo': 'Biblioteca',
        'icono': Icons.menu_book_outlined,
        'informacion':
            'Préstamo de libros, acceso a biblioteca digital y salas de estudio.',
        'horario': 'Lunes a Viernes: 7:00 AM - 7:00 PM',
        'contacto': 'cinformacion@culiacan.tecnm.mx',
        'ubicacion': const LatLng(24.78884651751368, -107.39736272788973),
        'etiquetaMapa': 'Biblioteca',
        'enlace':
            'https://elibro.net/es/lc/itculiacan/login_usuario/?next=/es/lc/itculiacan/inicio/',
      },
      {
        'titulo': 'Recursos Financieros',
        'icono': Icons.attach_money_outlined,
        'informacion':
            'Pago de reinscripciones, constancias, certificados y trámites de caja.',
        'horario': 'Lunes a Viernes: 8:00 AM - 6:00 PM',
        'contacto': 'recursos.financieros@culiacan.tecnm.mx',
        'ubicacion': const LatLng(24.78886051916141, -107.39623888234944),
        'etiquetaMapa': 'Recursos Financieros',
        'enlace': '',
      },
      {
        'titulo': 'Servicios Escolares',
        'icono': Icons.groups_outlined,
        'informacion':
            'Certificación y avance académico, emisión de documentos escolares, inscripciones y gestión de becas de manutención.',
        'horario': 'Lunes a Viernes: 8:00 AM - 6:00 PM',
        'contacto': 'se_culiacan@tecnm.mx',
        'ubicacion': const LatLng(24.78886051916141, -107.39623888234944),
        'etiquetaMapa': 'Servicios Escolares',
        'enlace': '',
      },
      {
        'titulo': 'Cafetería',
        'icono': Icons.local_cafe_outlined,
        'informacion':
            'Servicio de alimentos, desayunos, comidas corridas y cafetería estudiantil.',
        'horario': 'Lunes a Viernes: 7:00 AM - 6:00 PM',
        'contacto': 'Atención directa en mostrador',
        'ubicacion': const LatLng(24.788580486061164, -107.39754243599512),
        'etiquetaMapa': 'Cafetería',
        'enlace': '',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xff1b3a6b),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          itemCount: listaServicios.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            return _TarjetaServicioDesplegable(servicio: listaServicios[index]);
          },
        ),
      ),
    );
  }
}

class _TarjetaServicioDesplegable extends StatefulWidget {
  final dynamic servicio;

  const _TarjetaServicioDesplegable({Key? key, required this.servicio})
    : super(key: key);

  @override
  State<_TarjetaServicioDesplegable> createState() =>
      _TarjetaServicioDesplegableState();
}

class _TarjetaServicioDesplegableState
    extends State<_TarjetaServicioDesplegable> {
  bool _expandido = false;

  Future<void> _abrirEnlace(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo abrir el enlace')),
        );
      }
    }
  }

  void _mostrarPanelSubservicios(
    BuildContext context,
    String titulo,
    List subservicios,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xff1b3a6b),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.65,
          minChildSize: 0.45,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              children: [
                // Indicador superior para deslizar
                Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white38,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                // Título del modal
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          titulo,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textScaler: TextScaler.noScaling,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Georgia',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(color: Colors.white24, height: 1),
                // Lista de tarjetas desplegables internas
                Expanded(
                  child: ListView.separated(
                    controller: scrollController,
                    padding: const EdgeInsets.all(20),
                    itemCount: subservicios.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      return _TarjetaServicioDesplegable(
                        servicio: subservicios[index],
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.servicio;
    final LatLng? ubicacion = s['ubicacion'];
    final String enlace = s['enlace'] ?? '';
    final List? subservicios = s['subservicios'];

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 3,
      shadowColor: Colors.black38,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        child: Column(
          children: [
            // Cabecera de la tarjeta (siempre visible)
            InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                if (subservicios != null) {
                  _mostrarPanelSubservicios(context, s['titulo'], subservicios);
                } else {
                  setState(() {
                    _expandido = !_expandido;
                  });
                }
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: const BoxDecoration(
                        color: Color(0xff1b3a6b),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(s['icono'], color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        s['titulo'],
                        maxLines: 2,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        textScaler: TextScaler.noScaling,
                        style: const TextStyle(
                          color: Color(0xff1b3a6b),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Georgia',
                        ),
                      ),
                    ),
                    Icon(
                      subservicios != null
                          ? Icons.open_in_new_rounded
                          : (_expandido
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down),
                      color: const Color(0xff1b3a6b),
                      size: subservicios != null ? 20 : 24,
                    ),
                  ],
                ),
              ),
            ),

            // Contenido desplegable
            if (_expandido)
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(height: 1, thickness: 1),
                    const SizedBox(height: 12),

                    // Información
                    _FilaDetalle(
                      icono: Icons.info_outline,
                      titulo: 'Información',
                      contenido: s['informacion'],
                    ),
                    const SizedBox(height: 10),

                    // Horario de atención
                    _FilaDetalle(
                      icono: Icons.access_time,
                      titulo: 'Horario de atención',
                      contenido: s['horario'],
                    ),
                    const SizedBox(height: 10),

                    // Correos y teléfonos
                    _FilaDetalle(
                      icono: Icons.contact_mail_outlined,
                      titulo: 'Contacto',
                      contenido: s['contacto'],
                    ),
                    const SizedBox(height: 16),

                    // Botones de acción (Ubicación en el mapa y Enlace)
                    Row(
                      children: [
                        if (ubicacion != null)
                          Expanded(
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff1b3a6b),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              icon: const Icon(Icons.location_on, size: 18),
                              label: const Text(
                                'Ver en mapa',
                                style: TextStyle(fontSize: 13),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Map(
                                      markerLocation: ubicacion,
                                      markerLabel: s['etiquetaMapa'],
                                      showDrawerBackButton: true,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        if (ubicacion != null && enlace.isNotEmpty)
                          const SizedBox(width: 10),
                        if (enlace.isNotEmpty)
                          Expanded(
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xff1b3a6b),
                                side: const BorderSide(
                                  color: Color(0xff1b3a6b),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              icon: const Icon(Icons.open_in_new, size: 18),
                              label: const Text(
                                'Sitio web',
                                style: TextStyle(fontSize: 13),
                              ),
                              onPressed: () => _abrirEnlace(enlace),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FilaDetalle extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String contenido;

  const _FilaDetalle({
    Key? key,
    required this.icono,
    required this.titulo,
    required this.contenido,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icono, size: 18, color: const Color(0xff1b3a6b)),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1b3a6b),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                contenido,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[800],
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

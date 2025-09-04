class Ticket {
  final String id;            // uuid (string) generado por Supabase
  final String titulo;
  final String descripcion;
  final String estado;        // 'abierto' | 'en_progreso' | 'cerrado'
  final String prioridad;     // 'baja' | 'media' | 'alta'
  final String creadoPor;     // uid Firebase
  final DateTime creadoEn;

  Ticket({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.estado,
    required this.prioridad,
    required this.creadoPor,
    required this.creadoEn,
  });

  factory Ticket.desdeJson(Map<String, dynamic> j) => Ticket(
    id: j['id'] as String,
    titulo: j['titulo'] as String,
    descripcion: j['descripcion'] as String? ?? '',
    estado: j['estado'] as String? ?? 'abierto',
    prioridad: j['prioridad'] as String? ?? 'media',
    creadoPor: j['creado_por'] as String? ?? '',
    creadoEn: DateTime.parse(j['created_at'] as String),
  );

  Map<String, dynamic> aJsonNew(String empresaId, String uid) => {
    'empresa_id': empresaId,
    'titulo': titulo,
    'descripcion': descripcion,
    'estado': estado,
    'prioridad': prioridad,
    'creado_por': uid,
  };
}

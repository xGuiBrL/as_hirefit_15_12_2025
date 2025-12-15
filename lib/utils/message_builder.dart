class MessageBuilder {
  static Map<String, dynamic> buildMessages(double score, bool isCrudo) {
    String titulo;
    String descripcion;
    String recomendacion;

    if (score >= 70) {
      titulo = isCrudo ? 'Match Alto' : '¡Excelente Compatibilidad!';
      descripcion = isCrudo
          ? 'El CV encaja bien con la oferta.'
          : 'El perfil se alinea perfectamente con los requisitos de la oferta laboral.';
      recomendacion = isCrudo
          ? 'Proceder con la entrevista.'
          : 'Este candidato es una excelente opción para el puesto.';
    } else if (score >= 40) {
      titulo = isCrudo ? 'Match Medio' : 'Compatibilidad Moderada';
      descripcion = isCrudo
          ? 'El CV tiene algunos puntos en común.'
          : 'El perfil tiene una buena base pero podría necesitar algunos ajustes.';
      recomendacion = isCrudo
          ? 'Revisar si cumple con skills clave.'
          : 'Considerar este candidato con algunas mejoras adicionales.';
    } else {
      titulo = isCrudo ? 'Match Bajo' : 'Compatibilidad Limitada';
      descripcion = isCrudo
          ? 'El CV no encaja con la oferta.'
          : 'El perfil no se alinea completamente con la oferta laboral.';
      recomendacion = isCrudo
          ? 'No recomendado.'
          : 'Podría no ser el candidato ideal para este puesto.';
    }

    return {
      'titulo': titulo,
      'descripcion': descripcion,
      'recomendacion': recomendacion,
    };
  }
}
-- «¡Gracias, San Cristóbal!»: video del cierre del Circo de Santa en el Pabellón Colombia (18-dic), antes de Caracas y Valera.
-- Sale sola con Valera (domingo 20 a medianoche, hora de Venezuela). Solo datos e idempotente.
INSERT INTO "Novedad" ("id", "badge", "titulo", "descripcion", "fotoUrl", "fotos", "ctaTexto", "ctaUrl", "cta2Texto", "cta2Url", "afiche", "activo", "fechaInicio", "fechaFin", "orden", "createdAt")
SELECT 'nov_circo_santa_gracias', 'Así se vivió · Pabellón Colombia', '¡Gracias, San Cristóbal!',
  'Santa, el Grinch, las hadas y todo el elenco de El Circo de Santa cerraron a lo grande en San Cristóbal. Este fin de semana todavía puedes vivirlo en Caracas y Valera.',
  '/videos/circo-santa-2026-san-cristobal.mp4', NULL, 'Comprar entrada', 'https://www.tiquemax.com/eventos',
  'Ver en Instagram', 'https://www.instagram.com/divertimania2/', 1, 1, 1797638400000, 1797825599000, -4, (strftime('%s','now') * 1000)
WHERE NOT EXISTS (SELECT 1 FROM "Novedad" WHERE "id" = 'nov_circo_santa_gracias');

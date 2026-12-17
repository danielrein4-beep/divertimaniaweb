-- Novedades con afiche completo y segundo botón; «El Circo de Santa» (San Cristóbal 18, Caracas 19, Valera 20 de diciembre).
-- Cada función sale sola al terminar su día (hora de Venezuela). Idempotente.
ALTER TABLE "Novedad" ADD COLUMN "cta2Texto" TEXT;
ALTER TABLE "Novedad" ADD COLUMN "cta2Url" TEXT;
ALTER TABLE "Novedad" ADD COLUMN "afiche" BOOLEAN NOT NULL DEFAULT false;

INSERT INTO "Novedad" ("id", "badge", "titulo", "descripcion", "fotoUrl", "fotos", "ctaTexto", "ctaUrl", "cta2Texto", "cta2Url", "afiche", "activo", "fechaInicio", "fechaFin", "orden", "createdAt")
SELECT 'nov_circo_santa_sc', 'Vie 18 dic · 5:30 pm · San Cristóbal', 'El Circo de Santa',
  'Un show mágico con Santa Claus, el Grinch, las estrellas K-pop y un elenco lleno de fantasía. Pabellón Colombia (Pabellones), puertas abiertas desde las 4:00 pm. 50 % de descuento en Zona Grinch con tu código.',
  '/images/circo-santa-2026-san-cristobal.jpg', NULL, 'Comprar entrada', 'https://www.tiquemax.com/evento/circo-de-santa-san-cristobal-5-30-p-m',
  'Pedir mi código 50 %', 'https://api.whatsapp.com/send?phone=584247644874&text=Hola%2C%20quiero%20mi%20c%C3%B3digo%20de%2050%20%25%20en%20Zona%20Grinch%20para%20El%20Circo%20de%20Santa%20en%20San%20Crist%C3%B3bal%20%2818%20de%20diciembre%29.', 1, 1, 1797465600000, 1797652799000, -3, (strftime('%s','now') * 1000)
WHERE NOT EXISTS (SELECT 1 FROM "Novedad" WHERE "id" = 'nov_circo_santa_sc');

INSERT INTO "Novedad" ("id", "badge", "titulo", "descripcion", "fotoUrl", "fotos", "ctaTexto", "ctaUrl", "cta2Texto", "cta2Url", "afiche", "activo", "fechaInicio", "fechaFin", "orden", "createdAt")
SELECT 'nov_circo_santa_ccs', 'Sáb 19 dic · 7:00 pm · Caracas', 'El Circo de Santa',
  'Un show mágico con Santa Claus, el Grinch, las estrellas K-pop y un elenco lleno de fantasía. Anfiteatro El Hatillo. La función de las 5:00 pm se agotó: quedan entradas para las 7:00 pm.',
  '/images/circo-santa-2026-caracas.jpg', NULL, 'Comprar entrada', 'https://www.tiquemax.com/evento/circo-de-santa-caracas-7-00-p-m',
  'Más información', 'https://api.whatsapp.com/send?phone=584247644874&text=Hola%2C%20quiero%20informaci%C3%B3n%20de%20El%20Circo%20de%20Santa%20en%20Caracas%20%2819%20de%20diciembre%29.', 1, 1, 1797465600000, 1797739199000, -2, (strftime('%s','now') * 1000)
WHERE NOT EXISTS (SELECT 1 FROM "Novedad" WHERE "id" = 'nov_circo_santa_ccs');

INSERT INTO "Novedad" ("id", "badge", "titulo", "descripcion", "fotoUrl", "fotos", "ctaTexto", "ctaUrl", "cta2Texto", "cta2Url", "afiche", "activo", "fechaInicio", "fechaFin", "orden", "createdAt")
SELECT 'nov_circo_santa_vla', 'Dom 20 dic · 5:00 pm · Valera', 'El Circo de Santa',
  'Un show mágico con Santa Claus, el Grinch, las estrellas K-pop y un elenco lleno de fantasía. Club Italven.',
  '/images/circo-santa-2026-valera.jpg', NULL, 'Comprar entrada', 'https://www.tiquemax.com/eventos',
  'Más información', 'https://api.whatsapp.com/send?phone=584247644874&text=Hola%2C%20quiero%20informaci%C3%B3n%20de%20El%20Circo%20de%20Santa%20en%20Valera%20%2820%20de%20diciembre%29.', 1, 1, 1797465600000, 1797825599000, -1, (strftime('%s','now') * 1000)
WHERE NOT EXISTS (SELECT 1 FROM "Novedad" WHERE "id" = 'nov_circo_santa_vla');

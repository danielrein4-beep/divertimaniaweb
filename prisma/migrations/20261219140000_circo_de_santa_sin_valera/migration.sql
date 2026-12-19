-- Valera ya no va: se apaga su novedad (sin borrarla) y el «¡Gracias, San Cristóbal!» habla solo de Caracas,
-- lleva directo a la función de las 7:00 pm y sale con ella (sábado 19 a medianoche, hora de Venezuela). Solo datos.
UPDATE "Novedad" SET "activo" = 0 WHERE "id" = 'nov_circo_santa_vla';

UPDATE "Novedad" SET
  "descripcion" = 'Santa, el Grinch, las hadas y todo el elenco de El Circo de Santa cerraron a lo grande en San Cristóbal. Hoy a las 7:00 pm todavía puedes vivirlo en Caracas, en el Anfiteatro El Hatillo.',
  "ctaUrl" = 'https://www.tiquemax.com/evento/circo-de-santa-caracas-7-00-p-m',
  "fechaFin" = 1797739199000
WHERE "id" = 'nov_circo_santa_gracias';

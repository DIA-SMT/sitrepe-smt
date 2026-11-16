export const APP = {
  nombre: "SITREPE",
  nombreLargo: "Sistema de Trazabilidad de Empresas, Productos y Envases",
  descripcion:
    "Plataforma digital para la gestión de prestadores de servicios de fumigación y control de plagas urbanas",
  municipio: "Municipalidad de San Miguel de Tucumán",
  secretaria: "Secretaría de Ambiente y Desarrollo Sustentable",
  direccion: "Dirección de Salud Ambiental",
  lema: "La ciudad que queremos.",
  contacto: {
    email: "saludambiental@smt.gob.ar",
    domicilio: "San Martín N.º 1009, San Miguel de Tucumán",
    horario: "Lunes a viernes de 8:00 a 13:00",
  },
  /**
   * Centro toxicológico de la receta domisanitaria (bioseguridad). Tucumán no tiene uno propio para
   * intoxicaciones con domisanitarios: la Dirección indicó el Centro Nacional de Intoxicaciones.
   */
  centroToxicologico: {
    nombre: "Centro Nacional de Intoxicaciones (CNI) · Hospital Posadas",
    telefono: "0800-333-0160",
    lugar: "Hospital Nacional Posadas · 1.er piso, sector D",
    email: "cni@hospitalposadas.gov.ar",
    servicios: [
      "Guardia 24 h, todos los días del año",
      "Determinaciones toxicológicas",
      "Asesoramiento a profesionales",
      "Suministro de antídotos a todo el país",
    ],
  },
  enlaces: {
    /** Listado oficial de ANMAT: desinfestantes y plaguicidas de venta profesional. */
    anmatProductos:
      "https://www.argentina.gob.ar/anmat/regulados/productos-de-uso-domestico/productos-desinfestantes-plaguicidas-insecticidas-0",
  },
  zonaHoraria: "America/Argentina/Tucuman",
  siteUrl: process.env.NEXT_PUBLIC_SITE_URL ?? "http://localhost:3000",
} as const;

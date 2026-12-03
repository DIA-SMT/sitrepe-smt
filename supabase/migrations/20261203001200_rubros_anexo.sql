-- =============================================================================
-- Catálogo de rubros según el Anexo original de la Ord. 2681/98
-- =============================================================================
-- La Dirección mandó las fotos de la "Planilla de exigencias para el control de plagas según usos o
-- actividades" (03/12/2026). Transcripción en docs/anexo-ord-2681-98.md. Reemplaza los 40 rubros
-- agrupados que se habían armado con el informe preliminar:
--   1. Carga los rubros del Anexo tal cual figuran (validados).
--   2. Pasa los establecimientos (y los certificados en borrador) al rubro equivalente del Anexo.
--   3. Desactiva los rubros anteriores sin borrarlos: los certificados ya emitidos conservan su rubro.
-- Las actividades que no figuran (almacenes, panaderías, verdulerías…) se declaran como no tipificadas:
-- la Dirección fija la periodicidad por similitud (Observación del Anexo).

create temporary table anexo_rubros (grupo text, nombre text, periodicidad public.periodicidad, orden integer)
;

insert into anexo_rubros (grupo, nombre, periodicidad, orden) values
  -- Comercio
  ('Comercio', 'Antigüedades', 'trimestral', 1),
  ('Comercio', 'Artículos de deportes', 'trimestral', 2),
  ('Comercio', 'Armería', 'trimestral', 3),
  ('Comercio', 'Ortopedia', 'trimestral', 4),
  ('Comercio', 'Automotores', 'trimestral', 5),
  ('Comercio', 'Bazar y menajes, artículos domésticos', 'trimestral', 6),
  ('Comercio', 'Cerrajería', 'trimestral', 7),
  ('Comercio', 'Ferretería', 'trimestral', 8),
  ('Comercio', 'Fotografía (venta y revelado)', 'trimestral', 9),
  ('Comercio', 'Materiales eléctricos, iluminación y radiofonía', 'trimestral', 10),
  ('Comercio', 'Pinturería', 'trimestral', 11),
  ('Comercio', 'Viveros, florerías y plantas en general', 'bimestral', 12),
  ('Comercio', 'Artículos para piletas de natación', 'trimestral', 13),
  ('Comercio', 'Artículos alimenticios regionales', 'mensual', 14),
  ('Comercio', 'Artículos para gastronomía o alimentación en general', 'mensual', 15),
  ('Comercio', 'Refrigeración', 'trimestral', 16),
  ('Comercio', 'Joyería y regalos', 'trimestral', 17),
  ('Comercio', 'Rodados, bicicletas y accesorios', 'trimestral', 18),
  ('Comercio', 'Grandes tiendas', 'trimestral', 19),
  ('Comercio', 'Boutiques', 'trimestral', 20),
  ('Comercio', 'Autoservicio (productos no alimenticios)', 'trimestral', 21),
  ('Comercio', 'Gas envasado (distribución y depósito)', 'trimestral', 22),
  ('Comercio', 'Maquinarias, motores y herramientas en general', 'trimestral', 23),
  ('Comercio', 'Industrias no alimenticias', 'trimestral', 24),
  ('Comercio', 'Materiales de construcción', 'bimestral', 25),
  ('Comercio', 'Mercerías', 'trimestral', 26),
  ('Comercio', 'Mercados y ferias', 'mensual', 27),
  ('Comercio', 'Galerías comerciales (espacios comunes)', 'trimestral', 28),
  ('Comercio', 'Muebles en general (exposición y venta)', 'trimestral', 29),
  ('Comercio', 'Librería, papelería, cartonería e imprenta', 'bimestral', 30),
  ('Comercio', 'Perfumería', 'trimestral', 31),
  ('Comercio', 'Juguetería y cotillón', 'trimestral', 32),
  ('Comercio', 'Discos y casetes, artículos musicales e instrumentos', 'trimestral', 33),
  ('Comercio', 'Semillería, artículos y herramientas para jardín', 'mensual', 34),
  ('Comercio', 'Bebidas y tabacos', 'mensual', 35),
  ('Comercio', 'Kioscos de golosinas y cigarrillos', 'mensual', 36),
  ('Comercio', 'Supermercados, hipermercados y shoppings', 'mensual', 37),
  ('Comercio', 'Carnicerías', 'mensual', 38),
  ('Comercio', 'Pizzerías y masas (preparado y venta)', 'mensual', 39),
  ('Comercio', 'Heladerías', 'mensual', 40),
  ('Comercio', 'Demoliciones de obras', 'unica_vez', 41),
  ('Comercio', 'Obras en construcción', 'unica_vez', 42),
  ('Comercio', 'Textiles, pieles y cueros', 'trimestral', 43),
  ('Comercio', 'Zapatería y zapatillería', 'trimestral', 44),
  ('Comercio', 'Artículos del hogar', 'trimestral', 45),
  ('Comercio', 'Santería', 'trimestral', 46),
  ('Comercio', 'Animales domésticos (exposición y venta)', 'mensual', 47),
  ('Comercio', 'Veterinarias', 'mensual', 48),
  ('Comercio', 'Vidrios, espejos y cristales', 'trimestral', 49),
  ('Comercio', 'Óptica y fotografía', 'trimestral', 50),
  ('Comercio', 'Videos (venta y alquiler)', 'trimestral', 51),
  ('Comercio', 'Automotores, accesorios y repuestos', 'trimestral', 52),
  ('Comercio', 'Cámaras, cubiertas y neumáticos', 'trimestral', 53),
  ('Comercio', 'Motos y accesorios (nuevos y usados)', 'trimestral', 54),
  ('Comercio', 'Computadoras, repuestos e insumos', 'trimestral', 55),
  ('Comercio', 'Comercialización de envases en general', 'bimestral', 56),
  ('Comercio', 'Envasado de productos alimenticios', 'mensual', 57),
  ('Comercio', 'Envasado de productos no alimenticios', 'trimestral', 58),
  ('Comercio', 'Farmacia, herboristería y homeopatía', 'mensual', 59),
  ('Comercio', 'Aserraderos y carpinterías', 'bimestral', 60),
  ('Comercio', 'Venta de casas prefabricadas en madera', 'trimestral', 61),
  ('Comercio', 'Sustancias químicas, caucho y plásticos', 'trimestral', 62),
  -- Cultura, culto y esparcimiento
  ('Cultura y esparcimiento', 'Biblioteca', 'bimestral', 1),
  ('Cultura y esparcimiento', 'Cafés concert, boliches y salas de fiestas', 'mensual', 2),
  ('Cultura y esparcimiento', 'Centro de exposiciones', 'trimestral', 3),
  ('Cultura y esparcimiento', 'Cines', 'mensual', 4),
  ('Cultura y esparcimiento', 'Circos', 'mensual', 5),
  ('Cultura y esparcimiento', 'Club deportivo y social (no incluye cantinas o similar)', 'trimestral', 6),
  ('Cultura y esparcimiento', 'Restaurantes, cantinas y bares', 'mensual', 7),
  ('Cultura y esparcimiento', 'Estadios', 'trimestral', 8),
  ('Cultura y esparcimiento', 'Galerías de arte', 'trimestral', 9),
  ('Cultura y esparcimiento', 'Estudios profesionales', 'trimestral', 10),
  ('Cultura y esparcimiento', 'Gimnasios', 'bimestral', 11),
  ('Cultura y esparcimiento', 'Museos', 'trimestral', 12),
  ('Cultura y esparcimiento', 'Templos e iglesias', 'anual', 13),
  ('Cultura y esparcimiento', 'Colegios o consejos profesionales', 'trimestral', 14),
  -- Educación
  ('Educación', 'Campus universitarios', 'mensual', 1),
  ('Educación', 'Escuelas y colegios públicos o privados', 'mensual', 2),
  ('Educación', 'Guarderías infantiles públicas o privadas', 'mensual', 3),
  ('Educación', 'Institutos y academias públicos y privados', 'mensual', 4),
  ('Educación', 'Laboratorios médicos en general', 'mensual', 5),
  ('Educación', 'Universitaria en general', 'mensual', 6),
  -- Residencia
  ('Residencia', 'Casas de reposo y convalecencia', 'trimestral', 1),
  ('Residencia', 'Asilos de ancianos', 'trimestral', 2),
  ('Residencia', 'Viviendas en consorcios (espacios comunes)', 'trimestral', 3),
  ('Residencia', 'Vivienda individual', 'anual', 4),
  ('Residencia', 'Departamentos y oficinas en propiedad horizontal', 'anual', 5),
  ('Residencia', 'Hoteles para residencia transitoria', 'bimestral', 6),
  ('Residencia', 'Hoteles de alojamiento por hora', 'mensual', 7),
  ('Residencia', 'Baldíos o construcciones deshabitadas', 'trimestral', 8),
  -- Sanidad
  ('Sanidad', 'Dispensarios', 'mensual', 1),
  ('Sanidad', 'Hospitales', 'mensual', 2),
  ('Sanidad', 'Sanatorios y clínicas', 'mensual', 3),
  ('Sanidad', 'Establecimientos geriátricos', 'mensual', 4),
  ('Sanidad', 'Consultorios médicos', 'mensual', 5),
  -- Servicios
  ('Servicios', 'Agencias comerciales de empleos', 'trimestral', 1),
  ('Servicios', 'Agencias de turismo', 'trimestral', 2),
  ('Servicios', 'Reparación de cámaras y cubiertas', 'trimestral', 3),
  ('Servicios', 'Alimentación en general', 'mensual', 4),
  ('Servicios', 'Estaciones de servicio', 'trimestral', 5),
  ('Servicios', 'Fúnebres (oficinas y depósitos)', 'trimestral', 6),
  ('Servicios', 'Playas de estacionamiento y guarderías', 'trimestral', 7),
  ('Servicios', 'Laboratorios de análisis médicos', 'trimestral', 8),
  ('Servicios', 'Laboratorios de análisis industriales', 'trimestral', 9),
  ('Servicios', 'Lavaderos', 'trimestral', 10),
  ('Servicios', 'Tintorerías', 'trimestral', 11),
  ('Servicios', 'Peluquerías y barberías', 'trimestral', 12),
  ('Servicios', 'Oficinas de servicios personales en general', 'trimestral', 13),
  ('Servicios', 'Oficinas de transportes de pasajeros', 'trimestral', 14),
  ('Servicios', 'Salas velatorias', 'trimestral', 15),
  -- Transporte
  ('Transporte', 'Público de pasajeros urbano e interurbano', 'mensual', 1),
  ('Transporte', 'Público de pasajeros interprovincial e internacional', 'mensual', 2),
  ('Transporte', 'Taxis, taxis diferenciales y remises', 'mensual', 3),
  ('Transporte', 'Expresos de carga (salvo de animales y alimentos)', 'trimestral', 4),
  ('Transporte', 'Transporte de alimentos en general', 'mensual', 5),
  ('Transporte', 'Transporte de animales', 'bimestral', 6),
  ('Transporte', 'Talleres de ómnibus', 'trimestral', 7),
  ('Transporte', 'Transportes escolares', 'mensual', 8),
  ('Transporte', 'Ambulancias', 'mensual', 9),
  ('Transporte', 'Terminales de transporte de pasajeros y playas', 'trimestral', 10),
  ('Transporte', 'El resto de los vehículos, a excepción de los privados', 'trimestral', 11);

insert into public.rubros (grupo, nombre, periodicidad, validado, activo, descripcion)
select a.grupo, a.nombre, a.periodicidad, true, true,
       case when a.periodicidad = 'unica_vez' then 'Por única vez, al iniciar los trabajos para habilitar la obra.'
            else 'Anexo de la Ord. 2681/98.' end
from anexo_rubros a
order by a.grupo, a.orden
on conflict (grupo, nombre) do update
  set periodicidad = excluded.periodicidad, validado = true, activo = true, descripcion = excluded.descripcion;

-- Equivalencias de los rubros anteriores (informe preliminar) con los del Anexo.
create temporary table equivalencias (anterior text, nuevo_grupo text, nuevo text);
insert into equivalencias (anterior, nuevo_grupo, nuevo) values
  ('Supermercados, hipermercados y autoservicios', 'Comercio', 'Supermercados, hipermercados y shoppings'),
  ('Almacenes, despensas y minimercados', 'Comercio', 'Artículos para gastronomía o alimentación en general'),
  ('Carnicerías, pollerías y pescaderías', 'Comercio', 'Carnicerías'),
  ('Panaderías, confiterías y fábricas de pastas', 'Comercio', 'Artículos para gastronomía o alimentación en general'),
  ('Restaurantes, bares, comedores y rotiserías', 'Cultura y esparcimiento', 'Restaurantes, cantinas y bares'),
  ('Verdulerías y fruterías', 'Comercio', 'Artículos para gastronomía o alimentación en general'),
  ('Depósitos y distribuidoras de alimentos', 'Servicios', 'Alimentación en general'),
  ('Kioscos y drugstores', 'Comercio', 'Kioscos de golosinas y cigarrillos'),
  ('Comercios no alimenticios y galerías', 'Comercio', 'Galerías comerciales (espacios comunes)'),
  ('Mercados y ferias', 'Comercio', 'Mercados y ferias'),
  ('Cines, teatros y salas de espectáculos', 'Cultura y esparcimiento', 'Cines'),
  ('Salones de fiestas y eventos', 'Cultura y esparcimiento', 'Cafés concert, boliches y salas de fiestas'),
  ('Clubes, gimnasios y natatorios', 'Cultura y esparcimiento', 'Club deportivo y social (no incluye cantinas o similar)'),
  ('Locales bailables', 'Cultura y esparcimiento', 'Cafés concert, boliches y salas de fiestas'),
  ('Bibliotecas, museos y centros culturales', 'Cultura y esparcimiento', 'Museos'),
  ('Establecimientos educativos (todos los niveles)', 'Educación', 'Escuelas y colegios públicos o privados'),
  ('Jardines maternales y guarderías', 'Educación', 'Guarderías infantiles públicas o privadas'),
  ('Comedores escolares', 'Educación', 'Escuelas y colegios públicos o privados'),
  ('Hoteles, hostales y alojamientos', 'Residencia', 'Hoteles para residencia transitoria'),
  ('Edificios de propiedad horizontal (espacios comunes)', 'Residencia', 'Viviendas en consorcios (espacios comunes)'),
  ('Pensiones y residencias estudiantiles', 'Residencia', 'Hoteles para residencia transitoria'),
  ('Viviendas particulares (casos especiales)', 'Residencia', 'Vivienda individual'),
  ('Hospitales, sanatorios y clínicas', 'Sanidad', 'Sanatorios y clínicas'),
  ('Consultorios y centros de salud', 'Sanidad', 'Consultorios médicos'),
  ('Laboratorios de análisis clínicos', 'Servicios', 'Laboratorios de análisis médicos'),
  ('Farmacias y droguerías', 'Comercio', 'Farmacia, herboristería y homeopatía'),
  ('Geriátricos y residencias de larga estadía', 'Sanidad', 'Establecimientos geriátricos'),
  ('Veterinarias', 'Comercio', 'Veterinarias'),
  ('Oficinas, bancos y reparticiones públicas', 'Servicios', 'Oficinas de servicios personales en general'),
  ('Estaciones de servicio', 'Servicios', 'Estaciones de servicio'),
  ('Peluquerías y centros de estética', 'Servicios', 'Peluquerías y barberías'),
  ('Lavaderos y tintorerías', 'Servicios', 'Lavaderos'),
  ('Industrias y talleres', 'Comercio', 'Industrias no alimenticias'),
  ('Depósitos generales y galpones', 'Comercio', 'Industrias no alimenticias'),
  ('Demoliciones y obras en construcción (al iniciar los trabajos)', 'Comercio', 'Obras en construcción'),
  ('Ómnibus y transporte urbano de pasajeros', 'Transporte', 'Público de pasajeros urbano e interurbano'),
  ('Transporte escolar', 'Transporte', 'Transportes escolares'),
  ('Taxis y remises', 'Transporte', 'Taxis, taxis diferenciales y remises'),
  ('Transporte de alimentos', 'Transporte', 'Transporte de alimentos en general'),
  ('Terminales y estaciones', 'Transporte', 'Terminales de transporte de pasajeros y playas');

-- Mapa id anterior -> id nuevo (solo rubros anteriores que no son, a la vez, del Anexo: "Mercados y ferias",
-- "Veterinarias" y "Estaciones de servicio" pueden coincidir en nombre pero cambiar de grupo).
create temporary table mapa_rubros as
select viejo.id as anterior_id, nuevo.id as nuevo_id
from equivalencias e
join public.rubros viejo on viejo.nombre = e.anterior
join public.rubros nuevo on nuevo.grupo = e.nuevo_grupo and nuevo.nombre = e.nuevo
where viejo.id <> nuevo.id
  and not exists (select 1 from anexo_rubros a where a.grupo = viejo.grupo and a.nombre = viejo.nombre);

update public.establecimientos es set rubro_id = m.nuevo_id
from mapa_rubros m where es.rubro_id = m.anterior_id;

-- Los certificados en borrador todavía no se firmaron: pasan al rubro nuevo y recalculan su vencimiento.
-- Los firmados, presentados o timbrados conservan el rubro con el que se emitieron.
update public.certificados c set rubro_id = m.nuevo_id
from mapa_rubros m where c.rubro_id = m.anterior_id and c.estado = 'borrador';

update public.rubros r set activo = false
from mapa_rubros m where r.id = m.anterior_id;

comment on table public.rubros is
  'Anexo de la Ord. 2681/98: planilla de exigencias según usos y actividades (transcripción en docs/anexo-ord-2681-98.md). Define la periodicidad y por ende el vencimiento de cada certificado.';

drop table anexo_rubros, equivalencias, mapa_rubros;

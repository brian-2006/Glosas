--
-- PostgreSQL database dump
--


-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 16.16 (Debian 16.16-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: aseguradora; Type: TABLE DATA; Schema: public; Owner: glosas
--

INSERT INTO public.aseguradora (id, nombre) VALUES (1, 'Mapfre');
INSERT INTO public.aseguradora (id, nombre) VALUES (2, 'Seguros Bolívar');
INSERT INTO public.aseguradora (id, nombre) VALUES (3, 'Seguros Colpatria');
INSERT INTO public.aseguradora (id, nombre) VALUES (4, 'Sura');


--
-- Data for Name: catalogoprocedimiento; Type: TABLE DATA; Schema: public; Owner: glosas
--

INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (1, 'DEMO-001', 'Resonancia magnética', 'Estudio de imagen por resonancia magnética; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (2, 'DEMO-002', 'Tomografía computarizada', 'Estudio de imagen por tomografía; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (3, 'DEMO-003', 'Radiografía', 'Estudio de imagen por rayos X; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (4, 'DEMO-004', 'Ecografía', 'Estudio de imagen por ultrasonido; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (5, 'DEMO-005', 'Hemograma', 'Análisis de sangre; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (6, 'DEMO-006', 'Consulta médica general', 'Consulta de medicina general; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (7, 'DEMO-007', 'Valoración inicial en urgencias', 'Evaluación inicial por trauma; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (8, 'DEMO-008', 'Sutura de herida', 'Reparación de herida; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (9, 'DEMO-009', 'Inmovilización de extremidad', 'Inmovilización por lesión; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (10, 'DEMO-010', 'Reducción de fractura', 'Tratamiento de fractura; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (11, 'DEMO-011', 'Observación en urgencias', 'Observación clínica; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (12, 'DEMO-012', 'Cirugía ortopédica', 'Intervención por lesión musculoesquelética; dato de prueba');
INSERT INTO public.catalogoprocedimiento (id, codigocatalogo, nombre, descripcion) VALUES (13, 'DEMO-013', 'Terapia física', 'Rehabilitación funcional; dato de prueba');


--
-- Data for Name: paciente; Type: TABLE DATA; Schema: public; Owner: glosas
--

INSERT INTO public.paciente (id, nombre, documento) VALUES (1, 'Paciente de prueba 1', 1);
INSERT INTO public.paciente (id, nombre, documento) VALUES (2, 'Paciente de prueba 2', 2);
INSERT INTO public.paciente (id, nombre, documento) VALUES (3, 'Paciente de prueba 3', 3);
INSERT INTO public.paciente (id, nombre, documento) VALUES (4, 'Paciente de prueba 4', 4);


--
-- Data for Name: cuentamedica; Type: TABLE DATA; Schema: public; Owner: glosas
--

INSERT INTO public.cuentamedica (id, id_paciente, id_aseguradora, historiaclinica, estado, fecha) VALUES (1, 1, 1, 'Caso ficticio de prueba: paciente involucrado en un accidente automovilístico, con dolor en una extremidad. Valoración en urgencias y estudios de imagen. Valores ficticios.', 'revisado', '2026-12-24 22:36:28.203422');
INSERT INTO public.cuentamedica (id, id_paciente, id_aseguradora, historiaclinica, estado, fecha) VALUES (2, 2, 2, 'Caso ficticio de prueba: paciente atendido tras accidente automovilístico, con dolor cervical. Valoración en urgencias e imágenes diagnósticas. Valores ficticios.', 'revisado', '2026-12-24 22:37:29.437371');
INSERT INTO public.cuentamedica (id, id_paciente, id_aseguradora, historiaclinica, estado, fecha) VALUES (3, 3, 3, 'Caso ficticio de prueba: paciente con herida en extremidad tras accidente automovilístico; se registra sutura. Valor ficticio.', 'revisado', '2026-12-24 22:38:01.619655');
INSERT INTO public.cuentamedica (id, id_paciente, id_aseguradora, historiaclinica, estado, fecha) VALUES (4, 4, 4, 'Caso ficticio de prueba: paciente con lesión en extremidad tras accidente automovilístico; se registra inmovilización. Valor ficticio.', 'revisado', '2026-12-24 22:38:14.306701');


--
-- Data for Name: glosa; Type: TABLE DATA; Schema: public; Owner: glosas
--

INSERT INTO public.glosa (id, id_cuentamedica, estado, valoraprobado, motivo) VALUES (1, 1, 'aceptado', 600000.0, NULL);
INSERT INTO public.glosa (id, id_cuentamedica, estado, valoraprobado, motivo) VALUES (2, 2, 'aceptado', 250000.0, NULL);
INSERT INTO public.glosa (id, id_cuentamedica, estado, valoraprobado, motivo) VALUES (3, 3, 'aceptado', 200000.0, NULL);
INSERT INTO public.glosa (id, id_cuentamedica, estado, valoraprobado, motivo) VALUES (4, 4, 'aceptado', 180000.0, NULL);


--
-- Data for Name: procedimiento; Type: TABLE DATA; Schema: public; Owner: glosas
--

INSERT INTO public.procedimiento (id, id_cuentamedica, id_catalogoprocedimiento, estado, valor) VALUES (1, 1, 7, 'aprobado', 100000);
INSERT INTO public.procedimiento (id, id_cuentamedica, id_catalogoprocedimiento, estado, valor) VALUES (2, 1, 1, 'aprobado', 500000);
INSERT INTO public.procedimiento (id, id_cuentamedica, id_catalogoprocedimiento, estado, valor) VALUES (3, 2, 7, 'aprobado', 100000);
INSERT INTO public.procedimiento (id, id_cuentamedica, id_catalogoprocedimiento, estado, valor) VALUES (4, 2, 3, 'aprobado', 150000);
INSERT INTO public.procedimiento (id, id_cuentamedica, id_catalogoprocedimiento, estado, valor) VALUES (5, 3, 8, 'aprobado', 200000);
INSERT INTO public.procedimiento (id, id_cuentamedica, id_catalogoprocedimiento, estado, valor) VALUES (6, 4, 9, 'aprobado', 180000);


--
-- Name: aseguradora_id_seq; Type: SEQUENCE SET; Schema: public; Owner: glosas
--

SELECT pg_catalog.setval('public.aseguradora_id_seq', 4, true);


--
-- Name: catalogoprocedimiento_id_seq; Type: SEQUENCE SET; Schema: public; Owner: glosas
--

SELECT pg_catalog.setval('public.catalogoprocedimiento_id_seq', 13, true);


--
-- Name: cuentamedica_id_seq; Type: SEQUENCE SET; Schema: public; Owner: glosas
--

SELECT pg_catalog.setval('public.cuentamedica_id_seq', 4, true);


--
-- Name: glosa_id_seq; Type: SEQUENCE SET; Schema: public; Owner: glosas
--

SELECT pg_catalog.setval('public.glosa_id_seq', 4, true);


--
-- Name: paciente_id_seq; Type: SEQUENCE SET; Schema: public; Owner: glosas
--

SELECT pg_catalog.setval('public.paciente_id_seq', 4, true);


--
-- Name: procedimiento_id_seq; Type: SEQUENCE SET; Schema: public; Owner: glosas
--

SELECT pg_catalog.setval('public.procedimiento_id_seq', 6, true);


--
-- PostgreSQL database dump complete
--

-- Cuentas ficticias de acceso para instalaciones locales de demostración.
INSERT INTO public.usuario (nombre, email, password, rol, id_aseguradora) VALUES
    ('Administración Demo', 'admin@example.test', 'GlosasDemo-2026!', 'admin', NULL),
    ('Mapfre Demo', 'mapfre@example.test', 'GlosasDemo-2026!', 'aseguradora', 1),
    ('Seguros Bolívar Demo', 'bolivar@example.test', 'GlosasDemo-2026!', 'aseguradora', 2),
    ('Seguros Colpatria Demo', 'colpatria@example.test', 'GlosasDemo-2026!', 'aseguradora', 3),
    ('Sura Demo', 'sura@example.test', 'GlosasDemo-2026!', 'aseguradora', 4);

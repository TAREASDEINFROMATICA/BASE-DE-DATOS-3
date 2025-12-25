--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

-- Started on 2025-08-23 19:56:25

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 228 (class 1259 OID 17395)
-- Name: estudiantes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estudiantes (
    id_estudiante integer NOT NULL,
    nombre character varying(50),
    apellido character varying(50),
    ci character varying(20),
    sexo character(1),
    fecha_nacimiento date,
    direccion character varying(100),
    telefono character varying(20),
    email character varying(50)
);


ALTER TABLE public.estudiantes OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17394)
-- Name: estudiantes_id_estudiante_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estudiantes_id_estudiante_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estudiantes_id_estudiante_seq OWNER TO postgres;

--
-- TOC entry 4951 (class 0 OID 0)
-- Dependencies: 227
-- Name: estudiantes_id_estudiante_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estudiantes_id_estudiante_seq OWNED BY public.estudiantes.id_estudiante;


--
-- TOC entry 222 (class 1259 OID 17342)
-- Name: examenes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.examenes (
    id_examen integer NOT NULL,
    id_materia integer,
    nombre character varying(50),
    fecha date
);


ALTER TABLE public.examenes OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17341)
-- Name: examenes_id_examen_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.examenes_id_examen_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.examenes_id_examen_seq OWNER TO postgres;

--
-- TOC entry 4952 (class 0 OID 0)
-- Dependencies: 221
-- Name: examenes_id_examen_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.examenes_id_examen_seq OWNED BY public.examenes.id_examen;


--
-- TOC entry 220 (class 1259 OID 17325)
-- Name: inscripciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inscripciones (
    id_inscripcion integer NOT NULL,
    id_estudiante integer,
    id_materia integer,
    semestre character varying(10)
);


ALTER TABLE public.inscripciones OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17324)
-- Name: inscripciones_id_inscripcion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inscripciones_id_inscripcion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inscripciones_id_inscripcion_seq OWNER TO postgres;

--
-- TOC entry 4953 (class 0 OID 0)
-- Dependencies: 219
-- Name: inscripciones_id_inscripcion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inscripciones_id_inscripcion_seq OWNED BY public.inscripciones.id_inscripcion;


--
-- TOC entry 218 (class 1259 OID 17318)
-- Name: materias; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.materias (
    id_materia integer NOT NULL,
    nombre character varying(50),
    sigla character varying(20),
    facultad character varying(50)
);


ALTER TABLE public.materias OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 17317)
-- Name: materias_id_materia_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.materias_id_materia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.materias_id_materia_seq OWNER TO postgres;

--
-- TOC entry 4954 (class 0 OID 0)
-- Dependencies: 217
-- Name: materias_id_materia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.materias_id_materia_seq OWNED BY public.materias.id_materia;


--
-- TOC entry 224 (class 1259 OID 17354)
-- Name: notas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notas (
    id_nota integer NOT NULL,
    id_inscripcion integer,
    id_examen integer,
    nota integer
);


ALTER TABLE public.notas OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17353)
-- Name: notas_id_nota_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.notas_id_nota_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.notas_id_nota_seq OWNER TO postgres;

--
-- TOC entry 4955 (class 0 OID 0)
-- Dependencies: 223
-- Name: notas_id_nota_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.notas_id_nota_seq OWNED BY public.notas.id_nota;


--
-- TOC entry 226 (class 1259 OID 17383)
-- Name: pagos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pagos (
    id_pago integer NOT NULL,
    id_estudiante integer,
    mes integer,
    anio integer,
    monto integer,
    estado_pago character varying(20)
);


ALTER TABLE public.pagos OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17382)
-- Name: pagos_id_pago_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pagos_id_pago_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pagos_id_pago_seq OWNER TO postgres;

--
-- TOC entry 4956 (class 0 OID 0)
-- Dependencies: 225
-- Name: pagos_id_pago_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pagos_id_pago_seq OWNED BY public.pagos.id_pago;


--
-- TOC entry 4772 (class 2604 OID 17398)
-- Name: estudiantes id_estudiante; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudiantes ALTER COLUMN id_estudiante SET DEFAULT nextval('public.estudiantes_id_estudiante_seq'::regclass);


--
-- TOC entry 4769 (class 2604 OID 17345)
-- Name: examenes id_examen; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.examenes ALTER COLUMN id_examen SET DEFAULT nextval('public.examenes_id_examen_seq'::regclass);


--
-- TOC entry 4768 (class 2604 OID 17328)
-- Name: inscripciones id_inscripcion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones ALTER COLUMN id_inscripcion SET DEFAULT nextval('public.inscripciones_id_inscripcion_seq'::regclass);


--
-- TOC entry 4767 (class 2604 OID 17321)
-- Name: materias id_materia; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materias ALTER COLUMN id_materia SET DEFAULT nextval('public.materias_id_materia_seq'::regclass);


--
-- TOC entry 4770 (class 2604 OID 17357)
-- Name: notas id_nota; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notas ALTER COLUMN id_nota SET DEFAULT nextval('public.notas_id_nota_seq'::regclass);


--
-- TOC entry 4771 (class 2604 OID 17386)
-- Name: pagos id_pago; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos ALTER COLUMN id_pago SET DEFAULT nextval('public.pagos_id_pago_seq'::regclass);


--
-- TOC entry 4945 (class 0 OID 17395)
-- Dependencies: 228
-- Data for Name: estudiantes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estudiantes (id_estudiante, nombre, apellido, ci, sexo, fecha_nacimiento, direccion, telefono, email) FROM stdin;
1	Luis	Perez	100001	M	2002-05-12	Av. Bolivia 123	68101911	ruben.perez@mail.com
2	Marcos	Gomez	100002	M	2001-11-20	Calle Illimani 45	68101912	ruben.gomez@mail.com
3	Juan	Lopez	100003	M	2003-01-08	Av. Arce 678	68101913	ruben.lopez@mail.com
4	Maria	Mamani	100004	F	2002-07-15	Calle Potosi 910	68101914	maria.mamani@mail.com
5	Carlos	Quispe	100005	M	2001-09-30	Av. Saavedra 1112	68101915	carlos.quispe@mail.com
\.


--
-- TOC entry 4939 (class 0 OID 17342)
-- Dependencies: 222
-- Data for Name: examenes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.examenes (id_examen, id_materia, nombre, fecha) FROM stdin;
1	1	Parcial 1	2025-03-10
2	1	Parcial 2	2025-04-15
3	1	Final	2025-06-20
4	2	Parcial 1	2025-03-12
5	2	Parcial 2	2025-04-18
6	2	Final	2025-06-22
7	3	Parcial 1	2025-03-14
8	3	Final	2025-06-24
9	4	Parcial 1	2025-03-16
10	4	Final	2025-06-25
\.


--
-- TOC entry 4937 (class 0 OID 17325)
-- Dependencies: 220
-- Data for Name: inscripciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inscripciones (id_inscripcion, id_estudiante, id_materia, semestre) FROM stdin;
1	1	1	2025-1
2	1	2	2025-1
3	2	1	2025-1
4	2	3	2025-1
5	3	2	2025-1
6	3	4	2025-1
7	4	1	2025-1
8	5	3	2025-1
\.


--
-- TOC entry 4935 (class 0 OID 17318)
-- Dependencies: 218
-- Data for Name: materias; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.materias (id_materia, nombre, sigla, facultad) FROM stdin;
1	Programacion I	INF111	Informatica
2	Base de Datos	INF121	Informatica
3	Matematica I	MAT101	Informatica
4	Administracion	ADM101	Informatica
\.


--
-- TOC entry 4941 (class 0 OID 17354)
-- Dependencies: 224
-- Data for Name: notas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notas (id_nota, id_inscripcion, id_examen, nota) FROM stdin;
1	1	1	75
2	1	2	80
3	1	3	70
4	2	4	60
5	2	5	65
6	2	6	55
7	3	1	50
8	3	2	60
9	4	7	70
10	5	4	40
11	5	5	45
12	6	10	50
13	7	1	85
14	7	2	90
15	7	3	88
16	8	7	75
17	8	8	80
\.


--
-- TOC entry 4943 (class 0 OID 17383)
-- Dependencies: 226
-- Data for Name: pagos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pagos (id_pago, id_estudiante, mes, anio, monto, estado_pago) FROM stdin;
1	1	3	2025	500	Exitoso
2	1	4	2025	500	Exitoso
3	2	3	2025	500	No realizado
4	2	4	2025	500	Exitoso
5	3	3	2025	500	No realizado
6	4	3	2025	500	Exitoso
7	5	3	2025	500	Exitoso
\.


--
-- TOC entry 4957 (class 0 OID 0)
-- Dependencies: 227
-- Name: estudiantes_id_estudiante_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estudiantes_id_estudiante_seq', 1, false);


--
-- TOC entry 4958 (class 0 OID 0)
-- Dependencies: 221
-- Name: examenes_id_examen_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.examenes_id_examen_seq', 1, false);


--
-- TOC entry 4959 (class 0 OID 0)
-- Dependencies: 219
-- Name: inscripciones_id_inscripcion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inscripciones_id_inscripcion_seq', 1, false);


--
-- TOC entry 4960 (class 0 OID 0)
-- Dependencies: 217
-- Name: materias_id_materia_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.materias_id_materia_seq', 1, false);


--
-- TOC entry 4961 (class 0 OID 0)
-- Dependencies: 223
-- Name: notas_id_nota_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.notas_id_nota_seq', 1, false);


--
-- TOC entry 4962 (class 0 OID 0)
-- Dependencies: 225
-- Name: pagos_id_pago_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pagos_id_pago_seq', 1, false);


--
-- TOC entry 4784 (class 2606 OID 17400)
-- Name: estudiantes estudiantes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudiantes
    ADD CONSTRAINT estudiantes_pkey PRIMARY KEY (id_estudiante);


--
-- TOC entry 4778 (class 2606 OID 17347)
-- Name: examenes examenes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.examenes
    ADD CONSTRAINT examenes_pkey PRIMARY KEY (id_examen);


--
-- TOC entry 4776 (class 2606 OID 17330)
-- Name: inscripciones inscripciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_pkey PRIMARY KEY (id_inscripcion);


--
-- TOC entry 4774 (class 2606 OID 17323)
-- Name: materias materias_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.materias
    ADD CONSTRAINT materias_pkey PRIMARY KEY (id_materia);


--
-- TOC entry 4780 (class 2606 OID 17359)
-- Name: notas notas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notas
    ADD CONSTRAINT notas_pkey PRIMARY KEY (id_nota);


--
-- TOC entry 4782 (class 2606 OID 17388)
-- Name: pagos pagos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_pkey PRIMARY KEY (id_pago);


--
-- TOC entry 4786 (class 2606 OID 17348)
-- Name: examenes examenes_id_materia_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.examenes
    ADD CONSTRAINT examenes_id_materia_fkey FOREIGN KEY (id_materia) REFERENCES public.materias(id_materia);


--
-- TOC entry 4785 (class 2606 OID 17336)
-- Name: inscripciones inscripciones_id_materia_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_id_materia_fkey FOREIGN KEY (id_materia) REFERENCES public.materias(id_materia);


--
-- TOC entry 4787 (class 2606 OID 17365)
-- Name: notas notas_id_examen_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notas
    ADD CONSTRAINT notas_id_examen_fkey FOREIGN KEY (id_examen) REFERENCES public.examenes(id_examen);


--
-- TOC entry 4788 (class 2606 OID 17360)
-- Name: notas notas_id_inscripcion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notas
    ADD CONSTRAINT notas_id_inscripcion_fkey FOREIGN KEY (id_inscripcion) REFERENCES public.inscripciones(id_inscripcion);


-- Completed on 2025-08-23 19:56:25

--
-- PostgreSQL database dump complete
--


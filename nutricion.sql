--
-- PostgreSQL database dump
--

\restrict hDX2XIvx3yCtGbhIPa92zbIKkqPblTnOrOX9vHo1dlf4fwwpV3jkemWyuKeNaQu

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-16 17:44:26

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
-- TOC entry 219 (class 1259 OID 16389)
-- Name: alimentos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alimentos (
    id integer NOT NULL,
    tipo character varying(30) NOT NULL,
    nombre character varying(150) NOT NULL,
    energia_kcal numeric(6,2) NOT NULL,
    proteina_g numeric(6,2) NOT NULL,
    grasa_g numeric(6,2) NOT NULL,
    cho_total_g numeric(6,2) NOT NULL,
    fibra_cruda_g numeric(6,2) NOT NULL,
    humedad_g numeric(6,2) NOT NULL,
    ceniza_g numeric(6,2) NOT NULL,
    calcio_mg numeric(6,2) NOT NULL,
    fosforo_mg numeric(6,2) NOT NULL,
    hierro_mg numeric(6,2) NOT NULL,
    vitamina_a_ug numeric(6,2) NOT NULL,
    tiamina_mg numeric(6,2) NOT NULL,
    riboflavina_mg numeric(6,2) NOT NULL,
    niacina_mg numeric(6,2) NOT NULL,
    vitamina_c_mg numeric(6,2) NOT NULL,
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT alimentos_calcio_mg_check CHECK ((calcio_mg >= (0)::numeric)),
    CONSTRAINT alimentos_ceniza_g_check CHECK ((ceniza_g >= (0)::numeric)),
    CONSTRAINT alimentos_cho_total_g_check CHECK ((cho_total_g >= (0)::numeric)),
    CONSTRAINT alimentos_energia_kcal_check CHECK ((energia_kcal >= (0)::numeric)),
    CONSTRAINT alimentos_fibra_cruda_g_check CHECK ((fibra_cruda_g >= (0)::numeric)),
    CONSTRAINT alimentos_fosforo_mg_check CHECK ((fosforo_mg >= (0)::numeric)),
    CONSTRAINT alimentos_grasa_g_check CHECK ((grasa_g >= (0)::numeric)),
    CONSTRAINT alimentos_hierro_mg_check CHECK ((hierro_mg >= (0)::numeric)),
    CONSTRAINT alimentos_humedad_g_check CHECK ((humedad_g >= (0)::numeric)),
    CONSTRAINT alimentos_niacina_mg_check CHECK ((niacina_mg >= (0)::numeric)),
    CONSTRAINT alimentos_proteina_g_check CHECK ((proteina_g >= (0)::numeric)),
    CONSTRAINT alimentos_riboflavina_mg_check CHECK ((riboflavina_mg >= (0)::numeric)),
    CONSTRAINT alimentos_tiamina_mg_check CHECK ((tiamina_mg >= (0)::numeric)),
    CONSTRAINT alimentos_vitamina_a_ug_check CHECK ((vitamina_a_ug >= (0)::numeric)),
    CONSTRAINT alimentos_vitamina_c_mg_check CHECK ((vitamina_c_mg >= (0)::numeric))
);


ALTER TABLE public.alimentos OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16426)
-- Name: alimentos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.alimentos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alimentos_id_seq OWNER TO postgres;

--
-- TOC entry 5045 (class 0 OID 0)
-- Dependencies: 220
-- Name: alimentos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.alimentos_id_seq OWNED BY public.alimentos.id;


--
-- TOC entry 221 (class 1259 OID 16427)
-- Name: dietas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dietas (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    peso numeric(5,2) NOT NULL,
    talla numeric(5,2) NOT NULL,
    nivel_actividad character varying(20) NOT NULL,
    calorias numeric(6,2),
    glucosa numeric(5,2),
    hba1c numeric(4,2),
    colesterol_total numeric(5,2),
    ldl numeric(5,2),
    hdl numeric(5,2),
    trigliceridos numeric(5,2),
    albumina numeric(4,2),
    proteinas_totales numeric(4,2),
    hemoglobina numeric(4,2),
    ferritina numeric(6,2),
    calcio numeric(5,2),
    fosforo numeric(5,2),
    vitamina_d numeric(5,2),
    vitamina_b12 numeric(6,2),
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT dietas_nivel_actividad_check CHECK (((nivel_actividad)::text = ANY (ARRAY[('sedentario'::character varying)::text, ('ligero'::character varying)::text, ('moderado'::character varying)::text, ('activo'::character varying)::text, ('muy_activo'::character varying)::text]))),
    CONSTRAINT dietas_peso_check CHECK ((peso > (0)::numeric)),
    CONSTRAINT dietas_talla_check CHECK ((talla > (0)::numeric))
);


ALTER TABLE public.dietas OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16439)
-- Name: dietas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dietas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dietas_id_seq OWNER TO postgres;

--
-- TOC entry 5046 (class 0 OID 0)
-- Dependencies: 222
-- Name: dietas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dietas_id_seq OWNED BY public.dietas.id;


--
-- TOC entry 223 (class 1259 OID 16440)
-- Name: dietas_tiempos_alimentacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dietas_tiempos_alimentacion (
    id integer NOT NULL,
    dieta_id integer NOT NULL,
    tiempo_alimentacion_id integer NOT NULL,
    fecha_asignacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.dietas_tiempos_alimentacion OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16447)
-- Name: dietas_tiempos_alimentacion_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dietas_tiempos_alimentacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dietas_tiempos_alimentacion_id_seq OWNER TO postgres;

--
-- TOC entry 5047 (class 0 OID 0)
-- Dependencies: 224
-- Name: dietas_tiempos_alimentacion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dietas_tiempos_alimentacion_id_seq OWNED BY public.dietas_tiempos_alimentacion.id;


--
-- TOC entry 225 (class 1259 OID 16448)
-- Name: pacientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pacientes (
    id integer NOT NULL,
    numero_carnet character varying(20) NOT NULL,
    nombre character varying(100) NOT NULL,
    apellido_paterno character varying(100) NOT NULL,
    apellido_materno character varying(100),
    fecha_nacimiento date NOT NULL,
    genero character varying(20) NOT NULL,
    estado_civil character varying(30),
    ocupacion character varying(100),
    procedencia character varying(100),
    direccion text,
    telefono character varying(20),
    fotografia bytea,
    fotografia_tipo character varying(50),
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pacientes_genero_check CHECK (((genero)::text = ANY (ARRAY[('Masculino'::character varying)::text, ('Femenino'::character varying)::text, ('Otro'::character varying)::text])))
);


ALTER TABLE public.pacientes OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16461)
-- Name: pacientes_dietas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pacientes_dietas (
    id integer NOT NULL,
    paciente_id integer NOT NULL,
    dieta_id integer NOT NULL,
    fecha_asignacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.pacientes_dietas OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16468)
-- Name: pacientes_dietas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pacientes_dietas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pacientes_dietas_id_seq OWNER TO postgres;

--
-- TOC entry 5048 (class 0 OID 0)
-- Dependencies: 227
-- Name: pacientes_dietas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pacientes_dietas_id_seq OWNED BY public.pacientes_dietas.id;


--
-- TOC entry 228 (class 1259 OID 16469)
-- Name: pacientes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pacientes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pacientes_id_seq OWNER TO postgres;

--
-- TOC entry 5049 (class 0 OID 0)
-- Dependencies: 228
-- Name: pacientes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pacientes_id_seq OWNED BY public.pacientes.id;


--
-- TOC entry 229 (class 1259 OID 16470)
-- Name: tiempos_alimentacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tiempos_alimentacion (
    id integer NOT NULL,
    tipo character varying(30) NOT NULL,
    hora time without time zone NOT NULL,
    descripcion text NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.tiempos_alimentacion OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 16480)
-- Name: tiempos_alimentacion_alimentos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tiempos_alimentacion_alimentos (
    id integer NOT NULL,
    tiempo_alimentacion_id integer NOT NULL,
    alimento_id integer NOT NULL,
    cantidad_g numeric(6,2) NOT NULL,
    fecha_asignacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tiempos_alimentacion_alimentos_cantidad_g_check CHECK ((cantidad_g > (0)::numeric))
);


ALTER TABLE public.tiempos_alimentacion_alimentos OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16489)
-- Name: tiempos_alimentacion_alimentos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tiempos_alimentacion_alimentos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tiempos_alimentacion_alimentos_id_seq OWNER TO postgres;

--
-- TOC entry 5050 (class 0 OID 0)
-- Dependencies: 231
-- Name: tiempos_alimentacion_alimentos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tiempos_alimentacion_alimentos_id_seq OWNED BY public.tiempos_alimentacion_alimentos.id;


--
-- TOC entry 232 (class 1259 OID 16490)
-- Name: tiempos_alimentacion_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tiempos_alimentacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tiempos_alimentacion_id_seq OWNER TO postgres;

--
-- TOC entry 5051 (class 0 OID 0)
-- Dependencies: 232
-- Name: tiempos_alimentacion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tiempos_alimentacion_id_seq OWNED BY public.tiempos_alimentacion.id;


--
-- TOC entry 233 (class 1259 OID 16491)
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    apellido_paterno character varying(100) NOT NULL,
    apellido_materno character varying(100) NOT NULL,
    username character varying(50) NOT NULL,
    password_hash text NOT NULL,
    rol character varying(20) DEFAULT 'usuario'::character varying NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT usuarios_rol_check CHECK (((rol)::text = ANY (ARRAY[('admin'::character varying)::text, ('usuario'::character varying)::text])))
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 16506)
-- Name: usuarios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuarios_id_seq OWNER TO postgres;

--
-- TOC entry 5052 (class 0 OID 0)
-- Dependencies: 234
-- Name: usuarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_id_seq OWNED BY public.usuarios.id;


--
-- TOC entry 235 (class 1259 OID 16507)
-- Name: usuarios_pacientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios_pacientes (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    paciente_id integer NOT NULL,
    fecha_asignacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.usuarios_pacientes OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 16514)
-- Name: usuarios_pacientes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_pacientes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuarios_pacientes_id_seq OWNER TO postgres;

--
-- TOC entry 5053 (class 0 OID 0)
-- Dependencies: 236
-- Name: usuarios_pacientes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_pacientes_id_seq OWNED BY public.usuarios_pacientes.id;


--
-- TOC entry 4795 (class 2604 OID 16515)
-- Name: alimentos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alimentos ALTER COLUMN id SET DEFAULT nextval('public.alimentos_id_seq'::regclass);


--
-- TOC entry 4797 (class 2604 OID 16516)
-- Name: dietas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dietas ALTER COLUMN id SET DEFAULT nextval('public.dietas_id_seq'::regclass);


--
-- TOC entry 4799 (class 2604 OID 16517)
-- Name: dietas_tiempos_alimentacion id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dietas_tiempos_alimentacion ALTER COLUMN id SET DEFAULT nextval('public.dietas_tiempos_alimentacion_id_seq'::regclass);


--
-- TOC entry 4801 (class 2604 OID 16518)
-- Name: pacientes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes ALTER COLUMN id SET DEFAULT nextval('public.pacientes_id_seq'::regclass);


--
-- TOC entry 4803 (class 2604 OID 16519)
-- Name: pacientes_dietas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes_dietas ALTER COLUMN id SET DEFAULT nextval('public.pacientes_dietas_id_seq'::regclass);


--
-- TOC entry 4805 (class 2604 OID 16520)
-- Name: tiempos_alimentacion id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_alimentacion ALTER COLUMN id SET DEFAULT nextval('public.tiempos_alimentacion_id_seq'::regclass);


--
-- TOC entry 4807 (class 2604 OID 16521)
-- Name: tiempos_alimentacion_alimentos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_alimentacion_alimentos ALTER COLUMN id SET DEFAULT nextval('public.tiempos_alimentacion_alimentos_id_seq'::regclass);


--
-- TOC entry 4809 (class 2604 OID 16522)
-- Name: usuarios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id SET DEFAULT nextval('public.usuarios_id_seq'::regclass);


--
-- TOC entry 4812 (class 2604 OID 16523)
-- Name: usuarios_pacientes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios_pacientes ALTER COLUMN id SET DEFAULT nextval('public.usuarios_pacientes_id_seq'::regclass);


--
-- TOC entry 5022 (class 0 OID 16389)
-- Dependencies: 219
-- Data for Name: alimentos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alimentos (id, tipo, nombre, energia_kcal, proteina_g, grasa_g, cho_total_g, fibra_cruda_g, humedad_g, ceniza_g, calcio_mg, fosforo_mg, hierro_mg, vitamina_a_ug, tiamina_mg, riboflavina_mg, niacina_mg, vitamina_c_mg, fecha_registro) FROM stdin;
1	CEREALES Y DERIVADOS	Arroz grano largo	356.00	6.00	0.46	82.06	0.65	10.70	0.78	10.20	110.70	1.14	0.00	0.08	0.07	2.10	0.00	2026-04-29 18:42:24.119092
2	CEREALES Y DERIVADOS	Arroz var. Carolina	347.00	7.21	0.42	78.55	0.60	13.10	0.72	10.00	117.00	1.56	0.00	0.06	0.03	2.06	0.00	2026-04-29 18:42:24.119092
3	CEREALES Y DERIVADOS	Arroz var Perla	352.00	7.82	0.24	79.73	0.72	11.23	0.98	0.00	105.00	1.56	0.00	0.06	0.03	2.06	0.00	2026-04-29 18:42:24.119092
4	CEREALES Y DERIVADOS	Arroz corriente	353.00	6.00	0.46	81.21	0.65	11.55	0.78	11.50	113.00	1.45	0.00	0.08	0.07	2.10	0.00	2026-04-29 18:42:24.119092
5	CEREALES Y DERIVADOS	Arroz Integral	355.00	8.20	0.48	79.55	0.79	10.95	0.82	14.30	238.20	2.65	0.00	0.23	0.08	4.20	0.00	2026-04-29 18:42:24.119092
6	CEREALES Y DERIVADOS	Arroz pre cocido	352.00	6.95	0.60	79.73	0.64	12.04	0.69	15.80	118.20	2.06	0.00	0.41	1.02	3.02	0.00	2026-04-29 18:42:24.119092
7	CEREALES Y DERIVADOS	Amaranto	382.00	13.20	7.00	66.50	6.60	11.20	2.10	249.30	459.00	6.60	0.00	0.31	0.02	0.40	0.00	2026-04-29 18:42:24.119092
8	CEREALES Y DERIVADOS	Amaranto tostado	389.00	12.97	6.74	69.01	4.66	9.13	2.15	250.30	468.50	6.80	0.00	0.01	0.01	1.22	0.00	2026-04-29 18:42:24.119092
9	CEREALES Y DERIVADOS	Avena comercial	376.00	13.86	4.58	69.67	1.54	9.87	1.92	52.70	408.00	4.30	0.00	0.64	0.45	1.25	0.00	2026-04-29 18:42:24.119092
10	CEREALES Y DERIVADOS	Avena con cascara	363.00	11.60	4.80	68.40	16.34	10.80	4.40	58.40	353.00	5.30	0.00	0.69	0.48	1.92	0.00	2026-04-29 18:42:24.119092
11	CEREALES Y DERIVADOS	Avena laminada	365.00	13.00	4.50	68.21	1.30	9.88	4.41	54.20	397.00	4.35	0.00	0.54	0.35	1.00	0.00	2026-04-29 18:44:55.444694
12	CEREALES Y DERIVADOS	Cañahua gris	358.00	14.22	4.30	65.57	9.00	10.91	5.00	122.00	372.00	13.00	0.00	0.45	0.06	0.01	0.00	2026-04-29 18:44:55.444694
13	CEREALES Y DERIVADOS	Cañahua parda	352.00	14.06	3.88	65.15	8.90	11.79	5.20	128.20	361.00	12.80	0.00	0.54	0.25	1.00	0.00	2026-04-29 18:44:55.444694
14	CEREALES Y DERIVADOS	Cebada grano entero	357.00	11.80	1.12	74.99	6.58	9.51	2.58	54.00	323.00	5.80	3.52	0.25	0.18	6.25	0.00	2026-04-29 18:44:55.444694
15	CEREALES Y DERIVADOS	Cebada laminada	359.00	9.90	1.08	77.34	0.80	10.50	1.18	91.00	283.50	4.50	0.00	0.04	0.03	3.20	0.00	2026-04-29 18:44:55.444694
16	CEREALES Y DERIVADOS	Maiz (frangolio)	370.00	7.82	3.01	77.97	1.00	10.00	1.20	8.00	210.00	3.00	0.00	0.00	0.00	0.00	0.00	2026-04-29 18:44:55.444694
17	CEREALES Y DERIVADOS	Maiz amarillo entero	372.00	9.33	3.90	74.77	2.47	10.40	1.60	7.00	212.00	2.51	70.58	0.24	0.25	2.68	0.00	2026-04-29 18:44:55.444694
18	CEREALES Y DERIVADOS	Maiz blanco var Palta waltacu	367.00	7.44	3.56	76.26	2.78	11.26	1.48	8.00	268.00	1.70	1.22	0.16	0.14	2.00	0.00	2026-04-29 18:44:55.444694
19	CEREALES Y DERIVADOS	Maiz blanco var Chuncula	379.00	8.32	4.61	76.03	2.81	9.36	1.68	8.10	306.00	2.10	1.23	0.17	0.14	2.75	0.00	2026-04-29 18:44:55.444694
20	CEREALES Y DERIVADOS	Maiz blanco var Chuspillo	375.00	9.91	4.23	74.24	3.06	10.14	1.48	12.00	249.00	2.80	1.01	0.25	0.15	2.81	0.00	2026-04-29 18:44:55.444694
21	CEREALES Y DERIVADOS	Maiz blanco var Uchuquilla	373.00	8.59	4.26	75.11	2.17	10.80	1.24	9.00	226.00	2.20	1.02	0.14	0.15	3.31	0.00	2026-04-29 18:45:35.725976
22	CEREALES Y DERIVADOS	Maiz blanco var Chuspillo tostado	386.00	8.61	4.97	76.73	4.11	8.02	1.66	10.00	264.00	3.30	1.01	0.18	1.17	2.22	0.00	2026-04-29 18:45:35.725976
23	CEREALES Y DERIVADOS	Maiz blanco trillado	367.00	8.40	4.10	74.10	2.40	12.20	1.20	7.20	171.00	2.70	0.00	0.20	0.18	1.60	0.00	2026-04-29 18:45:35.725976
24	CEREALES Y DERIVADOS	Maiz blanco pelado	372.00	6.44	3.90	77.77	1.53	10.37	1.54	51.00	266.00	3.21	1.94	0.18	0.04	1.87	0.00	2026-04-29 18:45:35.725976
25	CEREALES Y DERIVADOS	Maiz amarillo var Tiraque	371.00	7.76	4.22	75.42	2.44	11.12	1.48	9.00	296.00	3.10	80.25	0.15	0.16	2.50	0.00	2026-04-29 18:45:35.725976
26	CEREALES Y DERIVADOS	Maiz amarillo var Altiplano	372.00	9.50	4.15	74.17	3.36	10.40	1.78	13.00	322.00	3.50	70.26	0.18	0.12	2.56	0.00	2026-04-29 18:45:35.725976
27	CEREALES Y DERIVADOS	Maiz amarillo var Cubano	371.00	9.33	3.90	74.72	2.47	10.45	1.60	7.00	164.00	3.56	70.65	0.24	0.25	2.68	0.00	2026-04-29 18:45:35.725976
28	CEREALES Y DERIVADOS	Maiz morado	365.00	7.30	3.40	76.20	2.23	11.40	1.75	12.20	322.00	2.20	2.23	0.38	0.22	2.81	0.00	2026-04-29 18:45:35.725976
29	CEREALES Y DERIVADOS	Maiz jankaquipa	374.00	9.04	4.82	73.65	2.64	10.90	1.58	11.00	288.00	2.80	2.10	0.17	0.19	2.94	0.00	2026-04-29 18:45:35.725976
30	CEREALES Y DERIVADOS	Maíz wilcaparu	370.00	9.07	4.26	73.81	2.46	11.10	1.76	190.00	253.00	4.90	1.22	0.20	0.14	2.81	0.00	2026-04-29 18:45:35.725976
31	CEREALES Y DERIVADOS	Maíz willcaparu frangolio	366.00	8.82	3.86	73.97	2.42	11.60	3.72	21.00	202.00	3.20	1.23	0.24	0.17	2.12	0.00	2026-04-29 18:46:09.757543
32	CEREALES Y DERIVADOS	Quinua var. Coitu	375.00	13.45	5.42	68.12	3.12	10.20	2.81	102.20	250.00	3.10	0.00	0.25	0.23	1.25	0.00	2026-04-29 18:46:09.757543
33	CEREALES Y DERIVADOS	Quinua var Pasancalla	381.00	10.62	6.32	70.33	3.58	9.74	2.99	117.20	247.00	4.20	0.00	0.22	0.22	0.00	0.00	2026-04-29 18:46:09.757543
34	CEREALES Y DERIVADOS	Quinua var. Real	374.00	12.46	6.32	66.91	4.90	11.20	3.11	119.30	275.20	5.70	0.00	0.37	0.46	1.06	0.00	2026-04-29 18:46:09.757543
35	CEREALES Y DERIVADOS	Quinua dulce	369.00	10.68	5.23	68.46	3.94	11.70	2.93	115.00	247.20	5.40	0.00	0.26	0.25	1.06	0.00	2026-04-29 18:46:09.757543
36	CEREALES Y DERIVADOS	Quinua var. Surumi	370.00	10.83	5.00	70.37	3.40	11.00	2.80	110.00	238.90	5.00	0.00	0.00	0.00	0.00	0.00	2026-04-29 18:46:09.757543
37	CEREALES Y DERIVADOS	Quinua var Qaslala	378.00	10.38	5.26	72.29	2.77	9.23	2.84	116.20	245.20	6.70	0.00	0.26	0.28	0.00	0.00	2026-04-29 18:46:09.757543
38	CEREALES Y DERIVADOS	Trigo var. Mocho	357.00	8.82	1.42	77.26	3.32	10.84	1.66	56.00	224.00	4.60	0.00	0.27	0.14	3.87	0.00	2026-04-29 18:46:09.757543
39	CEREALES Y DERIVADOS	Trigo de jankaquipa	368.00	10.78	1.60	77.63	0.00	8.31	1.68	52.00	268.00	4.30	0.00	0.22	0.11	2.00	0.00	2026-04-29 18:46:09.757543
40	CEREALES Y DERIVADOS	Trigo en grano importado	353.00	12.40	1.59	72.34	3.00	12.01	1.76	55.60	237.30	3.68	0.00	0.36	0.07	2.87	0.00	2026-04-29 18:46:09.757543
41	CEREALES Y DERIVADOS	Trigo comercial p/mote	356.00	0.00	1.03	76.40	1.81	10.02	0.00	53.00	316.00	3.00	0.00	0.09	0.04	2.50	0.00	2026-04-29 18:46:40.486288
42	CEREALES Y DERIVADOS	Trigo var. Coposu	354.00	12.30	0.64	74.72	2.71	10.59	1.75	55.00	315.00	2.30	0.00	0.26	0.16	2.56	0.00	2026-04-29 18:46:40.486288
43	CEREALES Y DERIVADOS	Trigo var. Gabo	356.00	9.90	1.24	76.25	3.34	10.91	1.70	54.00	243.00	2.70	0.00	0.32	0.18	3.75	0.00	2026-04-29 18:46:40.486288
44	CEREALES Y DERIVADOS	Trigo var. Montana	358.00	9.31	1.39	77.17	3.43	10.68	1.45	54.00	278.00	2.30	0.00	0.24	0.19	4.12	0.00	2026-04-29 18:46:40.486288
45	CEREALES Y DERIVADOS	Fideo corriente	348.00	11.21	0.86	73.80	0.33	13.54	0.59	51.70	119.00	7.40	0.00	0.00	0.00	0.66	0.00	2026-04-29 18:46:40.486288
46	CEREALES Y DERIVADOS	Fideo estruido codo	375.00	0.00	0.86	81.84	0.29	6.80	0.54	51.30	143.80	0.00	0.00	0.47	0.14	3.91	0.00	2026-04-29 18:46:40.486288
47	CEREALES Y DERIVADOS	Fideo con cañahua	376.00	14.86	2.94	72.64	2.22	8.44	1.12	45.60	227.80	9.24	0.30	0.56	0.00	0.70	0.00	2026-04-29 18:46:40.486288
48	CEREALES Y DERIVADOS	Fideo pasta seca	379.00	11.70	0.80	81.29	0.32	5.82	0.39	50.00	708.70	4.54	0.00	0.56	0.11	0.65	0.00	2026-04-29 18:46:40.486288
49	CEREALES Y DERIVADOS	Fideo tallarin	364.00	9.12	0.31	81.07	0.33	9.10	0.40	57.00	110.60	2.10	0.30	0.56	0.00	0.60	0.00	2026-04-29 18:46:40.486288
532	CARNES Y DERIVADOS CERDO	Pulmón cocido	86.00	12.44	2.12	4.34	0.00	80.35	0.75	16.00	150.00	7.30	0.00	0.05	0.24	2.86	0.00	2026-05-03 17:37:57.086099
533	CARNES Y DERIVADOS LLAMA	Carne fresca	130.00	22.51	3.26	2.72	0.00	70.25	1.26	46.80	189.20	4.62	6.40	0.00	0.00	0.00	0.00	2026-05-03 17:37:57.086099
534	CARNES Y DERIVADOS LLAMA	Carne deshidratada (charque)	354.00	64.23	7.11	8.20	0.00	10.23	10.23	70.00	489.20	15.56	3.28	0.04	0.43	2.75	0.00	2026-05-03 17:37:57.086099
535	CARNES Y DERIVADOS LLAMA	Carne deshidratada Suma Turco	358.00	68.23	6.23	2.64	0.00	9.15	11.75	0.00	0.00	0.00	5.82	0.00	0.00	0.00	0.00	2026-05-03 17:37:57.086099
536	CARNES Y DERIVADOS LLAMA	Carne (lomo) descongelado	130.00	22.40	2.83	3.84	0.00	69.68	1.25	48.20	178.30	4.11	6.60	0.00	0.00	0.00	0.00	2026-05-03 17:37:57.086099
537	CARNES Y DERIVADOS LLAMA	Carne cocida	149.00	18.90	2.39	13.02	0.00	63.50	2.19	42.80	146.20	4.50	5.68	0.05	0.40	4.12	0.00	2026-05-03 17:37:57.086099
538	CARNES Y DERIVADOS AVES	Codorniz carne cocida	199.00	21.13	8.43	9.62	0.00	59.84	0.98	78.00	129.00	4.60	4.00	0.06	1.06	2.53	0.00	2026-05-03 17:37:57.086099
539	CARNES Y DERIVADOS AVES	Choka carne cocida	164.00	24.47	4.62	6.15	0.00	63.66	1.10	57.00	156.00	9.30	9.00	0.10	0.70	3.52	0.00	2026-05-03 17:37:57.086099
540	CARNES Y DERIVADOS AVES	Choka carne frita	219.00	25.25	9.82	7.33	0.00	56.52	1.08	61.00	174.00	10.20	6.00	0.10	0.70	2.44	0.00	2026-05-03 17:37:57.086099
541	CARNES Y DERIVADOS AVES	Pato carne cocido	147.00	18.00	3.38	11.17	0.00	66.48	0.97	18.00	178.00	1.50	0.00	0.10	0.34	6.98	0.00	2026-05-03 17:37:57.086099
542	CARNES Y DERIVADOS AVES	Pato cocido y frito	156.00	18.62	4.60	9.93	0.00	65.68	1.17	18.00	176.00	1.40	0.00	0.10	0.31	6.66	0.00	2026-05-03 17:39:27.694845
543	CARNES Y DERIVADOS AVES	Perdiz carne cocida	145.00	21.60	0.87	12.75	0.00	64.00	0.78	28.00	75.00	3.20	3.00	0.06	0.40	4.04	0.00	2026-05-03 17:39:27.694845
544	CARNES Y DERIVADOS AVES	Pichón carne frita	242.00	20.34	12.59	11.85	0.00	53.89	1.33	66.00	271.00	8.20	0.00	0.15	2.23	4.24	0.00	2026-05-03 17:39:27.694845
545	CARNES Y DERIVADOS AVES	Pollo mollejas cocidas	149.00	23.72	4.89	2.60	0.00	68.06	0.73	57.00	78.00	7.80	1.00	0.06	0.28	2.42	0.00	2026-05-03 17:39:27.694845
546	CARNES Y DERIVADOS AVES	Pollo pechuga cocida	213.00	18.91	11.31	8.82	0.00	59.62	1.34	9.00	160.00	1.01	0.00	0.04	0.16	6.68	0.00	2026-05-03 17:39:27.694845
547	CARNES Y DERIVADOS AVES	Pollo pechuga frita	393.00	19.56	31.48	7.98	0.00	39.98	1.00	10.00	164.00	1.01	0.00	0.04	0.13	6.05	0.00	2026-05-03 17:39:27.694845
548	CARNES Y DERIVADOS AVES	Pollo pierna cocida	193.00	20.22	10.54	4.40	0.00	63.80	1.04	10.00	184.00	0.98	0.00	0.06	0.34	6.00	0.00	2026-05-03 17:39:27.694845
549	CARNES Y DERIVADOS AVES	Pollo pierna frita	218.00	20.72	12.39	6.93	0.00	59.90	1.06	10.00	182.00	0.96	0.00	0.06	0.24	6.82	0.00	2026-05-03 17:39:27.694845
550	CARNES Y DERIVADOS CONEJO	Cobayo carne cruda	145.00	21.40	5.23	3.17	0.00	70.02	1.60	24.00	278.20	2.11	0.00	0.12	0.45	3.35	0.00	2026-05-03 17:39:27.694845
551	CARNES Y DERIVADOS CONEJO	Conejo de crianza carne	154.00	20.60	7.56	0.99	0.00	71.60	1.23	22.40	122.10	2.22	0.00	0.41	16.00	7.58	0.00	2026-05-03 17:39:27.694845
567	CARNES Y DERIVADOS EMBUTIDOS	Embutido cervecero	416.00	16.81	38.43	0.74	0.00	42.02	2.00	48.00	182.00	4.20	0.00	0.04	0.24	7.81	0.00	2026-05-03 17:46:28.590689
568	CARNES Y DERIVADOS EMBUTIDOS	Embutido Cervelat	446.00	17.88	38.45	7.11	0.00	32.84	3.72	30.00	67.00	2.60	59.00	0.06	0.31	3.52	0.00	2026-05-03 17:46:28.590689
569	CARNES Y DERIVADOS EMBUTIDOS	Embutido Lyon	352.00	11.50	30.60	7.10	0.00	48.17	2.43	47.00	177.00	2.50	0.00	0.03	0.04	3.83	0.00	2026-05-03 17:46:28.590689
570	CARNES Y DERIVADOS EMBUTIDOS	Enrollado de cerdo (fiambre)	302.00	20.25	23.98	1.38	0.00	51.41	2.98	28.60	101.20	4.68	0.00	0.03	0.12	3.68	0.00	2026-05-03 17:46:28.590689
571	CARNES Y DERIVADOS EMBUTIDOS	Enrollado de cerdo casero	329.00	18.23	28.21	0.53	0.00	49.87	3.16	40.10	105.30	5.64	2.45	0.09	0.13	4.62	1.00	2026-05-03 17:46:28.590689
572	CARNES Y DERIVADOS EMBUTIDOS	Jamón	250.00	23.58	17.06	0.43	0.00	54.19	4.44	33.00	137.00	4.90	0.00	0.23	0.34	5.07	0.00	2026-05-03 17:46:28.590689
573	CARNES Y DERIVADOS EMBUTIDOS	Jamón ahumado	462.00	18.41	39.56	8.03	0.00	29.11	4.87	46.00	116.00	2.70	0.00	0.51	0.33	4.90	0.00	2026-05-03 17:46:28.590689
574	CARNES Y DERIVADOS EMBUTIDOS	Jamón cocido	243.00	23.50	12.85	8.34	0.00	52.79	2.52	18.00	107.00	2.40	0.00	0.17	0.23	6.07	0.00	2026-05-03 17:46:28.590689
575	CARNES Y DERIVADOS EMBUTIDOS	Jamón del diablo	550.00	15.97	63.30	1.61	0.00	25.33	3.79	6.00	85.00	4.50	0.00	0.04	0.16	2.80	0.00	2026-05-03 17:46:28.590689
576	CARNES Y DERIVADOS EMBUTIDOS	Llama Corned beef de	108.00	20.18	1.80	2.79	0.00	72.59	2.64	49.00	258.00	4.70	0.00	0.08	0.30	1.37	0.00	2026-05-03 17:46:28.590689
577	CARNES Y DERIVADOS EMBUTIDOS	Llama jamón de	121.00	20.20	3.80	1.39	0.00	71.16	3.45	39.20	156.00	2.68	0.00	0.00	0.00	0.00	0.00	2026-05-03 17:46:28.590689
578	CARNES Y DERIVADOS EMBUTIDOS	Llama salame de	187.00	17.56	9.26	8.23	0.00	62.48	2.47	35.00	242.00	4.70	21.00	0.06	0.35	1.26	0.00	2026-05-03 17:46:28.590689
579	CARNES Y DERIVADOS EMBUTIDOS	Lomito especial	221.00	20.94	15.14	0.30	0.00	58.74	6.80	60.00	102.00	3.30	182.00	0.32	0.13	5.77	0.00	2026-05-03 17:46:28.590689
580	CARNES Y DERIVADOS EMBUTIDOS	Morcilla cruda	384.00	17.63	34.60	0.64	0.00	45.60	1.53	40.30	30.20	16.98	15.30	0.00	0.00	0.00	0.00	2026-05-03 17:46:28.590689
581	CARNES Y DERIVADOS EMBUTIDOS	Morcilla con lengua	354.00	22.10	29.36	0.36	0.00	46.23	1.95	82.00	47.00	8.50	0.00	0.04	0.15	1.32	0.00	2026-05-03 17:46:28.590689
582	CARNES Y DERIVADOS EMBUTIDOS	Morcilla cocida	389.00	18.44	33.35	3.74	0.00	41.24	3.23	43.00	29.40	16.40	13.00	0.03	0.20	3.74	0.00	2026-05-03 17:46:28.590689
583	CARNES Y DERIVADOS EMBUTIDOS	Mortadela	277.00	16.22	20.22	7.61	0.00	52.05	3.92	23.20	325.60	3.50	0.00	0.09	0.19	1.73	0.00	2026-05-03 17:46:28.590689
584	CARNES Y DERIVADOS EMBUTIDOS	Mortadela con ajo	281.00	15.25	22.42	4.44	0.00	55.61	2.28	24.00	76.00	3.40	26.00	0.03	0.17	1.25	0.00	2026-05-03 17:46:28.590689
585	CARNES Y DERIVADOS EMBUTIDOS	Oveja salame de	173.00	22.60	6.97	4.91	0.00	62.19	3.33	48.00	140.00	5.30	0.00	0.06	0.34	1.54	0.00	2026-05-03 17:46:28.590689
586	CARNES Y DERIVADOS EMBUTIDOS	Pasta de higado	410.00	17.18	34.49	7.78	0.00	37.51	3.04	13.00	155.00	14.30	932.00	0.13	0.80	3.35	0.00	2026-05-03 17:46:28.590689
587	CARNES Y DERIVADOS EMBUTIDOS	Pasta de higado Berlinés	448.00	14.38	43.36	0.00	0.00	40.23	2.83	11.00	82.00	3.60	0.00	0.10	0.65	6.35	0.00	2026-05-03 17:46:28.590689
588	CARNES Y DERIVADOS EMBUTIDOS	Pastel al horno	290.00	15.56	24.50	1.75	0.00	56.15	2.04	54.00	176.00	2.50	0.00	0.14	0.18	3.52	0.00	2026-05-03 17:46:28.590689
589	CARNES Y DERIVADOS EMBUTIDOS	Pastel con pepinos	361.00	12.24	31.58	7.02	0.00	49.96	2.20	30.00	121.00	3.30	205.00	0.04	0.13	3.36	0.00	2026-05-03 17:46:28.590689
590	CARNES Y DERIVADOS EMBUTIDOS	Queso de chancho	270.00	15.86	20.58	5.43	0.00	55.93	2.20	49.70	62.00	2.97	0.00	0.06	0.16	3.43	0.00	2026-05-03 17:46:28.590689
591	CARNES Y DERIVADOS EMBUTIDOS	Salame	307.00	16.18	25.35	3.48	0.00	52.45	2.54	25.00	66.00	2.90	0.00	0.08	0.24	4.10	0.00	2026-05-03 17:46:28.590689
592	CARNES Y DERIVADOS EMBUTIDOS	Salchicha sin piel	277.00	12.56	20.13	11.41	0.00	53.66	2.24	43.00	96.00	4.40	26.00	0.03	0.12	2.20	0.00	2026-05-03 17:46:28.590689
552	CARNES Y DERIVADOS CONEJO	Conejo de castilla cocida	141.00	24.48	4.15	1.36	0.00	68.46	1.55	27.00	224.00	3.61	0.00	0.05	0.44	4.46	0.00	2026-05-03 17:40:47.38238
100	CEREALES Y DERIVADOS	Galleta rellenas con crema	456.00	12.24	18.43	60.23	1.80	5.80	2.30	253.50	219.19	4.60	10.20	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
101	CEREALES Y DERIVADOS	Galletas c/ amaranto	407.00	11.00	7.00	75.10	2.60	5.90	1.00	68.00	203.00	5.12	9.60	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
102	CEREALES Y DERIVADOS	Galleta salada de agua	421.00	12.02	9.04	72.84	62.00	4.90	1.20	42.10	119.24	0.00	0.00	0.00	0.00	1.73	0.00	2026-04-29 19:14:37.13015
103	CEREALES Y DERIVADOS	Galleta de chuño	394.00	14.78	10.39	60.40	0.88	4.66	1.67	890.00	163.00	3.80	0.00	0.06	0.20	1.81	0.00	2026-04-29 19:14:37.13015
104	CEREALES Y DERIVADOS	Galletas crocantes hostias	369.00	3.84	0.23	87.82	0.42	7.50	0.61	59.00	144.00	7.60	0.00	0.00	0.00	1.76	0.00	2026-04-29 19:14:37.13015
105	CEREALES Y DERIVADOS	Galletas waffers s/vainilla	483.00	7.51	20.64	66.69	0.20	480.00	1.36	102.10	75.60	1.80	9.90	116.00	0.50	1.90	0.00	2026-04-29 19:14:37.13015
106	CEREALES Y DERIVADOS	Galletas c/ cañahua salada	480.00	11.20	20.11	63.49	3.20	4.20	1.00	450.00	192.00	6.23	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
107	CEREALES Y DERIVADOS	Galletas c/cañahua y soya	479.00	15.00	2030.00	59.10	3.33	450.00	1.10	680.00	265.00	5.81	4.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
108	CEREALES Y DERIVADOS	Galletas sabor limon	449.00	730.00	13.90	73.70	1.02	430.00	0.90	12.00	89.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
109	CEREALES Y DERIVADOS	Galletas c/ quinua	459.00	9.33	16.67	67.92	245.00	490.00	1.18	102.20	365.40	5.21	6.90	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
110	CEREALES Y DERIVADOS	Galletas c/ soya	0.00	0.00	13.40	67.45	2.20	4.45	1.34	115.60	134.90	7.72	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
111	CEREALES Y DERIVADOS	Galletas Csoya y amaranto	456.00	13.00	16.00	65.00	2.61	3.00	1.00	79.00	168.00	5.63	10.70	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
112	CEREALES Y DERIVADOS	Galletas dulce c/cañahua y leche	471.00	12.03	18.00	6528.00	0.00	3.69	1.00	56.00	0.00	4.75	9.10	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
113	CEREALES Y DERIVADOS	Galletas dulces zoológico	455.00	10.52	12.89	74.13	0.48	1.44	1.02	51.00	163.00	3.70	23.00	0.00	0.00	1.76	0.00	2026-04-29 19:14:37.13015
114	CEREALES Y DERIVADOS	Galletas integral c/canela	419.00	12.00	8.00	0.00	4.65	4.20	1.00	56.00	291.00	0.00	13.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
115	CEREALES Y DERIVADOS	Galletas María	431.00	8.50	8.83	79.26	0.44	1.82	1.59	38.70	218.90	4.88	17.20	0.00	0.00	1.53	0.00	2026-04-29 19:14:37.13015
116	CEREALES Y DERIVADOS	Galletas saladas integral	434.00	0.00	0.00	70.86	4.45	3.90	1.74	84.40	157.20	0.00	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
117	CEREALES Y DERIVADOS	Galletas saladas craker	428.00	10.40	9.60	75.10	150.00	3.50	1.40	68.40	162.00	9.93	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
118	CEREALES Y DERIVADOS	Gelletas surtidas dulces	443.00	10.00	11.00	76.00	0.45	2.00	1.00	51.00	157.00	6.64	19.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
119	CEREALES Y DERIVADOS	Galletas caseras	446.00	9.70	13.50	71.31	0.39	2.43	1.06	79.90	185.00	6.60	23.10	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
120	CEREALES Y DERIVADOS	Galleton c/h de cañahua	418.00	0.00	8.20	72.10	0.00	3.60	0.00	79.00	238.00	2.92	19.60	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
121	CEREALES Y DERIVADOS	Galleton C/h. de quinua	416.00	13.20	8.01	72.77	2.90	3.90	2.12	68.00	243.00	5.07	18.90	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
122	CEREALES Y DERIVADOS	Galletas con chocolate	474.00	0.00	19.67	62.67	0.00	2.67	1.00	0.00	262.70	6.01	15.02	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
123	CEREALES Y DERIVADOS	Germen de maíz	409.00	13.33	10.86	64.39	4.62	8.80	2.62	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
124	CEREALES Y DERIVADOS	German de trigo	397.00	21.00	9.61	56.58	0.00	7.69	4.24	63.30	8.40	4.75	0.00	1.09	0.58	0.00	0.00	2026-04-29 19:14:37.13015
125	CEREALES Y DERIVADOS	Harinilla de trigo	363.00	10.56	2.12	75.54	2.90	9.09	2.69	51.80	5.60	4.68	0.35	0.25	0.07	0.00	0.00	2026-04-29 19:14:37.13015
126	CEREALES Y DERIVADOS	Harina de trigo fortificada	0.00	8.03	0.00	0.00	0.21	10.20	0.56	56.30	0.00	0.00	0.00	0.35	0.00	0.00	0.00	2026-04-29 19:14:37.13015
127	CEREALES Y DERIVADOS	Harina de maíz crudo	372.00	8.23	1.86	80.64	1.75	7.40	0.87	118.00	173.40	3.27	0.20	0.25	2.60	0.00	0.00	2026-04-29 19:14:37.13015
128	CEREALES Y DERIVADOS	Harina	382.00	8.90	2.08	0.00	1.03	6.07	0.00	54.50	290.00	3.15	74.90	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
129	CEREALES Y DERIVADOS	Harina de maíz morado	365.00	8.50	2.17	77.78	2.60	9.67	1.88	10.50	295.00	2.40	0.00	0.22	0.20	10.60	0.00	2026-04-29 19:14:37.13015
130	CEREALES Y DERIVADOS	Harina de maiz blanco/api	368.00	4.28	2.61	81.97	0.00	10.54	0.00	0.00	0.00	0.00	0.00	0.12	0.00	0.00	0.00	2026-04-29 19:14:37.13015
131	CEREALES Y DERIVADOS	Harina de maíz morado/api	364.00	3.06	2.18	82.93	1.08	10.85	0.98	11.20	140.00	2.60	0.00	0.08	0.20	1.87	3.00	2026-04-29 19:14:37.13015
132	CEREALES Y DERIVADOS	Harina de maiz, milme y leche	374.00	8.00	6.00	72.00	2.01	12.01	2.00	0.00	0.00	3.00	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
133	CEREALES Y DERIVADOS	Harina estrusada de maíz y quinua	377.00	15.50	5.97	65.39	2.49	10.80	2.34	50.38	241.10	7.55	60.60	0.04	0.07	0.73	0.00	2026-04-29 19:14:37.13015
134	CEREALES Y DERIVADOS	Harina de Quinua	384.00	10.90	0.00	73.23	2.85	9.03	0.00	110.20	0.00	0.00	0.00	0.28	0.00	0.00	0.00	2026-04-29 19:14:37.13015
135	CEREALES Y DERIVADOS	Harina de quinua dulce	386.00	10.26	0.00	74.82	2.34	10.08	1.69	97.00	314.00	5.40	0.00	0.24	0.20	0.94	0.00	2026-04-29 19:14:37.13015
136	CEREALES Y DERIVADOS	Harina de quinua dulce precocida	375.00	10.00	4.23	74.25	2.06	9.52	2.00	66.70	302.00	5.00	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
137	CEREALES Y DERIVADOS	Harina de quinua con cocoa	387.00	12.01	6.50	70.04	1.42	9.40	2.05	110.20	159.00	500.00	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
138	CEREALES Y DERIVADOS	Harina de quinua, soya y amaranto	409.00	15.63	8.50	67.43	2.92	10.32	1.88	164.10	208.70	5.77	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
139	CEREALES Y DERIVADOS	H.de quinua, maiz, wilcaparu c/canela	375.00	5.01	4.00	79.76	2.70	9.20	2.03	56.00	132.00	2.00	1.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
140	CEREALES Y DERIVADOS	Harina de trigo integral	371.00	11.27	2.89	74.91	4.88	9.35	1.58	28.90	271.20	3.60	0.00	1.57	0.33	4.89	0.00	2026-04-29 19:14:37.13015
141	CEREALES Y DERIVADOS	Harina de trigo preparada para pan	363.00	13.09	1.37	74.47	0.00	10.38	0.69	58.70	138.30	7.06	0.00	0.17	0.16	2.60	0.00	2026-04-29 19:14:37.13015
142	CEREALES Y DERIVADOS	Harina de maiz jankaquipa (lagua)	383.00	10.52	5.11	73.71	2.60	9.43	1.23	45.10	210.10	3.86	0.00	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
143	CEREALES Y DERIVADOS	Harina de trigo con 5% harina quinua	380.00	10.22	2.33	79.45	0.45	7.26	0.74	30.00	158.00	2.70	0.00	0.14	0.16	3.08	0.00	2026-04-29 19:14:37.13015
144	CEREALES Y DERIVADOS	Harina precocida de maiz amarillo	375.00	9.33	4.14	75.15	2.47	10.40	1.01	7.60	255.60	8.37	1.54	0.00	0.00	1.33	0.00	2026-04-29 19:14:37.13015
145	CEREALES Y DERIVADOS	Harina precocida de quinua c/cocoa	382.00	13.02	6.82	67.15	1.85	11.01	2.00	66.00	298.00	5.20	10.20	0.00	0.00	0.00	0.00	2026-04-29 19:14:37.13015
146	CEREALES Y DERIVADOS	Harina preparada para panqueque	376.00	11.32	3.40	75.00	0.01	5.52	4.50	256.50	434.00	4.18	15.00	0.15	0.10	0.10	0.00	2026-04-29 19:14:37.13015
147	CEREALES Y DERIVADOS	Harina tostada de cereales	412.00	10.80	6.67	77.16	3.50	4.30	1.07	172.30	179.30	8.16	0.00	0.00	0.00	1.50	0.00	2026-04-29 19:14:37.13015
148	CEREALES Y DERIVADOS	Harina precocida de cereal con leche	390.00	11.81	7.05	69.76	2.00	9.20	2.18	339.70	493.80	6.26	0.00	0.00	0.00	4.50	0.00	2026-04-29 19:14:37.13015
149	CEREALES Y DERIVADOS	Hojuelas dulces insufladas de cereal	381.00	11.48	0.30	83.06	2.60	4.50	0.66	138.60	157.30	4.92	1.50	0.00	0.00	1.50	0.00	2026-04-29 19:14:37.13015
150	CEREALES Y DERIVADOS	Hojuelas saladas insufladas de cereal	381.00	11.35	0.32	83.09	2.55	4.28	0.96	139.60	162.30	4.32	2.00	0.00	0.00	1.40	0.00	2026-04-29 23:57:00.382887
151	CEREALES Y DERIVADOS	Hojuelas de amaranto	375.00	12.68	6.80	65.82	5.86	13.00	2.00	245.00	465.20	5.70	0.00	0.01	0.01	1.01	0.00	2026-04-29 23:57:00.382887
152	CEREALES Y DERIVADOS	Hojuelas de cañahua	369.00	14.00	4.70	67.70	8.87	8.30	5.30	120.10	387.00	13.02	0.00	0.48	0.58	1.30	0.00	2026-04-29 23:57:00.382887
153	CEREALES Y DERIVADOS	Hojuelas de maíz	382.00	10.20	0.75	83.50	0.58	2.92	2.63	17.90	175.90	3.80	23.16	0.00	0.00	0.00	0.00	2026-04-29 23:57:00.382887
154	CEREALES Y DERIVADOS	Hojuelas de quinua	385.00	10.26	4.58	75.77	2.60	7.15	2.24	112.00	339.90	4.40	0.00	0.12	0.36	1.80	0.00	2026-04-29 23:57:00.382887
155	CEREALES Y DERIVADOS	Insuflado de amaranto	416.00	13.23	7.06	74.76	3.30	2.45	2.50	221.00	452.00	6.40	0.00	0.35	0.19	0.85	0.00	2026-04-29 23:57:00.382887
156	CEREALES Y DERIVADOS	Maisoy en hojuelas	399.00	18.12	4.70	70.93	2.05	4.57	1.68	111.00	259.00	7.90	218.00	0.12	0.20	1.00	0.00	2026-04-29 23:57:00.382887
157	CEREALES Y DERIVADOS	Mezcla harina de maíz y soya	368.00	13.42	2.90	72.11	0.95	9.27	2.30	54.60	207.70	4.56	8.90	0.00	0.00	0.00	0.00	2026-04-29 23:57:00.382887
158	CEREALES Y DERIVADOS	Mezcla hojuelas de millmi y leche	380.00	13.45	5.33	69.67	5.01	9.36	2.28	263.20	425.30	4.60	0.00	0.00	0.00	0.00	0.00	2026-04-29 23:57:00.382887
159	CEREALES Y DERIVADOS	Mezcla hojuelas de soya, quinua y chocolate	392.00	10.00	8.00	70.00	2.01	11.01	1.01	72.00	166.00	7.00	12.30	0.00	0.00	0.00	0.00	2026-04-29 23:57:00.382887
160	CEREALES Y DERIVADOS	Mezcla harina wilkaparu con azúcar	363.00	5.00	3.50	77.76	2.46	10.50	1.62	28.00	134.00	3.50	0.00	0.00	0.00	0.00	0.00	2026-04-29 23:58:59.289135
161	CEREALES Y DERIVADOS	Pan con germen de trigo	358.00	13.00	10.00	54.00	2.05	19.00	1.00	58.00	207.00	8.86	27.00	0.00	0.00	0.00	0.00	2026-04-29 23:58:59.289135
162	CEREALES Y DERIVADOS	Pan con harina de trigo y wilkaparu	359.00	10.69	9.97	56.68	2.40	20.05	1.12	62.90	150.60	4.82	0.00	0.00	0.00	0.00	0.00	2026-04-29 23:58:59.289135
163	CEREALES Y DERIVADOS	Pan con harina integral trigo y soya	352.00	12.00	8.00	58.00	2.00	19.00	1.00	35.00	159.00	7.01	13.00	0.00	0.00	0.00	0.00	2026-04-29 23:58:59.289135
164	CEREALES Y DERIVADOS	Pan con harina de trigo y cañahua	358.00	13.00	9.00	56.17	2.67	19.00	2.83	49.00	170.00	6.20	0.00	0.00	0.00	0.00	0.00	2026-04-29 23:58:59.289135
165	CEREALES Y DERIVADOS	Pan con harina de trigo y centeno	353.00	9.70	8.20	60.09	1.09	20.40	1.61	59.00	112.00	3.60	0.80	0.11	0.24	3.46	0.00	2026-04-29 23:58:59.289135
166	CEREALES Y DERIVADOS	Pan colisa	350.00	6.12	5.20	69.75	0.45	17.78	1.15	66.00	104.00	4.70	0.40	0.07	0.19	2.86	0.00	2026-04-29 23:58:59.289135
167	CEREALES Y DERIVADOS	Pan doblado	354.00	9.60	6.76	63.76	0.50	18.64	1.24	63.00	92.00	4.00	0.70	0.07	0.21	2.86	0.00	2026-04-29 23:58:59.289135
168	CEREALES Y DERIVADOS	Pan marraqueta	293.00	8.84	0.61	62.96	0.26	26.28	1.31	35.70	113.00	4.50	0.00	0.07	0.18	2.80	0.00	2026-04-29 23:58:59.289135
169	CEREALES Y DERIVADOS	Pan redondo	347.00	9.00	5.56	65.23	0.66	18.77	1.44	37.70	4.89	4.00	0.00	6.00	0.21	3.00	0.00	2026-04-29 23:58:59.289135
170	CEREALES Y DERIVADOS	Pan con harina de centeno y avena	338.00	14.00	5.20	54.80	3.09	21.00	1.00	70.00	172.20	4.01	0.00	0.00	0.00	0.00	0.00	2026-04-30 00:00:18.161814
171	CEREALES Y DERIVADOS	Pan con harina de quinua, soya y maíz	386.00	10.50	9.50	64.50	1.00	12.00	1.50	109.50	236.00	8.20	19.00	0.00	0.00	0.00	0.00	2026-04-30 00:00:18.161814
172	CEREALES Y DERIVADOS	Pan con harina de soya y trigo	341.00	11.92	6.69	58.21	1.64	22.90	432.86	132.86	63.30	6.90	5.30	0.00	0.00	0.00	0.00	2026-04-30 00:00:18.161814
173	CEREALES Y DERIVADOS	Pan con harina de trigo y amaranto	331.00	7.87	6.61	60.10	2.50	24.16	1.26	129.10	126.10	4.05	2.20	0.00	0.00	0.00	0.00	2026-04-30 00:00:18.161814
174	CEREALES Y DERIVADOS	Pan con harina de trigo y maíz	337.00	12.38	9.29	50.92	1.64	25.99	0.92	65.30	87.50	12.87	30.00	0.00	0.00	0.00	0.00	2026-04-30 00:00:18.161814
175	CEREALES Y DERIVADOS	Pan con harina de trigo, soya y maíz	321.00	8.00	6.50	57.50	1.62	2500.00	1.00	56.50	141.50	7.50	18.00	0.00	0.00	0.00	0.00	2026-04-30 00:00:18.161814
176	CEREALES Y DERIVADOS	Pan dulce con harina de trigo y cañahua	399.00	11.30	15.24	54.11	3.30	17.89	1.45	74.40	145.50	6.17	5.40	0.00	0.00	0.00	0.00	2026-04-30 00:00:18.161814
177	CEREALES Y DERIVADOS	Pan con harina de trigo y quinua	342.00	10.20	8.08	57.20	2.60	22.30	1.34	74.90	161.60	7.54	3.90	0.00	0.00	0.00	0.00	2026-04-30 00:00:18.161814
178	CEREALES Y DERIVADOS	Pan con harina de trigo y chocolate	340.00	14.00	8.00	53.00	1.20	21.00	2.00	379.01	221.00	4.20	10.20	0.00	0.00	0.00	0.00	2026-04-30 00:00:18.161814
179	CEREALES Y DERIVADOS	Pan dulce biscocho	335.00	4.77	5.24	67.17	0.41	2205.00	0.84	143.70	96.50	3.43	23.20	0.00	0.00	0.00	0.00	2026-04-30 00:00:18.161814
553	CARNES Y DERIVADOS EMBUTIDOS	Alpaca jamón	112.00	24.82	1.22	0.80	0.00	70.51	3.15	33.00	150.00	4.60	0.00	0.04	0.25	2.03	0.00	2026-05-03 17:40:47.38238
554	CARNES Y DERIVADOS EMBUTIDOS	Alpaca salame	148.00	17.75	5.45	7.04	0.00	66.54	3.22	51.00	133.00	4.10	0.00	0.04	0.24	1.60	0.00	2026-05-03 17:40:47.38238
555	CARNES Y DERIVADOS EMBUTIDOS	Chorizo Bock	465.00	11.31	46.25	0.98	0.00	38.95	2.51	57.00	236.00	3.20	0.00	0.08	0.18	3.40	0.00	2026-05-03 17:40:47.38238
183	CEREALES Y DERIVADOS	Pan blanco con leche	340.00	11.12	5.27	61.94	0.64	20.72	1.95	75.70	70.50	3.73	10.50	0.00	0.00	0.00	0.00	2026-04-30 00:06:00.929362
184	CEREALES Y DERIVADOS	Pan dulce con harina de trigo y quinua	363.00	10.36	8.21	61.93	2.40	1850.00	1.00	395.00	163.50	4.31	6.80	0.00	0.00	0.00	0.00	2026-04-30 00:06:00.929362
185	CEREALES Y DERIVADOS	Pan con harina de soya trigo	332.00	12.00	8.00	53.00	1.05	24.00	1.00	56.00	115.00	3.62	4.60	0.00	0.00	0.00	0.00	2026-04-30 00:06:00.929362
186	CEREALES Y DERIVADOS	Pan integral con fibra	328.00	10.20	3.80	63.34	7.50	2068.00	1.98	65.20	199.20	9.37	12.30	0.00	0.00	0.00	0.00	2026-04-30 00:06:00.929362
187	CEREALES Y DERIVADOS	Pan con harina integral de trigo y wilkaparu	348.00	7.00	8.00	62.00	2.60	19.00	1.00	12.00	283.00	5.47	0.00	0.00	0.00	0.00	0.00	2026-04-30 00:06:00.929362
188	CEREALES Y DERIVADOS	Pan con harina integral de trigo y cañahua	452.00	24.43	9.68	66.81	5.20	22.06	1.45	70.10	143.20	12.36	12.30	0.00	0.00	0.00	0.00	2026-04-30 00:06:00.929362
189	CEREALES Y DERIVADOS	Pan con harina integral de trigo y amaranto	349.00	14.51	9.22	51.89	2.02	22.58	1.70	84.80	188.40	14.27	9.50	0.00	0.00	0.00	0.00	2026-04-30 00:06:00.929362
190	CEREALES Y DERIVADOS	Pan con harina integral de trigo y quinua	352.00	16.00	8.02	53.95	2.75	20.02	2.01	38.00	274.00	13.02	6.40	0.00	0.00	0.00	0.00	2026-04-30 00:06:00.929362
191	CEREALES Y DERIVADOS	Pan con harina integral de trigo y soya	343.00	22.29	9.56	41.87	4.50	24.72	1.57	81.80	147.70	11.40	5.60	0.00	0.00	0.00	0.00	2026-04-30 00:06:00.929362
192	CEREALES Y DERIVADOS	Pan con harina integral de trigo	337.00	8.88	5.97	61.82	3.69	20.14	1.67	93.30	171.50	4.45	7.00	0.00	0.00	0.00	0.00	2026-04-30 00:06:00.929362
193	CEREALES Y DERIVADOS	Panetón navideño	357.00	9.03	10.18	57.41	1.53	22.07	0.98	53.50	97.60	247.00	38.90	0.00	0.00	0.00	0.00	2026-04-30 00:08:04.488064
194	CEREALES Y DERIVADOS	Pito de amaranto	418.00	13.53	7.60	73.99	4.20	2.88	2.00	2446.00	442.20	6.80	0.00	0.33	0.02	0.43	0.00	2026-04-30 00:08:04.488064
195	CEREALES Y DERIVADOS	Pito de avena	400.00	14.02	4.00	76.98	2.89	2.99	2.01	57.00	461.20	2.98	6.00	0.00	0.00	0.00	0.00	2026-04-30 00:08:04.488064
196	CEREALES Y DERIVADOS	Pito de cañahua	386.00	14.26	4.22	72.81	7.41	3.95	4.76	113.20	369.90	9.19	0.00	0.00	0.00	0.00	0.00	2026-04-30 00:08:04.488064
197	CEREALES Y DERIVADOS	Pito de cebada	392.00	9.02	1.60	85.30	3.20	3.57	1.74	40.20	332.10	5.33	0.00	0.00	0.00	0.00	0.00	2026-04-30 00:08:04.488064
198	CEREALES Y DERIVADOS	Pito de maíz wilkaparu	412.00	8.18	5.60	82.27	2.30	3.48	0.47	54.50	282.20	4.60	1.40	0.00	0.00	0.00	0.00	2026-04-30 00:08:04.488064
199	CEREALES Y DERIVADOS	Pito de quinua	400.00	12.53	4.24	77.82	1.53	3.41	2.00	70.00	307.90	5.87	0.00	0.00	0.00	0.00	0.00	2026-04-30 00:08:04.488064
200	CEREALES Y DERIVADOS	Pito de quinua negra silvestre	404.00	13.20	4.59	77.50	3.00	2.70	2.01	74.10	160.00	4.00	0.00	0.00	0.00	0.00	0.00	2026-04-30 00:08:04.488064
201	CEREALES Y DERIVADOS	Pito de trigo	393.00	12.82	2.30	80.35	2.45	2.73	1.80	32.70	431.00	2.26	0.00	0.00	0.00	0.00	0.00	2026-04-30 00:08:04.488064
202	CEREALES Y DERIVADOS	Quinua tostada molida	401.00	10.00	4.02	81.16	2.00	3.00	1.82	78.00	409.00	3.35	0.00	0.00	0.00	0.00	0.00	2026-04-30 00:08:04.488064
203	CEREALES Y DERIVADOS	Salvado de avena en polvo	399.00	8.00	3.00	85.00	15.00	2.00	2.00	45.00	220.00	5.00	2.00	0.00	0.00	0.00	0.00	2026-04-30 00:19:51.912488
204	CEREALES Y DERIVADOS	Salvado de arroz	402.00	12.31	14.83	54.93	9.65	9.30	8.63	49.00	443.00	7.62	2.70	0.00	0.00	0.00	0.00	2026-04-30 00:19:51.912488
205	CEREALES Y DERIVADOS	Sémola	376.00	11.34	1.89	78.36	3.47	7.29	1.12	32.40	114.50	3.82	0.00	0.15	0.09	1.50	0.00	2026-04-30 00:19:51.912488
206	CEREALES Y DERIVADOS	Trigo partido (Chaque)	347.00	10.50	2.00	71.80	2.90	10.80	2.00	60.00	250.00	1.60	0.00	0.33	0.26	1.95	0.00	2026-04-30 00:19:51.912488
207	CEREALES Y DERIVADOS	Trigo afrechillo	370.00	11.27	3.57	73.19	9.40	6.88	5.09	71.00	728.00	9.50	6.00	0.36	0.88	8.69	0.00	2026-04-30 00:19:51.912488
208	CEREALES Y DERIVADOS	Trigo machacado con soya	383.00	19.43	3.50	68.45	2.30	6.28	2.21	148.20	338.50	5.60	0.00	0.00	0.00	0.00	0.00	2026-04-30 00:19:51.912488
209	VEGETALES Y DERIVADOS	Verduras	31.00	1.93	0.35	5.01	0.00	31.59	1.12	72.00	34.00	3.30	473.00	0.04	0.24	0.68	28.00	2026-04-30 00:19:51.912488
210	VEGETALES Y DERIVADOS	Acelga hojas sin tallo	35.00	2.06	0.36	5.99	1.22	90.19	1.30	110.20	42.00	4.79	576.60	0.04	0.25	0.60	16.05	2026-04-30 00:19:51.912488
211	VEGETALES Y DERIVADOS	Achojcha	0.00	0.82	0.10	4.25	0.73	94.19	0.64	20.00	15.00	1.00	33.00	0.05	0.10	1.18	6.00	2026-04-30 00:19:51.912488
212	VEGETALES Y DERIVADOS	Achojcha cocida	13.00	0.68	0.09	2.27	0.70	96.40	0.56	13.00	15.60	0.80	15.00	0.05	0.04	1.02	3.00	2026-04-30 00:19:51.912488
213	VEGETALES Y DERIVADOS	Ají var. verde	51.00	1.75	0.18	10.53	2.87	86.81	0.73	27.00	51.00	4.50	64.00	0.07	0.22	1.75	95.00	2026-04-30 00:19:51.912488
214	VEGETALES Y DERIVADOS	Ají seco var. colorado	379.00	9.52	2.82	78.84	16.36	7.81	1.01	140.00	238.00	3.40	493.00	0.24	0.84	1.90	55.00	2026-04-30 00:19:51.912488
215	VEGETALES Y DERIVADOS	Ají seco var. amarillo	388.00	7.37	4.86	78.57	15.64	8.08	1.14	145.00	296.00	4.60	401.00	0.25	0.71	1.64	46.00	2026-04-30 00:19:51.912488
216	VEGETALES Y DERIVADOS	Ají var. chinchi	50.00	1.46	0.21	10.57	3.04	86.79	0.97	30.00	18.00	2.90	56.00	0.06	0.25	1.88	61.00	2026-04-30 00:19:51.912488
217	VEGETALES Y DERIVADOS	Alfalfa fresca	87.00	7.20	0.46	3.58	3.63	76.96	1.78	226.30	84.60	5.96	3412.20	0.02	0.69	0.73	143.20	2026-04-30 00:19:51.912488
218	VEGETALES Y DERIVADOS	Arveja fresca	74.00	6.44	0.37	11.23	2.24	81.20	0.76	29.00	94.00	2.30	309.00	0.22	0.19	1.01	22.00	2026-04-30 00:19:51.912488
219	VEGETALES Y DERIVADOS	Apio en hojas	122.00	1.01	0.22	3.87	2.25	93.54	1.36	55.20	47.60	0.98	420.30	0.08	0.13	0.91	8.20	2026-04-30 00:19:51.912488
220	VEGETALES Y DERIVADOS	Apio tallo	23.00	0.59	0.13	4.86	3.40	93.40	1.02	40.50	36.00	1.50	27.00	0.03	0.07	0.65	8.00	2026-04-30 00:19:51.912488
221	VEGETALES Y DERIVADOS	Berenjena	39.00	1.60	0.22	7.70	1.89	89.98	0.50	21.60	30.20	0.60	5.70	0.03	0.50	1.10	4.83	2026-04-30 00:19:51.912488
222	VEGETALES Y DERIVADOS	Berro	30.00	2.01	0.60	4.23	1.20	92.60	1.16	127.00	94.30	6.72	698.20	0.09	0.41	1.20	122.00	2026-04-30 00:19:51.912488
223	VEGETALES Y DERIVADOS	Brócoli	45.00	3.55	0.72	6.13	2.87	88.20	1.40	49.20	148.20	1.22	169.20	0.66	0.10	0.70	99.23	2026-04-30 00:19:51.912488
224	VEGETALES Y DERIVADOS	Calabacín (Lacayote)	28.00	1.20	0.30	5.01	0.60	93.10	0.40	26.30	27.00	0.69	49.30	0.04	0.03	0.60	15.60	2026-04-30 00:19:51.912488
225	VEGETALES Y DERIVADOS	Choclo var. blanco	114.00	4.10	0.00	21.57	1.20	72.30	0.82	8.90	115.30	0.92	8.60	0.12	0.09	1.06	6.23	2026-04-30 00:19:51.912488
226	VEGETALES Y DERIVADOS	Coliflor	43.00	2.60	0.30	7.55	1.15	88.70	0.85	32.50	59.80	0.89	9.20	0.13	0.11	0.70	74.30	2026-04-30 00:19:51.912488
227	VEGETALES Y DERIVADOS	Espinaca hoja cruda	38.00	1.99	0.20	7.02	0.98	88.90	1.89	78.50	48.90	4.70	786.20	0.60	0.18	0.80	42.60	2026-04-30 00:33:03.872246
228	VEGETALES Y DERIVADOS	Espinaca hoja cocida	20.00	2.46	0.53	1.44	0.96	94.22	1.35	57.80	39.70	3.51	535.20	0.42	0.11	0.45	5.95	2026-04-30 00:33:03.872246
229	VEGETALES Y DERIVADOS	Haba fresca sin cascarilla	99.00	11.38	0.46	12.23	0.92	74.48	1.45	29.00	187.00	3.20	6.10	0.23	0.36	0.94	25.00	2026-04-30 00:33:03.872246
230	VEGETALES Y DERIVADOS	Hierba buena	78.00	3.95	1.18	12.84	1.91	79.64	2.39	192.00	65.00	7.30	674.00	0.13	0.27	1.02	101.00	2026-04-30 00:33:03.872246
231	VEGETALES Y DERIVADOS	Hongo silvestre fresco	38.00	1.69	1.59	4.21	1.02	91.50	1.01	6.90	49.10	0.91	0.00	0.11	0.17	2.00	3.00	2026-04-30 00:33:03.872246
232	VEGETALES Y DERIVADOS	Hongo silvestre seco	377.00	16.75	2.21	72.45	2.45	6.74	1.85	47.30	113.00	1.68	0.00	0.51	0.28	0.72	0.10	2026-04-30 00:33:03.872246
233	VEGETALES Y DERIVADOS	Lechuga crespa	25.00	1.38	0.20	4.52	1.10	93.20	0.70	42.60	34.00	1.51	81.10	0.06	0.06	0.27	11.00	2026-04-30 00:33:03.872246
234	VEGETALES Y DERIVADOS	Lechuga repollada	26.00	1.15	0.19	4.86	2.03	92.80	1.00	42.60	25.60	1.62	80.40	0.06	0.05	0.31	10.00	2026-04-30 00:33:03.872246
235	VEGETALES Y DERIVADOS	Lechuga común	16.00	1.53	0.21	1.99	1.09	95.37	1.00	54.80	41.30	1.60	134.20	0.04	0.07	0.45	12.30	2026-04-30 00:33:03.872246
236	VEGETALES Y DERIVADOS	Lechuga romana	31.00	1.24	0.11	6.28	1.56	92.01	0.36	47.20	17.20	1.21	61.20	0.06	0.24	0.78	8.12	2026-04-30 00:33:03.872246
237	VEGETALES Y DERIVADOS	Pepino	18.00	0.85	0.20	3.13	0.67	95.40	0.42	17.20	24.80	0.70	0.00	0.04	0.04	0.62	14.00	2026-04-30 00:33:03.872246
238	VEGETALES Y DERIVADOS	Perejil	97.00	3.95	0.59	19.09	2.45	76.00	0.37	189.60	89.80	7.60	356.10	0.13	0.25	0.78	225.20	2026-04-30 00:33:03.872246
239	VEGETALES Y DERIVADOS	Pimentón var. Verde	37.00	1.25	0.20	7.46	1.39	90.72	0.37	21.00	29.00	1.10	54.00	0.07	0.20	1.12	55.00	2026-04-30 00:35:40.160097
240	VEGETALES Y DERIVADOS	Pimentón rojo	27.00	1.10	0.27	5.05	0.66	93.26	0.32	21.30	29.70	1.04	67.40	0.07	0.26	1.20	58.00	2026-04-30 00:35:40.160097
241	VEGETALES Y DERIVADOS	Puerro	89.00	1.56	0.14	20.29	1.76	77.19	0.82	65.00	65.00	2.20	13.00	0.06	0.24	3.10	23.00	2026-04-30 00:35:40.160097
242	VEGETALES Y DERIVADOS	Quilquiña	53.00	5.61	0.20	7.09	4.42	85.42	1.68	462.00	83.00	4.50	429.00	0.12	0.30	0.56	24.00	2026-04-30 00:35:40.160097
243	VEGETALES Y DERIVADOS	Repollo blanco	28.00	1.18	0.30	5.22	4.50	92.10	1.20	49.00	45.00	1.10	4.60	0.04	0.03	0.50	43.00	2026-04-30 00:35:40.160097
244	VEGETALES Y DERIVADOS	Tomate verde	24.00	1.32	0.22	4.20	0.57	92.80	0.46	17.50	42.30	0.62	42.30	0.07	0.03	1.52	18.90	2026-04-30 00:35:40.160097
245	VEGETALES Y DERIVADOS	Tomate ovalado maduro	26.00	0.94	0.38	4.68	0.90	93.58	0.46	15.00	26.00	1.10	89.00	0.06	0.08	0.55	16.00	2026-04-30 00:35:40.160097
246	VEGETALES Y DERIVADOS	Tomate redondo maduro	23.00	1.01	0.30	4.18	0.81	93.90	0.61	15.00	28.00	1.00	86.00	0.06	0.07	0.56	20.00	2026-04-30 00:35:40.160097
247	VEGETALES Y DERIVADOS	Ulupica	90.00	4.69	0.60	16.52	5.36	77.07	1.12	28.00	26.00	2.90	90.00	0.07	0.34	2.00	46.00	2026-04-30 00:35:40.160097
248	VEGETALES Y DERIVADOS	Vainitas	46.00	2.03	0.28	8.88	3.80	88.40	0.41	78.00	46.00	1.60	28.40	0.09	0.30	1.02	10.50	2026-04-30 00:35:40.160097
249	VEGETALES Y DERIVADOS	Verdolaga	32.00	2.81	0.43	4.31	3.50	91.05	1.40	98.20	389.00	1.80	289.00	0.02	0.11	0.62	13.90	2026-04-30 00:35:40.160097
250	VEGETALES Y DERIVADOS	Zapallito	23.00	0.98	0.25	4.12	0.90	93.01	0.64	26.70	35.00	0.94	110.20	0.12	0.38	0.60	26.00	2026-04-30 00:35:40.160097
251	VEGETALES Y DERIVADOS	Zapallo maduro	37.00	1.12	0.30	7.35	1.28	90.40	0.83	29.60	33.50	0.70	189.60	0.25	0.42	0.50	8.90	2026-04-30 00:35:40.160097
252	VEGETALES Y DERIVADOS	Zapallo maduro (Joco)	59.00	2.67	0.18	11.67	0.99	84.79	0.69	38.20	36.20	1.20	580.40	0.56	0.09	0.62	8.00	2026-04-30 00:35:40.160097
253	RAICES Y TUBERCULOS	Ajo	158.00	4.80	0.47	33.52	0.89	59.70	1.50	36.80	155.00	1.50	0.00	0.23	0.18	0.39	10.22	2026-05-03 15:47:39.49807
254	RAICES Y TUBERCULOS	Ajo pasta	140.00	4.52	0.42	29.55	0.92	63.84	1.67	20.80	164.00	1.50	0.00	0.22	0.17	0.36	10.36	2026-05-03 15:47:39.49807
255	RAICES Y TUBERCULOS	Camote (batata) amarilla	123.00	1.66	0.33	28.29	0.94	68.22	1.50	33.40	65.70	0.85	280.00	0.09	0.04	1.30	19.30	2026-05-03 15:47:39.49807
256	RAICES Y TUBERCULOS	Camote (batata) blanco	101.00	1.57	0.22	23.06	1.00	74.52	0.63	18.50	37.00	1.00	68.10	0.09	0.03	0.60	23.00	2026-05-03 15:47:39.49807
257	RAICES Y TUBERCULOS	Cebolla blanca cabeza	46.00	1.52	0.22	9.54	0.97	87.85	0.87	45.60	42.50	1.02	5.30	0.05	0.38	0.03	13.51	2026-05-03 15:47:39.49807
258	RAICES Y TUBERCULOS	Cebolla morada cabeza	40.00	0.96	0.21	8.49	0.48	90.02	0.32	29.00	35.00	0.60	8.00	0.04	0.07	0.40	5.00	2026-05-03 15:47:39.49807
259	RAICES Y TUBERCULOS	Cebolla hojas	27.00	1.64	0.10	4.79	1.07	92.92	0.55	44.00	38.00	0.12	168.00	0.06	0.30	0.60	65.00	2026-05-03 15:47:39.49807
260	RAICES Y TUBERCULOS	Cebolla tallos	31.00	1.31	0.12	6.29	1.30	91.82	0.46	27.80	33.20	0.45	0.00	0.05	0.06	0.45	14.30	2026-05-03 15:47:39.49807
261	RAICES Y TUBERCULOS	Cebolla puerro	64.00	1.59	0.23	13.98	1.32	83.41	0.79	54.70	52.40	1.29	12.10	0.08	0.07	0.61	15.69	2026-05-03 15:47:39.49807
262	RAICES Y TUBERCULOS	Llullucha alga de rio	358.00	25.38	0.75	62.45	9.80	6.31	5.11	107.50	258.00	19.60	10.00	0.00	0.00	0.00	0.00	2026-05-03 15:47:39.49807
263	RAICES Y TUBERCULOS	Maca (tubérculo)	348.00	13.65	1.55	69.78	8.41	11.40	3.52	245.10	193.00	15.66	10.00	0.21	0.33	0.00	2.85	2026-05-03 15:48:59.539954
264	RAICES Y TUBERCULOS	Maca extracto de	45.00	2.78	0.00	8.50	0.00	88.41	0.31	51.20	16.60	0.25	0.00	0.00	0.00	0.00	0.96	2026-05-03 15:48:59.539954
265	RAICES Y TUBERCULOS	Maca deshidratada	366.00	15.60	1.99	71.36	8.62	6.29	4.76	256.30	192.00	18.62	0.00	0.31	0.69	0.00	5.23	2026-05-03 15:48:59.539954
266	RAICES Y TUBERCULOS	Maca harina precocida	367.00	10.45	1.66	77.51	4.22	5.95	4.43	223.20	185.20	18.99	0.00	0.00	0.00	0.00	4.36	2026-05-03 15:48:59.539954
267	RAICES Y TUBERCULOS	Maca hojas deshidratadas	372.00	12.68	1.01	78.09	6.59	4.66	3.56	133.60	260.30	26.23	15.06	0.00	0.00	0.00	3.56	2026-05-03 15:48:59.539954
268	RAICES Y TUBERCULOS	Nabo	27.00	1.59	0.12	4.97	0.85	92.51	0.81	21.30	39.80	2.89	0.00	0.04	0.05	0.69	25.13	2026-05-03 15:48:59.539954
269	RAICES Y TUBERCULOS	Oca	63.00	1.60	0.59	12.70	0.94	83.90	1.21	28.90	37.80	1.26	1.20	0.06	0.15	0.42	36.80	2026-05-03 15:48:59.539954
270	RAICES Y TUBERCULOS	Oca deshidratada (Caya)	332.00	4.62	1.09	75.88	3.65	14.91	3.50	54.60	173.20	8.98	0.00	0.05	0.08	0.79	1.65	2026-05-03 15:48:59.539954
271	RAICES Y TUBERCULOS	Papa harina var. Chiarimilla	362.00	5.65	0.28	84.28	1.12	7.07	2.72	17.00	25.00	2.30	0.00	0.18	0.10	1.03	20.00	2026-05-03 15:48:59.539954
272	RAICES Y TUBERCULOS	Papa Luki con cáscara	120.00	2.74	1.04	24.81	0.86	71.22	1.23	31.30	49.70	1.65	0.00	0.10	0.06	1.09	19.20	2026-05-03 15:48:59.539954
273	RAICES Y TUBERCULOS	Papa Luki sin cáscara	112.00	2.52	1.01	23.16	0.51	72.36	0.95	35.30	43.30	1.39	0.00	0.98	0.03	1.08	15.26	2026-05-03 15:50:36.651677
274	RAICES Y TUBERCULOS	Papa Sani Ymilla	78.00	2.43	0.11	16.75	0.25	79.86	0.85	7.30	30.50	1.23	0.00	0.08	0.06	1.09	10.55	2026-05-03 15:50:36.651677
275	RAICES Y TUBERCULOS	Papa sin cáscara var. Totorena	63.00	2.42	0.10	13.06	0.46	83.46	0.96	7.00	40.00	1.40	0.00	0.08	0.11	1.25	11.00	2026-05-03 15:50:36.651677
276	RAICES Y TUBERCULOS	Papa sin cáscara var. Alfa	94.00	2.78	0.12	20.39	0.52	75.90	0.81	8.00	54.00	1.00	0.00	0.08	0.10	1.47	21.00	2026-05-03 15:50:36.651677
277	RAICES Y TUBERCULOS	Papa sin cáscara var. Gineke	97.00	2.71	0.12	21.23	0.48	75.32	0.82	8.00	47.00	1.10	0.00	0.07	0.07	1.08	18.00	2026-05-03 15:50:36.651677
278	RAICES Y TUBERCULOS	Papa sin cáscara var. Rodosa	112.00	2.08	0.10	25.60	0.40	71.54	0.68	9.00	48.00	1.00	0.00	0.07	0.07	1.44	19.00	2026-05-03 15:50:36.651677
279	RAICES Y TUBERCULOS	Papa sin cáscara var. Runa	68.00	1.48	0.10	15.32	0.33	82.48	0.62	8.00	37.00	1.00	0.00	0.10	0.09	1.62	12.00	2026-05-03 15:50:36.651677
280	RAICES Y TUBERCULOS	Papa sin cáscara var. Yani imilla	125.00	2.14	0.10	28.91	0.40	68.13	0.72	4.00	40.00	1.50	0.00	0.09	0.06	1.35	14.00	2026-05-03 15:50:36.651677
281	RAICES Y TUBERCULOS	Papa deshidratada (chuño)	349.00	5.62	0.32	80.83	1.85	10.80	2.43	45.60	198.70	0.99	0.00	0.10	0.09	3.45	0.00	2026-05-03 15:50:36.651677
282	RAICES Y TUBERCULOS	Papa deshidratada (tunta)	354.00	3.21	0.23	84.80	3.85	9.75	2.01	77.20	61.20	3.98	0.00	0.03	0.10	2.99	0.00	2026-05-03 15:50:36.651677
283	RAICES Y TUBERCULOS	Papalisa (Ulluco)	79.00	1.36	0.11	18.06	0.39	79.68	0.79	4.60	27.40	1.55	5.00	0.04	0.06	2.85	12.36	2026-05-03 15:51:42.260482
284	RAICES Y TUBERCULOS	Rábano var. Rojo	25.00	0.96	0.12	5.09	0.90	93.36	0.67	34.00	32.00	0.86	0.00	0.03	0.04	0.56	29.56	2026-05-03 15:51:42.260482
285	RAICES Y TUBERCULOS	Rábano var. Blanco	26.00	0.90	0.11	5.35	0.98	92.89	0.75	29.80	28.40	0.72	0.00	0.03	0.06	0.62	36.90	2026-05-03 15:51:42.260482
286	RAICES Y TUBERCULOS	Rabanito	29.00	1.06	0.11	5.89	0.91	92.04	0.90	38.00	33.50	2.00	0.00	0.03	0.05	0.46	4.00	2026-05-03 15:51:42.260482
287	RAICES Y TUBERCULOS	Rábano hojas de	30.00	2.44	0.28	4.36	0.92	91.20	1.72	149.00	38.00	2.48	679.00	0.07	0.24	0.54	64.00	2026-05-03 15:51:42.260482
288	RAICES Y TUBERCULOS	Racacha	110.00	1.18	0.19	25.82	0.76	71.86	0.95	37.00	43.00	1.20	45.00	0.06	0.12	0.46	18.00	2026-05-03 15:51:42.260482
289	RAICES Y TUBERCULOS	Remolacha con cáscara	65.00	2.40	0.20	13.41	1.07	83.10	0.89	18.60	39.50	1.65	0.00	0.03	0.05	0.72	8.94	2026-05-03 15:51:42.260482
290	RAICES Y TUBERCULOS	Remolacha cocida	62.00	1.75	0.12	13.60	1.06	83.65	0.88	15.70	36.50	1.12	0.00	0.03	0.04	0.46	8.45	2026-05-03 15:51:42.260482
291	RAICES Y TUBERCULOS	Remolacha cruda sin cáscara	62.00	2.34	0.10	13.04	0.84	83.62	0.90	17.70	29.00	1.56	0.00	0.02	0.06	0.71	8.87	2026-05-03 15:51:42.260482
292	RAICES Y TUBERCULOS	Yuca almidón de	366.00	2.49	0.82	87.14	0.00	9.34	0.21	110.40	106.20	0.94	0.00	0.00	0.00	0.00	0.00	2026-05-03 15:51:42.260482
293	RAICES Y TUBERCULOS	Yuca cruda	145.00	1.23	0.42	34.05	1.22	66.45	0.85	45.20	39.70	1.36	0.00	0.05	0.03	0.07	20.22	2026-05-03 15:55:18.403485
294	RAICES Y TUBERCULOS	Yuca raspada	299.00	2.12	0.60	71.33	2.10	24.76	1.19	94.50	109.70	0.92	0.00	0.06	0.15	0.80	10.40	2026-05-03 15:55:18.403485
295	RAICES Y TUBERCULOS	Zanahoria cruda con cáscara	41.00	1.20	0.25	8.42	1.13	89.48	0.65	32.00	33.00	0.90	9999.99	0.04	0.06	0.98	4.75	2026-05-03 15:55:18.403485
296	RAICES Y TUBERCULOS	Zanahoria cruda sin cáscara	45.00	1.19	0.22	9.58	0.76	88.32	0.69	35.30	30.20	0.62	2800.20	0.59	0.05	0.59	4.66	2026-05-03 15:55:18.403485
297	RAICES Y TUBERCULOS	Zanahoria cocida	31.00	1.12	0.20	6.23	2.46	92.10	2.12	33.60	29.80	0.60	3156.20	0.18	0.66	0.42	1.06	2026-05-03 15:55:18.403485
298	FRUTAS Y DERIVADOS	Almendra	637.00	21.40	52.43	19.77	0.50	3.42	2.98	394.00	517.00	2.20	0.20	0.68	0.25	0.68	0.00	2026-05-03 15:55:18.403485
299	FRUTAS Y DERIVADOS	Ajipa	136.00	2.06	0.31	31.35	2.39	65.82	0.46	33.00	30.00	0.70	0.00	0.04	0.07	0.73	8.00	2026-05-03 15:55:18.403485
300	FRUTAS Y DERIVADOS	Aricoma	38.00	0.34	0.10	9.01	0.43	90.27	0.28	14.00	11.00	0.50	0.00	0.03	0.04	1.23	3.00	2026-05-03 15:55:18.403485
301	FRUTAS Y DERIVADOS	Castaña	738.00	16.43	72.60	4.81	0.00	2.23	3.93	173.80	696.90	3.61	0.00	0.25	0.10	3.50	0.00	2026-05-03 15:55:18.403485
302	FRUTAS Y DERIVADOS	Chirimoya	120.00	1.56	0.22	27.93	2.04	68.91	1.38	26.70	39.90	0.57	0.20	0.87	0.14	1.13	3.80	2026-05-03 15:55:18.403485
303	FRUTAS Y DERIVADOS	Ciruelo amarillo	75.00	0.45	0.23	17.75	0.43	81.23	0.34	16.70	27.20	0.22	35.60	0.03	0.15	0.35	18.36	2026-05-03 15:59:57.485012
304	FRUTAS Y DERIVADOS	Ciruela roja	56.00	0.49	0.20	13.01	0.44	85.92	0.38	12.00	27.00	0.40	15.00	0.04	0.15	0.43	11.00	2026-05-03 15:59:57.485012
305	FRUTAS Y DERIVADOS	Coco Enano	278.00	3.10	29.33	0.32	13.49	65.95	1.30	38.20	88.40	3.10	0.00	0.11	0.02	0.70	2.40	2026-05-03 15:59:57.485012
306	FRUTAS Y DERIVADOS	Coco fresco	239.00	1.78	12.39	30.18	12.37	54.92	0.73	46.00	76.00	2.70	3.00	0.02	0.05	0.26	0.00	2026-05-03 15:59:57.485012
307	FRUTAS Y DERIVADOS	Damasco	49.00	1.02	0.26	10.57	0.86	87.40	0.75	16.90	28.90	0.43	470.20	0.06	0.52	0.51	10.98	2026-05-03 15:59:57.485012
308	FRUTAS Y DERIVADOS	Durazno Var. Amarillo	76.00	0.79	0.19	17.86	0.66	80.76	0.40	10.90	52.30	0.65	9.00	0.04	0.07	0.51	21.62	2026-05-03 15:59:57.485012
309	FRUTAS Y DERIVADOS	Durazno Var. Blanco	83.00	0.73	0.14	19.70	0.90	78.80	0.63	12.00	48.90	0.69	3.00	0.04	0.08	0.47	23.22	2026-05-03 15:59:57.485012
310	FRUTAS Y DERIVADOS	Durazno seco despepitado	367.00	3.75	0.34	87.19	0.87	5.91	2.81	38.00	123.00	2.70	36.00	0.04	0.03	0.52	1.00	2026-05-03 15:59:57.485012
311	FRUTAS Y DERIVADOS	Frutilla	40.00	0.82	0.42	8.22	1.02	90.22	0.32	29.30	25.40	1.22	0.00	0.03	0.06	0.04	85.20	2026-05-03 15:59:57.485012
312	FRUTAS Y DERIVADOS	Guayaba	75.00	1.10	0.60	16.40	5.50	81.20	0.70	23.20	27.00	0.76	15.00	0.04	0.04	1.46	145.00	2026-05-03 15:59:57.485012
313	FRUTAS Y DERIVADOS	Granada	79.00	0.98	0.36	18.01	2.44	80.23	0.43	11.20	32.10	0.44	0.00	0.07	0.40	0.92	10.44	2026-05-03 16:03:25.475753
314	FRUTAS Y DERIVADOS	Granadilla	102.00	2.20	0.22	22.85	3.96	73.70	1.03	11.00	66.00	0.93	7.00	0.00	0.10	1.95	17.22	2026-05-03 16:03:25.475753
315	FRUTAS Y DERIVADOS	Higo	73.00	1.12	0.22	16.63	1.98	81.22	0.71	52.20	17.20	0.53	22.50	0.03	0.04	0.42	20.22	2026-05-03 16:03:25.475753
316	FRUTAS Y DERIVADOS	Higo seco	331.00	4.22	0.63	77.02	7.20	15.22	2.91	201.20	87.00	9.56	24.20	0.05	0.08	1.35	2.01	2026-05-03 16:03:25.475753
317	FRUTAS Y DERIVADOS	Lima var. Boton	51.00	0.84	0.49	10.76	0.88	87.61	0.30	24.00	21.00	0.40	10.00	0.03	0.04	1.16	21.00	2026-05-03 16:03:25.475753
318	FRUTAS Y DERIVADOS	Lima var. Persia	50.00	0.75	0.50	10.63	0.95	87.76	0.36	22.00	18.00	0.40	3.00	0.02	0.04	0.70	36.00	2026-05-03 16:03:25.475753
319	FRUTAS Y DERIVADOS	Lima var. Yungas	44.00	0.41	0.51	9.34	0.82	89.40	0.34	21.00	16.00	0.60	3.00	0.02	0.06	0.70	41.00	2026-05-03 16:03:25.475753
320	FRUTAS Y DERIVADOS	Lima limón con membrana	41.00	0.50	0.41	8.71	1.00	90.20	0.18	36.40	24.10	0.62	4.20	0.06	0.03	0.12	49.20	2026-05-03 16:03:25.475753
321	FRUTAS Y DERIVADOS	Limón var. Común	65.00	0.81	0.28	14.74	1.02	83.81	0.36	46.00	25.00	0.70	24.00	0.02	0.04	1.25	48.00	2026-05-03 16:03:25.475753
322	FRUTAS Y DERIVADOS	Limón var. Rang- Pur	40.00	0.60	0.38	8.76	0.34	90.08	0.28	23.00	22.00	0.60	84.00	0.03	0.04	0.44	12.00	2026-05-03 16:03:25.475753
323	FRUTAS Y DERIVADOS	Limón var. Rugoso	43.00	0.63	0.35	9.43	0.54	89.20	0.39	30.00	24.00	0.50	10.00	0.04	0.06	0.58	40.00	2026-05-03 16:04:35.387258
324	FRUTAS Y DERIVADOS	Limón var. Sutil de Persia	45.00	0.65	0.30	9.94	0.78	88.78	0.33	34.00	27.00	0.50	75.00	0.04	0.06	1.30	28.00	2026-05-03 16:04:35.387258
325	FRUTAS Y DERIVADOS	Limón var. Vila Franca	44.00	0.52	0.30	9.73	0.54	89.09	0.36	23.00	29.00	0.40	9.00	0.03	0.04	1.94	35.00	2026-05-03 16:04:35.387258
326	FRUTAS Y DERIVADOS	Limón Sidra	33.00	0.62	0.20	7.29	0.33	91.50	0.39	30.00	24.00	0.50	10.00	0.03	0.03	0.97	30.00	2026-05-03 16:04:35.387258
327	FRUTAS Y DERIVADOS	Limón var. Gallego	39.00	0.75	0.42	8.16	0.43	90.31	0.36	21.00	24.00	0.70	13.00	0.02	0.04	0.47	35.00	2026-05-03 16:04:35.387258
328	FRUTAS Y DERIVADOS	Luima	90.00	0.48	0.22	21.44	2.28	77.16	0.70	8.00	33.00	0.60	12.00	0.04	0.03	0.38	12.00	2026-05-03 16:04:35.387258
329	FRUTAS Y DERIVADOS	Mandarina var. Owari satsuma	92.00	0.85	0.41	21.23	0.72	77.07	0.44	35.00	30.00	0.80	103.00	0.08	0.08	1.10	59.00	2026-05-03 16:04:35.387258
330	FRUTAS Y DERIVADOS	Mandarina var. Scarlet	63.00	0.85	0.21	14.35	0.47	84.18	0.41	22.00	20.00	0.40	195.00	0.04	0.06	2.01	23.00	2026-05-03 16:04:35.387258
331	FRUTAS Y DERIVADOS	Manga var. Comun	61.00	0.68	0.30	13.95	0.65	84.75	0.37	29.30	18.20	0.32	60.30	0.07	0.03	0.40	44.70	2026-05-03 16:04:35.387258
332	FRUTAS Y DERIVADOS	Mango	181.00	0.40	0.23	44.29	0.73	54.65	0.43	10.90	13.60	0.70	521.30	0.04	0.05	0.50	43.26	2026-05-03 16:04:35.387258
333	FRUTAS Y DERIVADOS	Manzana con cáscara	74.00	0.28	0.20	17.77	1.26	81.40	0.35	9.00	13.00	0.80	7.00	0.04	0.04	0.31	8.00	2026-05-03 16:05:27.61033
334	FRUTAS Y DERIVADOS	Manzana sin cáscara	70.00	0.30	0.21	16.61	0.95	82.61	0.27	8.00	12.00	1.00	0.00	0.04	0.04	0.31	2.00	2026-05-03 16:05:27.61033
335	FRUTAS Y DERIVADOS	Manzana deshidratada	379.00	2.67	1.32	89.15	4.90	5.41	1.45	60.00	75.30	3.44	0.00	0.05	0.16	0.29	19.00	2026-05-03 16:05:27.61033
336	FRUTAS Y DERIVADOS	Melón	30.00	0.65	0.12	6.68	0.39	92.10	0.45	20.20	21.00	0.89	101.20	0.04	0.03	0.61	26.30	2026-05-03 16:05:27.61033
337	FRUTAS Y DERIVADOS	Membrillo var. Común	77.00	0.43	0.19	18.37	1.54	80.49	0.52	8.00	32.00	0.60	7.00	0.04	0.04	0.38	11.00	2026-05-03 16:05:27.61033
338	FRUTAS Y DERIVADOS	Naranja var. Agria	49.00	0.81	0.20	11.12	0.82	87.66	0.41	36.00	26.00	0.70	4.00	0.04	0.12	0.52	57.00	2026-05-03 16:05:27.61033
339	FRUTAS Y DERIVADOS	Naranja var. Agridulce	54.00	0.47	0.23	12.49	0.62	86.45	0.36	37.00	22.30	0.35	31.00	0.04	0.03	0.32	62.21	2026-05-03 16:05:27.61033
340	FRUTAS Y DERIVADOS	Naranja var. Criolla	58.00	0.48	0.19	13.66	0.42	85.26	0.41	32.30	21.60	0.45	35.10	0.05	0.04	0.30	56.00	2026-05-03 16:05:27.61033
341	FRUTAS Y DERIVADOS	Naranja var. Pera bahía	63.00	0.38	0.21	14.82	0.42	84.23	0.36	29.60	23.10	0.55	28.40	0.04	0.05	0.43	57.90	2026-05-03 16:05:27.61033
342	FRUTAS Y DERIVADOS	Naranja var. Valencia	64.00	0.42	0.23	15.09	0.51	83.90	0.35	26.90	24.30	0.40	26.90	0.04	0.06	0.48	58.23	2026-05-03 16:05:27.61033
343	FRUTAS Y DERIVADOS	Naranja var. Washington	55.00	0.61	0.22	12.76	0.51	86.40	0.36	29.30	23.20	0.41	27.00	0.05	0.05	42.00	54.23	2026-05-03 16:06:33.21257
344	FRUTAS Y DERIVADOS	Naranja dulce	58.00	0.60	0.20	13.46	0.59	85.40	0.37	38.90	21.00	0.22	36.40	0.02	0.01	0.42	57.30	2026-05-03 16:06:33.21257
345	FRUTAS Y DERIVADOS	Naranja var. Thompson	59.00	0.81	0.20	13.45	0.40	85.03	0.51	27.60	28.00	0.70	19.00	0.06	0.04	0.42	48.00	2026-05-03 16:06:33.21257
346	FRUTAS Y DERIVADOS	Níspero	104.00	0.50	1.10	23.00	1.60	76.00	0.40	24.00	14.30	1.00	87.60	0.02	0.06	0.40	13.20	2026-05-03 16:06:33.21257
347	FRUTAS Y DERIVADOS	Nuez	635.00	13.80	51.76	28.55	2.98	4.05	1.84	91.00	370.00	4.30	10.00	0.24	0.52	3.10	3.00	2026-05-03 16:06:33.21257
348	FRUTAS Y DERIVADOS	Pacay	69.00	0.86	0.20	15.88	0.90	82.70	0.36	6.00	13.00	0.60	0.00	0.05	0.06	0.84	17.00	2026-05-03 16:06:33.21257
349	FRUTAS Y DERIVADOS	Palta var. Pequeña	145.00	1.50	12.30	7.00	1.14	78.00	1.20	19.00	46.00	0.90	14.00	0.05	0.07	0.84	13.00	2026-05-03 16:06:33.21257
350	FRUTAS Y DERIVADOS	Palta var. Grande	155.00	1.62	13.40	6.98	1.10	76.70	1.30	9.00	72.00	1.10	16.00	0.04	0.13	0.41	18.00	2026-05-03 16:06:33.21257
351	FRUTAS Y DERIVADOS	Palta var. Mediana	146.00	1.60	11.90	8.10	1.45	77.30	1.10	20.00	54.00	1.20	23.00	0.07	0.15	1.20	16.00	2026-05-03 16:06:33.21257
352	FRUTAS Y DERIVADOS	Papaya var. Amarilla	54.00	0.48	0.10	12.82	0.70	85.86	0.74	24.00	21.00	0.60	86.00	0.03	0.04	0.30	56.00	2026-05-03 16:06:33.21257
353	FRUTAS Y DERIVADOS	Papaya var. Rosada	47.00	0.46	0.10	10.99	0.64	87.93	0.52	22.00	15.00	0.40	95.00	0.03	0.04	0.34	44.00	2026-05-03 16:27:21.819955
354	FRUTAS Y DERIVADOS	Pera	72.00	0.33	0.20	17.11	1.44	82.08	0.28	10.00	25.00	0.60	0.00	0.03	0.05	0.27	7.00	2026-05-03 16:27:21.819955
355	FRUTAS Y DERIVADOS	Peramota	81.00	0.35	0.20	19.49	2.74	79.64	0.32	27.00	27.00	0.70	0.00	0.04	0.05	0.31	5.00	2026-05-03 16:27:21.819955
356	FRUTAS Y DERIVADOS	Pera deshidratada	376.00	3.17	0.40	89.97	9.00	4.88	1.58	44.00	87.36	4.74	2.23	0.07	0.12	0.20	0.00	2026-05-03 16:27:21.819955
357	FRUTAS Y DERIVADOS	Piña	48.00	0.62	0.17	11.10	0.42	87.86	0.25	18.00	13.00	0.50	11.00	0.07	0.05	0.28	10.00	2026-05-03 16:27:21.819955
358	FRUTAS Y DERIVADOS	Plátano criollo	111.00	1.85	0.49	24.73	0.46	72.07	0.85	10.15	37.95	0.98	29.54	0.05	0.11	0.85	9.81	2026-05-03 16:27:21.819955
359	FRUTAS Y DERIVADOS	Plátano var. Verde	185.00	0.48	1.78	41.73	9.33	55.58	0.43	12.00	54.00	1.00	39.00	0.06	0.26	1.01	15.21	2026-05-03 16:27:21.819955
360	FRUTAS Y DERIVADOS	Plátano guineo macho	109.00	1.33	0.50	24.86	0.40	72.56	0.75	9.00	29.30	0.16	28.00	0.04	0.17	1.02	9.00	2026-05-03 16:27:21.819955
361	FRUTAS Y DERIVADOS	Plátano organico	114.00	1.77	1.35	23.67	0.46	72.42	0.80	9.60	30.60	2.69	41.20	0.04	0.03	0.70	8.50	2026-05-03 16:27:21.819955
362	FRUTAS Y DERIVADOS	Plátano urubana	99.00	2.07	0.66	21.22	0.60	75.26	0.79	8.50	32.60	0.50	33.30	0.04	0.03	0.70	4.34	2026-05-03 16:27:21.819955
363	FRUTAS Y DERIVADOS	Plátano Var. Guayaquil	113.00	1.44	0.24	26.18	0.42	71.45	0.69	10.30	31.60	1.40	40.20	0.04	0.07	0.56	6.30	2026-05-03 16:28:21.03439
364	FRUTAS Y DERIVADOS	Plátano var. Manzano	115.00	1.27	0.32	26.88	0.46	71.00	0.53	11.00	30.00	1.30	28.00	0.05	0.11	0.85	3.00	2026-05-03 16:28:21.03439
365	FRUTAS Y DERIVADOS	Plátano manzano deshidratado.	374.00	3.71	1.00	87.61	3.40	5.13	2.55	51.02	142.20	3.90	104.00	0.03	0.16	0.00	0.00	2026-05-03 16:28:21.03439
366	FRUTAS Y DERIVADOS	Plátano var. Postre	182.00	1.22	0.39	43.30	2.48	54.30	0.79	8.00	34.00	0.90	46.10	0.07	0.09	0.80	10.00	2026-05-03 16:28:21.03439
367	FRUTAS Y DERIVADOS	Plátano var. Seda	86.00	1.18	0.20	19.84	0.46	78.29	0.49	9.00	38.00	0.80	9.00	0.07	0.14	0.98	7.00	2026-05-03 16:28:21.03439
368	FRUTAS Y DERIVADOS	Plátano común deshidratado	362.00	5.32	1.76	81.13	0.65	8.68	3.11	68.40	128.30	2.85	49.40	0.04	0.03	0.70	4.83	2026-05-03 16:28:21.03439
369	FRUTAS Y DERIVADOS	Plátano harina	376.00	5.14	3.41	81.16	2.26	7.07	3.22	33.00	78.00	2.30	36.00	0.06	0.24	2.70	55.50	2026-05-03 16:28:21.03439
370	FRUTAS Y DERIVADOS	Plátano harina bananina	412.00	5.34	0.38	96.84	1.90	8.86	2.92	27.00	107.00	4.40	6.00	0.06	0.24	2.70	0.00	2026-05-03 16:28:21.03439
371	FRUTAS Y DERIVADOS	Plátano verde harina	361.00	3.25	0.57	85.63	0.90	8.81	1.74	21.00	54.00	5.10	17.00	0.05	0.15	1.00	1.00	2026-05-03 16:28:21.03439
372	FRUTAS Y DERIVADOS	Sandía	37.00	0.52	0.13	8.55	0.14	90.45	0.35	8.10	7.90	0.30	65.30	0.03	0.04	0.26	7.23	2026-05-03 16:28:21.03439
373	FRUTAS Y DERIVADOS	Tamarindo	318.00	4.80	0.65	73.22	3.00	8.53	2.80	108.00	101.00	2.60	0.00	0.44	0.16	2.10	4.00	2026-05-03 16:29:49.978191
374	FRUTAS Y DERIVADOS	Toronja blanca con membrana	54.00	0.75	0.20	12.23	0.86	86.43	0.39	24.30	25.10	0.13	0.00	0.04	0.03	0.30	34.20	2026-05-03 16:29:49.978191
375	FRUTAS Y DERIVADOS	Toronja rosada con membrana	54.00	0.51	0.20	12.50	0.30	86.37	0.42	22.20	20.50	0.16	7.00	0.04	0.06	0.56	25.00	2026-05-03 16:29:49.978191
376	FRUTAS Y DERIVADOS	Toronja rosada sin membrana	37.00	0.53	0.20	8.36	0.20	90.58	0.31	13.00	25.00	2.40	3.00	0.02	0.04	0.64	31.00	2026-05-03 16:29:49.978191
377	FRUTAS Y DERIVADOS	Toronja blanca sin membrana	44.00	0.56	0.20	10.03	0.21	88.90	0.31	14.00	20.00	0.22	0.00	0.04	0.06	0.60	36.50	2026-05-03 16:29:49.978191
378	FRUTAS Y DERIVADOS	Tumbo	67.00	0.98	0.53	14.68	6.46	83.20	0.61	12.00	35.20	0.70	97.20	0.03	0.04	0.51	55.20	2026-05-03 16:29:49.978191
379	FRUTAS Y DERIVADOS	Tuna var. Amarilla	70.00	1.06	0.16	16.03	6.32	82.45	0.30	34.00	20.00	0.50	5.00	0.03	0.02	0.30	17.00	2026-05-03 16:29:49.978191
380	FRUTAS Y DERIVADOS	Tuna var. Blanca	66.00	1.14	0.25	14.69	2.38	83.65	0.27	23.50	21.40	0.51	4.40	0.02	0.03	0.51	16.40	2026-05-03 16:29:49.978191
381	FRUTAS Y DERIVADOS	Uva var. Blanca	70.00	0.69	0.47	15.84	0.32	82.61	0.39	24.20	35.60	0.94	0.00	0.03	0.04	0.58	15.30	2026-05-03 16:29:49.978191
382	FRUTAS Y DERIVADOS	Uva var. Rosada	73.00	0.76	0.47	16.35	0.47	81.84	0.58	18.00	16.00	0.80	0.00	0.04	0.05	0.49	4.00	2026-05-03 16:29:49.978191
383	FRUTAS Y DERIVADOS	Uva pasa var. Negra	333.00	2.90	0.32	79.71	1.30	15.38	1.69	59.40	76.40	2.99	0.00	0.10	12.00	0.60	7.20	2026-05-03 16:30:43.97058
384	FRUTAS Y DERIVADOS	Uva var. Negra	238.00	0.43	0.40	58.12	0.38	78.21	0.34	13.00	33.00	0.80	12.00	0.05	0.04	0.44	3.00	2026-05-03 16:30:43.97058
385	GRASAS Y ACEITES	Aceite de soya y girasol	900.00	0.00	99.95	0.00	0.00	0.05	0.00	0.00	0.00	0.00	11.90	0.00	0.00	0.00	0.00	2026-05-03 16:30:43.97058
386	GRASAS Y ACEITES	Aceite de girasol	897.00	0.00	99.67	0.00	0.00	0.33	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 16:30:43.97058
387	GRASAS Y ACEITES	Aceite de oliva	894.00	0.00	99.33	0.00	0.00	0.67	0.04	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 16:30:43.97058
388	GRASAS Y ACEITES	Aceite de palma de motacú	898.00	0.00	99.80	0.00	0.00	0.20	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 16:30:43.97058
389	GRASAS Y ACEITES	Aceite vegetal	894.00	0.00	99.29	0.00	0.00	0.07	0.02	0.00	0.00	0.00	2.00	0.00	0.00	0.00	0.00	2026-05-03 16:30:43.97058
390	GRASAS Y ACEITES	Cebo	895.00	0.00	99.40	0.00	0.00	6.40	0.10	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 16:30:43.97058
391	GRASAS Y ACEITES	Manteca de cerdo	900.00	0.00	99.99	0.00	0.00	0.35	0.04	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 16:30:43.97058
392	GRASAS Y ACEITES	Manteca vegetal	899.00	0.00	99.91	0.00	0.00	0.06	0.01	0.00	0.00	0.00	10.00	0.00	0.00	0.00	0.00	2026-05-03 16:30:43.97058
393	GRASAS Y ACEITES	Margarina	724.00	0.69	80.09	0.00	0.00	6.78	0.05	5.00	3.00	0.90	84.00	0.02	0.11	0.41	0.00	2026-05-03 16:32:07.266299
394	PESCADOS Y MARISCOS	Boguitas cocidas sin hueso	90.00	18.42	0.80	2.18	0.00	77.72	0.88	64.00	118.00	2.90	10.00	0.05	0.10	5.61	0.00	2026-05-03 16:32:07.266299
395	PESCADOS Y MARISCOS	Boguitas enteras fritas	148.00	18.44	6.02	4.90	0.00	67.80	2.84	591.00	185.00	1.60	16.00	0.04	0.21	7.26	0.00	2026-05-03 16:32:07.266299
396	PESCADOS Y MARISCOS	Camarones de agua dulce (cocido)	134.00	16.69	3.20	9.57	0.00	68.50	2.04	59.80	0.00	0.00	15.00	0.00	0.00	0.00	0.20	2026-05-03 16:32:07.266299
397	PESCADOS Y MARISCOS	Carachi cocido	99.00	19.15	1.32	2.60	0.00	76.02	0.91	79.00	141.00	2.40	0.00	0.04	0.18	4.23	0.00	2026-05-03 16:32:07.266299
398	PESCADOS Y MARISCOS	Carachi frito	139.00	19.46	5.28	3.47	0.00	70.66	1.13	75.00	150.00	1.90	21.00	0.05	0.23	4.73	0.00	2026-05-03 16:32:07.266299
399	PESCADOS Y MARISCOS	Carpa cocida	137.00	19.09	5.05	3.74	0.00	71.26	0.86	20.00	167.00	2.30	0.00	0.13	0.13	4.23	0.00	2026-05-03 16:32:07.266299
400	PESCADOS Y MARISCOS	Carpa frita	143.00	19.88	6.40	1.54	0.00	71.26	0.92	20.00	173.00	2.30	41.00	0.05	0.17	7.53	0.00	2026-05-03 16:32:07.266299
401	PESCADOS Y MARISCOS	Harina de ispi con huesos	397.00	49.06	14.11	18.50	0.00	16.51	1.82	2350.00	1048.00	29.40	118.00	0.16	3.46	2.20	0.00	2026-05-03 16:32:07.266299
402	PESCADOS Y MARISCOS	Ispi cocida con huesos	115.00	20.52	3.69	0.00	0.00	72.90	2.89	916.00	252.00	2.30	94.00	0.08	0.40	5.33	0.00	2026-05-03 16:32:07.266299
403	PESCADOS Y MARISCOS	Ispi fresco	123.00	17.59	5.47	0.73	0.00	73.37	2.84	1123.00	310.00	3.53	53.30	0.00	0.00	4.07	1.20	2026-05-03 16:42:53.10594
404	PESCADOS Y MARISCOS	Ispi frito con huesos	193.00	21.72	11.58	0.46	0.00	61.76	4.48	980.00	291.00	2.30	102.00	0.07	0.58	4.90	0.00	2026-05-03 16:42:53.10594
405	PESCADOS Y MARISCOS	Ispi integro salado (crudo)	215.00	30.95	8.42	3.96	0.00	48.13	8.54	1243.00	337.00	13.55	28.99	0.00	0.00	4.68	0.00	2026-05-03 16:42:53.10594
406	PESCADOS Y MARISCOS	Pescado	430.00	54.13	22.06	3.72	0.00	10.48	9.61	2403.00	373.00	12.68	91.78	0.25	2.40	6.13	0.00	2026-05-03 16:42:53.10594
407	PESCADOS Y MARISCOS	Mauri cocido	162.00	19.09	8.50	2.35	0.00	69.32	0.74	61.00	152.00	1.70	125.00	0.03	0.24	3.86	0.00	2026-05-03 16:42:53.10594
408	PESCADOS Y MARISCOS	Mauri frito	168.00	19.62	9.42	1.22	0.00	68.98	0.76	61.00	121.00	2.00	113.00	0.04	0.24	4.10	0.00	2026-05-03 16:42:53.10594
409	PESCADOS Y MARISCOS	Misquincho (pescaditos fritos)	519.00	10.87	40.22	28.31	0.00	14.65	5.95	652.60	234.50	3.90	38.10	0.00	0.00	0.00	0.00	2026-05-03 16:42:53.10594
410	PESCADOS Y MARISCOS	Ovas de pescado	102.00	10.52	4.40	5.07	0.00	78.69	1.32	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 16:42:53.10594
411	PESCADOS Y MARISCOS	Pejerrey cocido sin huesos	84.00	18.56	1.04	0.06	0.00	79.66	0.74	68.00	95.00	1.60	0.00	0.01	0.08	5.40	0.00	2026-05-03 16:42:53.10594
412	PESCADOS Y MARISCOS	Pejerrey frito con huesos	144.00	18.62	6.55	2.63	0.00	69.96	2.24	481.00	271.00	1.40	6.00	0.02	0.10	6.16	0.00	2026-05-03 16:42:53.10594
413	PESCADOS Y MARISCOS	Rana carne cruda de	91.00	17.46	2.36	0.00	0.00	79.42	0.76	194.00	113.00	5.50	0.00	0.00	0.00	1.54	2.00	2026-05-03 16:44:03.153646
414	PESCADOS Y MARISCOS	Sábalo cocido	163.00	21.30	6.97	3.84	0.00	66.91	0.98	47.00	147.00	4.30	0.00	0.02	0.16	4.10	0.00	2026-05-03 16:44:03.153646
415	PESCADOS Y MARISCOS	Sábalo frito	183.00	22.40	8.09	5.25	0.00	63.21	1.05	56.00	168.00	6.20	0.00	0.02	0.38	5.66	0.00	2026-05-03 16:44:03.153646
416	PESCADOS Y MARISCOS	Trucha cruda	155.00	18.45	9.03	0.00	0.00	71.17	1.35	17.40	199.00	4.50	1.30	0.00	0.00	0.00	0.00	2026-05-03 16:44:03.153646
417	PESCADOS Y MARISCOS	Trucha fresca filete	109.00	17.27	4.44	0.00	0.00	77.05	1.24	15.20	170.00	0.36	27.20	0.00	0.00	0.00	0.00	2026-05-03 16:44:03.153646
418	PESCADOS Y MARISCOS	Trucha ahumada	137.00	23.54	4.78	0.00	0.00	69.12	2.56	14.20	159.50	0.53	36.70	0.00	0.00	0.00	0.00	2026-05-03 16:44:03.153646
419	PESCADOS Y MARISCOS	Trucha cocida	247.00	20.65	18.18	0.23	0.00	59.75	1.19	18.00	175.00	5.60	11.00	0.12	0.14	4.95	0.00	2026-05-03 16:44:03.153646
420	CARNES Y DERIVADOS VACUNO	Bazo cocido	116.00	18.15	1.98	6.34	0.00	72.41	1.12	15.00	173.00	57.60	24.00	0.06	0.32	1.81	0.00	2026-05-03 16:44:03.153646
421	CARNES Y DERIVADOS VACUNO	Carne magra cruda	140.00	20.21	6.26	0.82	0.00	71.12	1.01	12.30	189.70	3.70	6.09	0.10	0.26	3.74	0.00	2026-05-03 16:44:03.153646
422	CARNES Y DERIVADOS VACUNO	Carne blanda frita	182.00	15.41	10.66	6.07	0.00	66.76	1.10	10.01	179.01	3.60	5.01	0.09	0.25	2.97	0.00	2026-05-03 16:44:03.153646
423	CARNES Y DERIVADOS VACUNO	Carne cruda molida especial	152.00	20.07	7.66	0.67	0.00	70.61	0.99	12.00	180.00	3.25	5.00	0.10	0.25	3.52	0.00	2026-05-03 16:48:59.689676
424	CARNES Y DERIVADOS VACUNO	Carne molida frita	196.00	15.59	14.05	1.81	0.00	67.01	1.08	8.00	170.00	3.60	4.00	0.08	0.24	2.47	0.00	2026-05-03 16:48:59.689676
425	CARNES Y DERIVADOS VACUNO	Charque crudo	292.00	62.41	4.11	1.37	0.00	20.04	12.07	36.60	415.20	12.21	46.00	0.06	0.42	2.72	0.00	2026-05-03 16:48:59.689676
426	CARNES Y DERIVADOS VACUNO	Charque flameado	257.00	48.29	4.42	6.06	0.00	25.11	16.12	40.00	354.00	18.70	6.00	0.12	0.38	2.60	0.00	2026-05-03 16:48:59.689676
427	CARNES Y DERIVADOS VACUNO	Chuleta cocida	226.00	33.37	10.25	0.00	0.00	58.20	0.70	84.00	130.00	4.00	7.00	0.03	0.15	1.15	0.00	2026-05-03 16:48:59.689676
428	CARNES Y DERIVADOS VACUNO	Chuleta frita	260.00	27.99	16.41	0.00	0.00	67.92	2.10	85.00	160.00	4.20	6.00	0.05	0.20	2.03	0.00	2026-05-03 16:48:59.689676
556	CARNES Y DERIVADOS EMBUTIDOS	Chorizo criollo para freír	299.00	12.28	25.20	5.75	0.00	54.54	2.23	25.00	65.00	2.30	0.00	0.24	0.38	3.68	0.00	2026-05-03 17:40:47.38238
431	CARNES Y DERIVADOS VACUNO	Hígado frito	174.00	20.99	6.44	8.03	0.00	62.90	1.64	9.00	225.00	19.11	5811.00	0.26	3.76	9.57	8.00	2026-05-03 16:48:59.689676
432	CARNES Y DERIVADOS VACUNO	Intestino grueso crudo	172.00	11.60	10.48	7.87	0.00	69.46	0.59	13.00	103.00	6.50	0.00	0.06	0.25	2.63	0.00	2026-05-03 16:48:59.689676
433	CARNES Y DERIVADOS VACUNO	Intestino grueso cocido	174.00	12.85	12.41	2.70	0.00	71.40	0.68	14.00	109.00	7.10	0.00	0.04	0.18	1.76	0.00	2026-05-03 16:50:22.753179
435	CARNES Y DERIVADOS VACUNO	Libro cocido	102.00	15.12	0.78	8.52	0.00	75.37	0.21	39.00	67.00	2.30	0.00	0.00	0.07	0.33	0.00	2026-05-03 16:50:22.753179
436	CARNES Y DERIVADOS VACUNO	Libro crudo	70.00	14.50	1.36	0.00	0.00	84.91	0.13	39.00	54.00	1.70	0.00	0.01	0.10	0.66	0.00	2026-05-03 16:50:22.753179
429	CARNES Y DERIVADOS VACUNO	Corazón crudo vacuno	97.00	17.28	3.14	0.00	0.00	78.86	0.82	28.00	114.00	5.30	0.00	0.12	1.09	3.40	0.00	2026-05-03 16:48:59.689676
430	CARNES Y DERIVADOS VACUNO	Hígado crudo vacuno	133.00	20.75	3.49	4.72	0.00	69.40	1.64	7.00	211.00	19.25	6607.00	0.26	3.35	8.70	9.00	2026-05-03 16:48:59.689676
434	CARNES Y DERIVADOS VACUNO	Lengua cocida vacuno	269.00	16.60	18.24	9.49	0.00	54.85	0.82	18.00	144.00	2.40	0.00	0.02	0.29	1.23	0.00	2026-05-03 16:50:22.753179
438	CARNES Y DERIVADOS VACUNO	Pata cocida	129.00	9.22	1.04	20.62	0.00	68.68	0.44	21.00	40.00	1.10	0.00	0.10	0.13	0.74	0.00	2026-05-03 16:50:22.753179
439	CARNES Y DERIVADOS VACUNO	Pata cruda	120.00	8.19	1.07	19.33	0.00	71.03	0.38	22.00	46.00	2.40	0.00	0.05	0.12	0.85	0.00	2026-05-03 16:50:22.753179
440	CARNES Y DERIVADOS VACUNO	Pecho cocido	246.00	23.72	14.25	5.63	0.00	55.75	0.65	62.00	132.00	3.90	74.00	0.03	0.20	1.92	0.00	2026-05-03 16:50:22.753179
441	CARNES Y DERIVADOS VACUNO	Riñón cocido	87.00	11.44	4.62	0.00	0.00	84.16	0.84	13.00	193.00	13.40	107.00	0.18	1.43	5.12	5.00	2026-05-03 16:50:22.753179
442	CARNES Y DERIVADOS VACUNO	Riñón crudo	104.00	14.38	5.20	0.00	0.00	79.57	1.16	17.00	245.00	16.50	149.00	0.25	1.92	5.83	6.00	2026-05-03 16:50:22.753179
557	CARNES Y DERIVADOS EMBUTIDOS	Chorizo de cocktail	358.00	13.00	33.62	0.86	0.00	50.65	1.87	31.00	56.00	2.30	0.00	0.01	0.06	2.25	0.00	2026-05-03 17:40:47.38238
445	CARNES Y DERIVADOS VACUNO	Sangre cruda	135.00	19.82	6.23	0.00	0.00	73.61	0.56	22.00	40.00	64.40	18.00	0.01	0.05	1.20	5.00	2026-05-03 16:56:22.133998
446	CARNES Y DERIVADOS VACUNO	Seso cocido	156.00	9.98	12.38	1.26	0.00	75.10	1.28	7.00	310.00	5.80	135.00	0.10	0.25	3.71	0.00	2026-05-03 16:56:22.133998
447	CARNES Y DERIVADOS VACUNO	Seso crudo	161.00	12.72	12.26	0.00	0.00	76.90	1.35	7.00	376.00	5.40	148.00	0.15	0.22	2.55	0.00	2026-05-03 16:56:22.133998
448	CARNES Y DERIVADOS VACUNO	Ubre cruda	301.00	15.19	26.40	0.58	0.00	57.31	0.52	46.00	145.00	1.80	0.00	0.03	0.12	0.83	0.00	2026-05-03 16:56:22.133998
449	CARNES Y DERIVADOS VACUNO	Ubre cocida	323.00	16.47	26.24	5.14	0.00	51.70	0.45	44.00	136.00	1.80	0.00	0.02	0.14	0.83	0.00	2026-05-03 16:56:22.133998
450	CARNES Y DERIVADOS CORDERO	Cabeza cocida	192.00	21.41	11.36	1.01	0.00	65.03	0.69	45.00	122.00	4.60	7.00	0.10	0.34	2.90	0.00	2026-05-03 16:56:22.133998
558	CARNES Y DERIVADOS EMBUTIDOS	Chorizo Franckfurt (salchicha)	390.00	13.00	37.38	0.45	0.00	47.35	1.82	26.00	55.00	4.00	0.00	0.02	0.10	2.53	0.00	2026-05-03 17:40:47.38238
559	CARNES Y DERIVADOS EMBUTIDOS	Chorizo peperoni	339.00	17.66	25.42	9.83	0.00	44.36	2.73	44.00	226.00	5.70	0.00	0.21	0.34	4.52	0.00	2026-05-03 17:40:47.38238
453	CARNES Y DERIVADOS CORDERO	Criadillas fritas	97.00	15.84	2.98	1.59	0.00	78.44	1.15	16.00	282.00	5.80	0.00	0.16	0.40	3.74	0.00	2026-05-03 16:56:22.133998
560	CARNES Y DERIVADOS EMBUTIDOS	Chorizo Polaco	199.00	24.34	10.42	2.05	0.00	60.60	2.59	50.60	182.10	3.39	25.90	0.00	0.00	0.00	2.10	2026-05-03 17:40:47.38238
561	CARNES Y DERIVADOS EMBUTIDOS	Chorizo Riojano cocido	362.00	14.50	23.45	23.31	0.00	36.96	1.78	47.00	183.00	3.70	7.00	0.16	0.51	5.77	0.00	2026-05-03 17:40:47.38238
562	CARNES Y DERIVADOS EMBUTIDOS	Chorizo Riojano crudo	498.00	15.12	38.50	22.71	0.00	19.37	4.30	30.00	175.00	4.40	24.00	0.22	0.53	8.47	0.00	2026-05-03 17:46:28.590689
437	CARNES Y DERIVADOS VACUNO	Panza cocida vacuno	116.00	19.65	4.05	0.35	0.00	75.47	0.48	59.00	81.00	2.70	65.00	0.06	0.32	0.80	0.00	2026-05-03 16:50:22.753179
563	CARNES Y DERIVADOS EMBUTIDOS	Chorizo tipo Viena (salchicha)	389.00	11.97	37.60	0.67	0.00	47.82	1.94	28.00	49.00	4.80	0.00	0.02	0.10	3.03	0.00	2026-05-03 17:46:28.590689
564	CARNES Y DERIVADOS EMBUTIDOS	Chuleta ahumada Cassler	420.00	19.38	37.50	1.21	0.00	38.45	3.46	34.00	113.00	2.50	6.00	0.55	0.20	4.60	0.00	2026-05-03 17:46:28.590689
565	CARNES Y DERIVADOS EMBUTIDOS	Corned Beef	238.00	24.65	14.68	1.74	0.00	56.87	2.06	21.10	236.00	4.22	0.00	0.00	0.00	0.00	0.00	2026-05-03 17:46:28.590689
566	CARNES Y DERIVADOS EMBUTIDOS	Embutido cazador	398.00	14.28	35.38	5.66	0.00	42.34	2.34	43.00	184.00	2.60	0.00	0.14	0.24	4.05	0.00	2026-05-03 17:46:28.590689
642	BEBIDAS ANALCOHOLICAS	Agua mineral	0.00	0.00	0.00	0.00	0.00	99.90	0.10	4.80	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:12:12.996561
476	CARNES Y DERIVADOS CORDERO	Intestinos cocidos	108.00	12.48	2.33	9.22	0.00	75.36	0.61	23.00	136.00	4.90	0.00	0.04	0.20	4.23	0.00	2026-05-03 17:23:43.847829
477	CARNES Y DERIVADOS CORDERO	Panza cocida cordero	92.00	12.28	3.07	3.72	0.00	80.72	0.21	26.00	44.00	4.20	8.00	0.04	0.11	3.74	0.00	2026-05-03 17:23:43.847829
479	CARNES Y DERIVADOS CORDERO	Pierna cocida	260.00	24.84	17.60	0.49	0.00	56.35	0.72	32.00	201.00	3.60	8.00	0.09	0.19	1.12	0.00	2026-05-03 17:23:43.847829
480	CARNES Y DERIVADOS CORDERO	Pierna frita	301.00	31.15	19.56	0.00	0.00	51.10	2.46	36.00	268.00	4.10	6.00	0.11	0.41	2.03	0.00	2026-05-03 17:23:43.847829
481	CARNES Y DERIVADOS CORDERO	Riñón frito	153.00	20.12	6.35	3.82	0.00	68.16	1.55	22.00	234.00	10.80	327.00	0.31	6.75	7.28	0.00	2026-05-03 17:23:43.847829
482	CARNES Y DERIVADOS CORDERO	Sangre cocida cordero	122.00	20.36	4.51	0.00	0.00	76.42	0.60	21.00	20.00	59.20	422.00	0.01	0.08	2.42	0.00	2026-05-03 17:23:43.847829
483	CARNES Y DERIVADOS CORDERO	Sesos cocidos	149.00	12.31	9.52	3.48	0.00	73.28	1.41	14.00	324.00	5.50	27.00	0.11	0.31	3.08	0.00	2026-05-03 17:23:43.847829
484	CARNES Y DERIVADOS CERDO	Carne magra cerdo	196.00	16.80	14.20	0.35	0.00	68.15	1.20	10.70	222.80	1.22	0.00	0.00	0.00	0.00	0.00	2026-05-03 17:23:43.847829
444	CARNES Y DERIVADOS VACUNO	Sangre cocida vacuno	137.00	19.50	6.58	0.00	0.00	79.47	0.37	20.00	37.00	61.40	0.00	0.00	0.07	0.75	0.00	2026-05-03 16:56:22.133998
451	CARNES Y DERIVADOS CORDERO	Carne magra cordero	144.00	20.36	6.59	0.77	0.00	71.26	1.02	8.60	193.30	2.89	0.00	0.00	0.00	0.00	0.00	2026-05-03 16:56:22.133998
452	CARNES Y DERIVADOS CORDERO	Corazón cocido cordero	209.00	15.14	4.64	26.66	0.00	52.62	0.94	22.00	195.00	3.50	0.00	0.22	1.10	3.96	0.00	2026-05-03 16:56:22.133998
475	CARNES Y DERIVADOS CORDERO	Hígado cocido cordero	115.00	18.44	2.82	4.05	0.00	72.52	2.17	20.00	251.00	18.60	7600.20	0.24	11.40	8.25	0.00	2026-05-03 17:23:43.847829
478	CARNES Y DERIVADOS CORDERO	Patas cocidas cordero	87.00	13.03	3.44	0.95	0.00	82.36	0.22	33.00	41.00	2.70	0.00	0.03	0.05	2.53	0.00	2026-05-03 17:23:43.847829
522	CARNES Y DERIVADOS CERDO	Corazón crudo cerdo	131.00	15.90	6.22	2.90	0.00	74.09	0.89	8.90	163.00	5.72	0.00	0.42	0.95	5.28	0.00	2026-05-03 17:35:54.895198
523	CARNES Y DERIVADOS CERDO	Corazón cocido cerdo	152.00	14.62	4.90	12.43	0.00	67.34	0.81	8.20	146.70	4.87	0.00	0.27	0.28	4.40	0.00	2026-05-03 17:35:54.895198
524	CARNES Y DERIVADOS CERDO	Cuero	505.00	48.40	34.61	0.00	0.00	14.54	2.45	15.30	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 17:35:54.895198
525	CARNES Y DERIVADOS CERDO	Charque crudo (magro)	369.00	39.80	16.34	15.79	0.00	24.50	3.77	42.60	267.20	3.90	0.00	0.00	0.00	0.00	0.00	2026-05-03 17:35:54.895198
526	CARNES Y DERIVADOS CERDO	Hígado crudo cerdo	126.00	20.16	4.22	1.74	0.00	72.33	1.55	10.20	293.20	19.22	6890.50	0.40	3.65	13.22	5.62	2026-05-03 17:35:54.895198
527	CARNES Y DERIVADOS CERDO	Hígado cocido cerdo	142.00	18.33	4.02	8.08	0.00	68.22	1.35	10.00	285.20	18.36	6887.30	0.28	3.01	10.25	0.00	2026-05-03 17:35:54.895198
528	CARNES Y DERIVADOS CERDO	Lengua cocida cerdo	325.00	6.12	27.54	13.04	0.00	52.72	0.58	17.00	118.00	2.40	0.00	0.10	0.37	1.67	0.00	2026-05-03 17:35:54.895198
529	CARNES Y DERIVADOS CERDO	Orejas cocidas	235.00	22.68	14.94	2.39	0.00	58.31	1.68	33.00	42.00	1.20	22.00	0.04	0.19	2.03	1.00	2026-05-03 17:35:54.895198
530	CARNES Y DERIVADOS CERDO	Patas cocidas cerdo	160.00	28.42	1.34	8.47	0.00	61.23	0.54	39.00	57.00	2.50	0.00	0.03	0.15	1.56	0.00	2026-05-03 17:35:54.895198
531	CARNES Y DERIVADOS CERDO	Pulmón crudo	69.00	14.53	1.20	0.00	0.00	83.60	0.74	16.00	129.00	5.80	0.00	0.06	0.25	1.65	0.00	2026-05-03 17:35:54.895198
593	CARNES Y DERIVADOS EMBUTIDOS	Salchicha ahumada	182.00	23.20	9.90	0.00	0.00	66.81	3.52	23.00	157.00	2.20	0.00	0.07	0.22	1.04	0.00	2026-05-03 17:46:28.590689
594	CARNES Y DERIVADOS EMBUTIDOS	Salchichón de hígado	624.00	11.50	61.22	6.80	0.00	32.44	2.08	25.00	102.00	2.80	181.00	0.15	0.40	2.86	0.00	2026-05-03 17:46:28.590689
595	CARNES Y DERIVADOS EMBUTIDOS	Tocino ahumado	719.00	3.03	70.62	17.91	0.00	5.38	3.06	19.00	48.00	1.50	44.00	0.10	0.14	3.14	0.00	2026-05-03 17:46:28.590689
596	LECHE Y DERIVADOS	Dulce de leche	324.00	7.34	7.65	56.45	0.00	26.93	1.63	360.10	213.10	0.40	28.55	0.03	0.45	0.52	9.22	2026-05-03 17:46:28.590689
597	LECHE Y DERIVADOS	Helado de chocolate	139.00	4.54	0.90	28.25	0.00	65.75	0.56	101.00	83.00	0.31	6.00	0.03	0.25	0.26	1.00	2026-05-03 17:46:28.590689
598	LECHE Y DERIVADOS	Helado de frutilla	145.00	5.13	1.60	27.46	0.00	64.82	0.99	154.00	124.00	0.35	6.00	0.30	0.11	0.11	1.00	2026-05-03 17:46:28.590689
599	LECHE Y DERIVADOS	Leche chocolatada fluida	85.00	3.87	2.71	11.18	0.00	81.56	0.68	111.40	104.10	0.32	17.54	0.04	0.26	0.88	7.06	2026-05-03 17:46:28.590689
600	LECHE Y DERIVADOS	Leche con chocolate en polvo	397.00	5.40	2.80	87.44	0.00	0.88	3.48	81.30	426.90	0.61	70.80	0.08	0.41	0.50	4.94	2026-05-03 17:46:28.590689
601	LECHE Y DERIVADOS	Leche deslactosada UTH	57.00	2.99	2.88	4.75	0.00	88.76	0.62	124.60	81.50	0.00	33.38	0.00	0.00	0.00	5.64	2026-05-03 17:46:28.590689
602	LECHE Y DERIVADOS	Leche entera en polvo	493.00	25.23	24.33	43.35	0.00	1.20	5.89	914.30	767.00	0.72	182.58	0.29	1.02	1.90	8.62	2026-05-03 17:46:28.590689
603	LECHE Y DERIVADOS	Leche en polvo descremada	363.00	35.89	0.97	52.75	0.00	2.36	8.03	735.50	356.30	1.07	6.25	0.00	0.00	0.00	4.01	2026-05-03 17:46:28.590689
604	LECHE Y DERIVADOS	Leche evaporada	138.00	7.00	7.90	9.70	0.00	73.80	1.60	252.00	205.00	0.10	320.00	0.40	0.34	0.20	1.00	2026-05-03 17:46:28.590689
605	LECHE Y DERIVADOS	Leche fluída sabor frutilla	82.00	3.61	2.60	11.04	0.00	82.19	0.56	105.80	70.10	0.22	15.50	0.04	0.03	0.57	4.26	2026-05-03 17:46:28.590689
606	LECHE Y DERIVADOS	Leche fluida sabor platano	76.00	3.56	2.02	10.97	0.00	83.01	0.44	107.10	74.80	0.32	26.31	0.00	0.00	0.00	3.62	2026-05-03 17:46:28.590689
607	LECHE Y DERIVADOS	Leche fluida sabor vainilla	72.00	3.42	1.70	10.74	0.00	83.75	0.39	102.50	66.80	0.28	21.47	0.00	0.00	0.00	3.78	2026-05-03 17:46:28.590689
608	LECHE Y DERIVADOS	Leche fresca fluida de vaca	60.00	3.98	2.86	4.62	0.00	87.82	0.72	196.80	96.60	0.30	15.90	0.50	0.61	0.54	1.57	2026-05-03 17:46:28.590689
609	LECHE Y DERIVADOS	Leche reconstituída	60.00	3.54	3.02	4.61	0.00	88.15	0.68	123.00	82.00	0.10	142.00	0.05	0.27	0.35	0.00	2026-05-03 17:46:28.590689
610	LECHE Y DERIVADOS	Mantequilla salada	718.00	1.46	77.56	3.48	0.00	15.00	2.50	81.10	85.40	0.55	227.53	0.02	0.08	0.16	0.00	2026-05-03 17:46:28.590689
611	LECHE Y DERIVADOS	Mantequilla sin sal	736.00	1.31	76.06	11.51	0.00	11.07	0.05	18.00	24.00	0.30	189.00	0.01	0.10	0.13	0.00	2026-05-03 17:46:28.590689
612	LECHE Y DERIVADOS	Quesillo	293.00	19.03	22.42	3.83	0.00	48.22	6.50	660.00	47.00	0.82	47.00	0.03	0.15	0.27	0.00	2026-05-03 18:09:10.558076
613	LECHE Y DERIVADOS	Queso andino	359.00	28.13	25.14	5.06	0.00	38.16	3.51	659.00	486.20	0.62	42.23	0.03	0.07	0.27	0.00	2026-05-03 18:09:10.558076
614	LECHE Y DERIVADOS	Queso chaqueño	403.00	24.87	30.33	7.65	0.00	31.49	5.66	683.00	250.00	0.90	63.00	0.04	0.28	0.73	0.00	2026-05-03 18:09:10.558076
615	LECHE Y DERIVADOS	Queso cheddar	338.00	36.07	16.11	12.29	0.00	31.04	4.49	829.60	536.60	0.91	58.60	0.03	0.38	0.10	0.00	2026-05-03 18:09:10.558076
616	LECHE Y DERIVADOS	Queso criollo	350.00	26.22	24.07	7.24	0.00	38.14	4.33	747.00	350.00	0.38	153.00	0.05	0.16	0.68	0.00	2026-05-03 18:09:10.558076
617	LECHE Y DERIVADOS	Queso cuartirolo	317.00	28.07	22.09	1.38	0.00	44.76	3.70	558.40	502.40	0.70	92.70	0.04	0.93	0.00	0.00	2026-05-03 18:09:10.558076
618	LECHE Y DERIVADOS	Queso de mesa	305.00	25.48	14.21	18.69	0.00	36.34	4.28	791.00	328.00	0.50	160.00	0.05	0.39	0.26	0.00	2026-05-03 18:09:10.558076
619	LECHE Y DERIVADOS	Queso edam	342.00	24.39	25.70	3.22	0.00	43.19	3.50	693.40	565.40	0.82	122.10	0.00	0.00	0.00	0.00	2026-05-03 18:09:10.558076
620	LECHE Y DERIVADOS	Queso fresco de cabra	224.00	17.30	16.50	1.66	0.00	60.23	4.31	701.40	155.20	0.49	75.80	0.07	0.59	0.40	0.00	2026-05-03 18:09:10.558076
621	LECHE Y DERIVADOS	Queso fresco de vaca	254.00	15.90	18.20	6.60	0.00	55.50	3.80	684.00	310.00	0.32	79.90	0.02	0.24	0.58	0.00	2026-05-03 18:09:10.558076
622	LECHE Y DERIVADOS	Queso fundido	277.00	12.09	21.60	8.53	0.00	51.88	5.90	495.10	792.00	0.42	44.10	0.00	0.00	0.00	0.00	2026-05-03 18:10:02.789315
623	LECHE Y DERIVADOS	Queso fundido con jamón	281.00	13.61	22.49	6.07	0.00	52.43	5.40	541.00	717.00	0.80	42.00	0.00	0.00	0.00	0.00	2026-05-03 18:10:02.789315
624	LECHE Y DERIVADOS	Queso fundido con salame	295.00	13.04	26.01	2.26	0.00	54.01	4.60	420.00	705.00	0.81	32.00	0.00	0.00	0.00	0.00	2026-05-03 18:10:02.789315
625	LECHE Y DERIVADOS	Queso madurado	365.00	33.29	22.33	7.70	0.00	31.34	5.34	654.00	684.00	0.58	42.00	0.00	0.00	0.00	0.00	2026-05-03 18:10:02.789315
626	LECHE Y DERIVADOS	Queso menonita	379.00	25.39	27.37	7.78	0.00	36.51	2.95	749.00	430.10	0.43	74.00	0.00	0.00	0.00	0.00	2026-05-03 18:10:02.789315
627	LECHE Y DERIVADOS	Queso montañés Suizo	370.00	28.24	25.43	7.01	0.00	36.22	3.10	796.00	469.60	0.46	110.20	0.00	0.00	0.00	0.00	2026-05-03 18:10:02.789315
628	LECHE Y DERIVADOS	Queso mozzarella	341.00	23.88	26.77	1.08	0.00	45.18	3.09	774.00	485.50	0.35	29.30	0.00	0.00	0.00	0.00	2026-05-03 18:10:02.789315
629	LECHE Y DERIVADOS	Queso con locoto	269.00	21.74	17.69	5.77	0.00	51.02	3.24	625.50	782.70	0.56	36.80	0.00	0.00	0.00	0.00	2026-05-03 18:10:02.789315
630	LECHE Y DERIVADOS	Queso cremoso	265.00	16.26	20.31	4.26	0.00	57.27	1.99	429.30	523.10	0.38	20.90	0.00	0.00	0.00	0.00	2026-05-03 18:10:02.789315
631	LECHE Y DERIVADOS	Yogurt light sabor frutilla	70.00	3.99	2.01	9.09	0.00	83.89	1.02	147.50	104.90	0.26	31.80	0.00	0.00	0.00	0.00	2026-05-03 18:10:02.789315
632	LECHE Y DERIVADOS	Yogurt natural	88.00	3.56	2.88	12.06	0.00	80.81	0.69	124.60	135.00	0.20	42.00	0.02	0.14	0.37	6.00	2026-05-03 18:11:13.452221
633	LECHE Y DERIVADOS	Yogurt sabor a damasco	92.00	3.58	2.86	12.86	0.00	80.20	0.68	125.00	129.60	0.52	27.60	0.06	0.33	0.68	0.00	2026-05-03 18:11:13.452221
634	LECHE Y DERIVADOS	Yogurt sabor a naranja	90.00	3.56	2.84	12.48	0.00	80.46	0.66	123.40	133.50	0.50	26.80	0.04	0.32	0.41	0.00	2026-05-03 18:11:13.452221
635	LECHE Y DERIVADOS	Yogurt sabor a piña	91.00	3.63	2.86	12.56	0.00	80.39	0.63	124.00	128.30	0.40	26.60	0.03	0.44	0.51	0.00	2026-05-03 18:11:13.452221
636	LECHE Y DERIVADOS	Yogurt sabor vainilla bebible	81.00	3.60	2.42	11.28	0.00	82.10	0.60	110.60	131.20	0.54	26.50	0.04	0.35	0.68	0.00	2026-05-03 18:11:13.452221
637	LECHE Y DERIVADOS	Yogurt sabor manzana	86.00	3.47	2.37	12.73	0.00	80.69	0.74	126.30	139.50	0.34	26.50	0.00	0.00	0.00	6.74	2026-05-03 18:11:13.452221
638	LECHE Y DERIVADOS	Yogurt sabor frutilla	84.00	3.29	2.41	12.31	0.00	81.43	0.56	121.30	131.20	0.36	25.70	0.00	0.00	0.00	1.77	2026-05-03 18:11:13.452221
639	LECHE Y DERIVADOS	Yogurt con pulpa de durazno	95.00	3.67	2.47	14.47	0.00	78.58	0.81	132.20	127.80	0.35	27.50	0.00	0.00	0.00	0.00	2026-05-03 18:11:13.452221
640	LECHE Y DERIVADOS	Yogurt con pulpa de frutilla	91.00	3.39	2.34	14.16	0.00	79.37	0.74	125.00	118.50	0.31	23.09	0.00	0.00	0.00	3.09	2026-05-03 18:11:13.452221
641	LECHE Y DERIVADOS	Yogurt con pulpa de copúazu	88.00	3.37	2.22	13.61	0.00	80.08	0.72	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:11:13.452221
643	BEBIDAS ANALCOHOLICAS	Agua mineral sabor limón	3.00	0.00	0.00	0.70	0.00	99.00	0.30	2.70	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:12:12.996561
644	BEBIDAS ANALCOHOLICAS	Agua de coco	21.00	0.35	0.10	4.73	0.00	94.20	0.62	24.30	8.20	0.11	0.00	0.00	0.00	0.00	0.80	2026-05-03 18:12:12.996561
645	BEBIDAS ANALCOHOLICAS	Bebida gaseosa Coca-Cola	43.00	0.00	0.00	10.71	0.00	89.20	0.09	0.70	5.20	0.04	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:12:12.996561
646	BEBIDAS ANALCOHOLICAS	Bebida gaseosa Coca-Cola light	16.00	0.00	0.00	4.00	0.00	95.90	0.10	0.00	0.00	0.03	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:12:12.996561
647	BEBIDAS ANALCOHOLICAS	Bebida gaseosa sabor naranja	4.00	0.00	0.00	0.98	0.00	99.00	0.02	2.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:12:12.996561
648	BEBIDAS ANALCOHOLICAS	Bebida sabor pera	5.00	0.00	0.00	1.21	0.00	98.60	0.19	0.80	0.00	0.36	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:12:12.996561
649	BEBIDAS ANALCOHOLICAS	Bebida sabor tutti frutti	5.00	0.00	0.00	1.20	0.00	98.50	0.30	2.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:12:12.996561
650	BEBIDAS ANALCOHOLICAS	Bebida sabor coco	10.00	0.00	0.00	2.50	0.00	97.20	0.30	2.00	0.00	0.08	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:12:12.996561
651	BEBIDAS ANALCOHOLICAS	Concentrado de naranja	60.00	0.58	0.20	13.96	0.30	85.00	0.26	10.70	11.00	0.30	19.00	0.00	0.00	0.00	40.00	2026-05-03 18:12:12.996561
652	BEBIDAS ANALCOHOLICAS	Concentrado de damasco	63.00	0.84	0.30	14.12	2.40	84.00	10.00	10.80	17.00	0.90	8.00	0.00	0.00	0.00	9.00	2026-05-03 18:13:16.76449
653	BEBIDAS ANALCOHOLICAS	Café sin azúcar (infusión)	13.00	0.20	0.10	2.70	0.00	96.40	0.60	5.20	5.00	0.32	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:13:16.76449
654	BEBIDAS ANALCOHOLICAS	Horchata con almendra	79.00	1.68	1.10	15.71	0.00	80.50	1.00	15.30	23.20	1.00	1.90	0.00	0.00	0.00	0.26	2026-05-03 18:13:16.76449
655	BEBIDAS ANALCOHOLICAS	Horchata con coco	83.00	1.56	1.50	15.72	0.00	80.50	0.77	14.30	19.60	1.25	1.10	0.00	0.00	0.00	0.24	2026-05-03 18:13:16.76449
656	BEBIDAS ANALCOHOLICAS	Jugo natural de maracuyá	45.00	0.60	0.10	10.30	0.02	88.01	0.20	13.10	33.80	0.37	17.50	0.00	0.00	0.00	22.01	2026-05-03 18:13:16.76449
657	BEBIDAS ANALCOHOLICAS	Jugo natural naranja	35.00	0.40	0.00	8.29	0.01	91.10	0.30	11.10	13.00	0.21	6.40	0.00	0.00	0.00	51.86	2026-05-03 18:13:16.76449
658	BEBIDAS ANALCOHOLICAS	Jugo natural de piña	46.00	0.22	0.00	11.36	0.02	88.02	0.41	14.10	20.90	0.03	5.40	0.00	0.00	0.00	9.20	2026-05-03 18:13:16.76449
659	BEBIDAS ANALCOHOLICAS	Jugo natural de durazno	35.00	0.18	0.00	8.69	0.02	91.05	0.08	5.60	11.10	0.00	4.50	0.00	0.00	0.00	11.50	2026-05-03 18:13:16.76449
660	BEBIDAS ANALCOHOLICAS	Jugo natural de guinda	28.00	0.10	0.00	6.80	0.02	95.00	0.10	11.40	10.10	0.00	3.40	0.00	0.00	0.00	10.20	2026-05-03 18:13:16.76449
661	BEBIDAS ANALCOHOLICAS	Jugo natural de damasco	20.00	0.12	0.10	4.56	0.02	95.20	0.20	10.70	12.10	0.10	20.10	0.00	0.00	0.00	8.21	2026-05-03 18:13:16.76449
662	BEBIDAS ANALCOHOLICAS	Jugo natural pomelo	37.00	0.27	0.00	9.03	0.02	90.40	0.31	12.40	12.30	0.06	1.00	0.00	0.00	0.00	20.60	2026-05-03 18:16:57.956678
663	BEBIDAS ANALCOHOLICAS	Jugo de uva	44.00	0.22	0.00	10.66	0.01	85.02	0.10	10.00	11.10	0.14	1.00	0.00	0.00	0.00	2.71	2026-05-03 18:16:57.956678
664	BEBIDAS ANALCOHOLICAS	Jugo de naranja mandarina y limón	12.00	0.00	0.00	2.90	0.02	97.00	0.07	10.20	10.10	0.30	0.00	0.00	0.00	0.00	3.98	2026-05-03 18:16:57.956678
665	BEBIDAS ANALCOHOLICAS	Jugo de manzana c/ suero de leche	52.00	0.51	0.41	11.66	0.00	85.72	0.02	11.60	33.40	0.00	0.00	0.00	0.00	0.00	1.31	2026-05-03 18:16:57.956678
666	BEBIDAS ANALCOHOLICAS	Jugo de naranja c/suero de leche	47.00	1.06	0.08	10.42	0.00	87.74	0.14	10.20	34.60	0.00	0.00	0.00	0.00	0.00	1.42	2026-05-03 18:16:57.956678
667	BEBIDAS ANALCOHOLICAS	Nectar de manzana	43.00	0.08	0.00	10.60	0.03	89.08	0.20	6.50	7.20	0.02	0.00	0.00	0.00	0.00	2.30	2026-05-03 18:16:57.956678
668	BEBIDAS ANALCOHOLICAS	Nectar maracuya	59.00	0.65	0.13	13.77	0.02	85.21	0.24	13.00	31.30	0.41	38.50	0.00	0.00	0.00	23.89	2026-05-03 18:16:57.956678
669	BEBIDAS ANALCOHOLICAS	Nectar de mango	43.00	0.20	0.00	10.50	0.00	89.00	0.10	8.00	0.00	0.00	20.00	0.00	0.00	0.00	4.00	2026-05-03 18:16:57.956678
670	BEBIDAS ANALCOHOLICAS	Nectar de naranja	52.00	0.56	0.00	12.35	0.25	86.70	0.39	13.20	14.00	0.23	8.69	0.00	0.00	0.00	8.51	2026-05-03 18:16:57.956678
671	BEBIDAS ANALCOHOLICAS	Nectar de piña	43.00	0.20	0.00	10.60	0.00	89.00	0.10	2.10	0.00	0.00	0.00	0.00	0.00	0.00	2.00	2026-05-03 18:16:57.956678
672	BEBIDAS ANALCOHOLICAS	Nectar de pomelo	51.00	0.31	0.00	12.41	0.23	86.90	0.38	13.20	13.70	0.10	1.68	0.00	0.00	0.00	21.46	2026-05-03 18:16:57.956678
673	BEBIDAS ANALCOHOLICAS	Nectar de tumbo	36.00	0.10	0.00	9.00	0.00	90.00	0.10	6.80	10.10	0.02	5.10	0.00	0.00	0.00	3.00	2026-05-03 18:16:57.956678
674	BEBIDAS ANALCOHOLICAS	Nectar de pera	40.00	0.10	0.00	9.97	0.04	90.80	0.07	1.20	1.00	0.12	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:16:57.956678
675	BEBIDAS ANALCOHOLICAS	Nectar de ciruela	59.00	0.30	0.00	14.40	0.00	89.50	0.07	0.20	53.00	0.04	0.00	0.00	0.00	0.00	4.50	2026-05-03 18:16:57.956678
676	BEBIDAS ANALCOHOLICAS	Nectar de durazno	58.00	0.20	0.00	14.40	0.29	85.20	0.20	7.80	12.50	0.12	5.68	0.00	0.00	0.00	12.11	2026-05-03 18:16:57.956678
677	BEBIDAS ANALCOHOLICAS	Nectar de damasco	50.00	0.30	0.00	12.17	0.12	86.10	1.23	11.20	16.30	0.12	23.10	0.00	0.00	0.00	12.69	2026-05-03 18:16:57.956678
678	BEBIDAS ANALCOHOLICAS	Nectar de limón	40.00	0.10	0.00	10.00	0.00	89.00	0.10	7.00	11.00	1.00	0.00	0.00	0.00	0.00	10.02	2026-05-03 18:16:57.956678
679	BEBIDAS ANALCOHOLICAS	Nectar de tamarindo	49.00	0.42	0.00	11.90	0.00	88.40	0.10	2.00	3.00	0.07	0.00	0.00	0.00	0.00	0.80	2026-05-03 18:16:57.956678
680	BEBIDAS ANALCOHOLICAS	Mate de coca (Infusion)	4.00	0.18	0.00	0.88	0.00	98.78	0.16	35.90	2.20	1.27	2.70	0.00	0.00	0.00	0.63	2026-05-03 18:16:57.956678
681	BEBIDAS ANALCOHOLICAS	Refresco de mokonchinche	16.00	0.04	0.01	3.85	0.00	96.00	0.10	0.00	3.00	0.80	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:16:57.956678
682	BEBIDAS ANALCOHOLICAS	Refresco de majo	115.00	1.00	4.90	16.80	0.00	77.00	0.30	8.60	2.00	1.50	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:17:51.357343
683	BEBIDAS ANALCOHOLICAS	Refresco de mani (chicha)	52.00	0.88	0.28	11.54	0.00	89.85	0.01	3.00	4.00	1.00	0.00	0.30	0.09	0.27	0.00	2026-05-03 18:17:51.357343
684	BEBIDAS ANALCOHOLICAS	Refresco lacteo yokul con naranja	60.00	4.49	1.15	7.80	0.00	86.41	0.15	0.00	65.80	1.40	50.41	0.00	0.00	0.00	1.43	2026-05-03 18:17:51.357343
685	BEBIDAS ANALCOHOLICAS	Refresco lacteo yokul sabor vainilla	50.00	1.00	0.90	9.50	0.00	88.00	0.60	33.00	13.00	1.33	7.00	0.00	0.00	0.00	2.00	2026-05-03 18:17:51.357343
686	BEBIDAS ANALCOHOLICAS	Te infusión	7.00	0.12	0.42	0.66	0.00	96.70	0.10	5.40	5.20	0.32	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:17:51.357343
687	BEBIDAS ANALCOHOLICAS	Te verde infusión	5.00	0.16	0.36	0.35	0.00	99.00	0.13	8.00	9.00	0.80	0.00	0.00	0.04	0.11	0.00	2026-05-03 18:17:51.357343
688	BEBIDAS ANALCOHOLICAS	Trimate infusion	5.00	0.37	0.00	0.85	0.00	98.50	0.28	1.50	0.30	0.54	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:17:51.357343
689	BEBIDAS ALCOHOLICAS	Bebida malta de cebada	51.00	1.62	1.90	6.95	0.00	89.38	0.15	2.00	15.00	0.33	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:17:51.357343
690	BEBIDAS ALCOHOLICAS	Bicervecina 4%	69.00	0.62	0.00	9.27	0.00	90.00	0.09	2.50	17.00	0.91	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:17:51.357343
691	BEBIDAS ALCOHOLICAS	Cerveza 4%*	48.00	0.21	0.00	4.72	0.00	95.01	0.07	2.10	21.30	0.20	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:17:51.357343
692	BEBIDAS ALCOHOLICAS	Cerveza Pilsener 4%	60.00	0.15	0.00	7.75	0.00	92.00	0.10	2.20	13.60	0.27	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:17:51.357343
693	BEBIDAS ALCOHOLICAS	Cerveza Pilsener extra 45%	59.00	0.40	0.00	7.50	0.00	92.00	0.10	0.00	6.20	0.27	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:17:51.357343
694	BEBIDAS ALCOHOLICAS	Chicha de maiz	17.00	0.58	0.21	3.27	0.00	95.66	0.28	12.00	25.00	0.60	0.00	0.04	0.15	0.24	0.00	2026-05-03 18:17:51.357343
695	BEBIDAS ALCOHOLICAS	Chica de maíz (garapiña)	19.00	0.48	0.21	3.75	0.00	95.33	0.23	12.00	22.00	0.70	0.00	0.02	0.10	0.08	0.00	2026-05-03 18:17:51.357343
696	BEBIDAS ALCOHOLICAS	Vino oparto	102.00	0.50	0.00	25.04	0.00	74.20	0.26	12.00	26.00	1.62	0.00	0.00	0.00	0.11	0.00	2026-05-03 18:17:51.357343
697	BEBIDAS ALCOHOLICAS	Vino tinto	76.00	0.20	0.00	0.00	0.00	90.00	0.25	8.40	16.44	0.60	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:17:51.357343
698	BEBIDAS ALCOHOLICAS	Licor de huevo	168.00	4.30	4.00	28.62	0.00	62.49	0.59	85.00	115.40	1.08	263.00	0.00	0.00	0.93	0.00	2026-05-03 18:17:51.357343
699	HUEVOS	Clara de huevo gallina criolla	45.00	10.85	0.22	0.00	0.00	89.11	0.59	15.00	19.00	1.00	0.00	0.05	0.10	0.08	0.00	2026-05-03 18:17:51.357343
700	HUEVOS	Clara de huevo de gallina de granja	53.00	10.88	0.12	2.14	0.00	86.27	0.59	12.00	18.00	1.10	0.00	0.04	0.18	0.07	0.00	2026-05-03 18:17:51.357343
701	HUEVOS	Huevo entero de codorniz	300.00	10.71	10.07	41.71	0.00	36.50	1.01	70.00	144.00	3.60	95.00	0.09	0.26	0.19	0.00	2026-05-03 18:17:51.357343
702	HUEVOS	Huevo entero de gallina de granja	132.00	13.52	7.50	2.49	0.00	75.64	0.85	74.00	161.00	3.40	134.00	0.10	0.23	0.11	0.00	2026-05-03 18:19:33.234511
703	HUEVOS	Huevo entero de gallina criolla	157.00	12.79	10.47	2.90	0.00	72.83	1.01	70.00	181.00	3.10	237.00	0.11	0.30	0.16	0.00	2026-05-03 18:19:33.234511
704	HUEVOS	Huevo entero de ganso	206.00	15.33	16.06	0.00	0.00	68.65	1.05	85.00	242.00	4.50	90.00	0.04	0.30	0.46	0.00	2026-05-03 18:19:33.234511
705	HUEVOS	Huevo entero de pato	178.00	12.52	12.85	3.18	0.00	70.54	0.91	70.00	207.00	3.90	84.00	0.25	0.21	0.36	0.00	2026-05-03 18:19:33.234511
706	HUEVOS	Huevo entero de pavo	314.00	14.32	15.86	28.41	0.00	40.59	0.92	77.00	136.00	3.10	300.00	0.12	0.33	0.46	0.00	2026-05-03 18:19:33.234511
707	HUEVOS	Huevo de pío (avestruz)	56.00	10.88	0.94	0.90	0.00	86.53	0.75	62.00	99.00	1.10	88.00	0.06	0.20	0.77	0.00	2026-05-03 18:19:33.234511
708	HUEVOS	Huevo entero de tortuga de río	397.00	29.03	24.82	14.27	0.00	27.36	4.52	756.00	199.00	3.60	122.00	0.24	0.21	0.16	0.00	2026-05-03 18:19:33.234511
709	HUEVOS	Yema de huevo de gallina criolla	303.00	15.54	24.87	4.17	0.00	53.89	1.53	132.00	409.00	8.10	473.00	0.10	0.17	0.11	0.00	2026-05-03 18:19:33.234511
710	HUEVOS	Yema de huevo de granja	309.00	15.19	26.47	2.44	0.00	54.43	1.47	130.00	405.00	8.60	294.00	0.11	0.30	0.11	0.00	2026-05-03 18:19:33.234511
711	PRODUCTOS AZUCARADOS	Azúcar granulada refinada	399.00	0.00	0.00	99.79	0.00	0.11	0.10	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-03 18:19:33.234511
712	PRODUCTOS AZUCARADOS	Azúcar morena	380.00	0.20	0.30	94.01	0.00	5.20	0.31	44.50	2.00	1.56	0.10	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
713	PRODUCTOS AZUCARADOS	Carne de membrillo	326.00	0.88	0.29	79.91	1.98	18.73	0.19	21.10	43.50	4.30	24.00	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
714	PRODUCTOS AZUCARADOS	Caramelo blando	400.00	0.01	2.90	93.57	0.00	3.36	0.16	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
715	PRODUCTOS AZUCARADOS	Caramelo duro	400.00	0.05	0.10	99.71	0.00	0.04	0.10	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
716	PRODUCTOS AZUCARADOS	Caramelo masticable con calcio	419.00	0.06	5.43	92.37	0.00	2.04	0.10	521.70	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
717	PRODUCTOS AZUCARADOS	Caramelo surtido con relleno	393.00	0.00	0.00	98.23	0.00	1.77	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
718	PRODUCTOS AZUCARADOS	Chancaca	343.00	0.00	0.00	85.86	0.00	13.64	0.60	45.00	5.30	2.40	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
719	PRODUCTOS AZUCARADOS	Chupagol caramelo (paleta)	395.00	0.00	0.00	98.67	0.00	1.33	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
720	PRODUCTOS AZUCARADOS	Leche condensada	330.00	7.92	8.20	56.18	0.00	26.10	1.60	280.01	255.60	0.22	93.30	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
721	PRODUCTOS AZUCARADOS	Manjar blanco	285.00	7.74	3.25	56.20	0.00	31.15	1.66	280.00	193.00	0.40	10.00	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
722	PRODUCTOS AZUCARADOS	Manjar de quinua	331.00	4.04	1.11	76.16	0.00	18.23	0.46	90.52	194.70	2.56	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:50:11.264816
723	PRODUCTOS AZUCARADOS	Mermelada de naranja	286.00	0.88	0.15	70.31	0.54	28.37	0.29	22.00	10.00	1.10	5.00	0.02	0.24	1.05	4.00	2026-05-05 11:50:11.264816
724	PRODUCTOS AZUCARADOS	Mermelada de ciruelas	317.00	1.50	0.08	77.66	0.39	20.60	0.16	14.00	11.00	1.00	17.00	0.04	0.31	1.07	1.00	2026-05-05 11:50:11.264816
725	PRODUCTOS AZUCARADOS	Mermelada de damasco	288.00	1.39	0.04	70.41	0.61	27.81	0.35	8.00	12.00	1.00	0.04	0.11	0.90	1.00	1.00	2026-05-05 11:50:11.264816
726	PRODUCTOS AZUCARADOS	Mermelada de frutilla	289.00	1.28	0.54	69.76	0.77	28.19	0.23	23.00	16.00	1.50	28.00	0.05	0.27	1.65	1.00	2026-05-05 11:50:11.264816
727	PRODUCTOS AZUCARADOS	Mermelada de mandarina	315.00	0.75	0.11	77.72	0.38	31.28	0.14	22.00	7.00	0.10	8.00	0.02	0.19	1.21	3.00	2026-05-05 11:50:11.264816
728	PRODUCTOS AZUCARADOS	Mermelada de manzana	274.00	0.39	0.15	67.77	0.64	31.51	0.18	15.00	9.00	0.90	36.00	0.03	0.13	1.87	1.00	2026-05-05 11:50:11.264816
729	PRODUCTOS AZUCARADOS	Mermelada de maracuyá	255.00	0.73	1.00	60.76	0.19	37.10	0.41	69.40	17.80	0.70	25.80	0.03	0.02	0.20	5.00	2026-05-05 11:50:11.264816
730	PRODUCTOS AZUCARADOS	Mermelada de rosas	146.00	0.54	0.50	34.83	1.50	63.70	0.43	72.00	8.50	0.61	23.16	0.04	0.02	0.00	18.62	2026-05-05 11:50:11.264816
731	PRODUCTOS AZUCARADOS	Mermelada de uvas	283.00	0.94	0.36	68.96	0.63	29.53	0.21	34.00	9.00	1.90	4.00	0.03	0.14	1.40	2.00	2026-05-05 11:50:11.264816
732	PRODUCTOS AZUCARADOS	Mermelada de durazno	284.00	1.16	0.05	69.78	0.61	28.80	0.21	13.00	13.00	0.80	17.00	0.03	8.00	1.10	3.00	2026-05-05 11:50:11.264816
733	PRODUCTOS AZUCARADOS	Mermelada de guayabas	258.00	0.69	0.16	63.57	0.45	35.30	0.28	16.00	9.00	0.60	20.00	0.02	0.15	0.80	2.00	2026-05-05 11:50:11.264816
734	PRODUCTOS AZUCARADOS	Mermelada de guindas	309.00	0.47	0.01	76.83	0.49	22.29	0.40	15.00	12.00	0.90	13.00	0.03	0.20	1.00	3.00	2026-05-05 11:50:11.264816
735	PRODUCTOS AZUCARADOS	Mermelada de higos	234.00	1.59	0.15	56.68	0.42	41.24	0.34	36.00	15.00	1.70	2.00	0.03	0.18	0.90	1.00	2026-05-05 11:50:11.264816
736	PRODUCTOS AZUCARADOS	Mermelada de papaya	311.00	0.63	0.16	76.66	0.66	22.24	0.31	18.00	17.00	1.90	10.00	0.04	0.20	1.30	1.00	2026-05-05 11:55:00.81317
737	PRODUCTOS AZUCARADOS	Mermelada de piña	308.00	0.62	0.11	76.09	0.54	22.99	0.19	20.00	8.00	1.20	10.00	0.04	0.18	1.37	1.00	2026-05-05 11:55:00.81317
738	PRODUCTOS AZUCARADOS	Miel de abeja con propóleo	253.00	1.43	0.91	59.70	0.00	37.56	0.40	33.20	14.10	4.01	6.80	0.00	0.00	0.00	3.88	2026-05-05 11:55:00.81317
739	PRODUCTOS AZUCARADOS	Miel de abeja	348.00	3.00	0.00	83.90	0.00	15.50	0.30	22.00	14.00	0.08	0.00	0.02	0.03	0.08	2.00	2026-05-05 11:55:00.81317
740	PRODUCTOS AZUCARADOS	Miel de caña	281.00	0.50	0.30	69.19	0.00	28.20	1.81	72.50	48.40	1.20	0.00	0.02	0.07	0.24	4.50	2026-05-05 11:55:00.81317
741	MICELANEOS	Alimento con chocolate y quinua	455.00	14.64	12.59	70.79	0.00	0.68	1.30	158.92	481.00	10.80	9.54	0.00	0.00	0.00	16.34	2026-05-05 11:55:00.81317
742	MICELANEOS	Barra de chocolate c/almendras	509.00	12.12	43.93	16.37	0.00	26.70	0.88	56.60	161.34	2.90	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
743	MICELANEOS	Barra de chocolate c/pasas almendras maní	489.00	9.60	22.40	62.21	0.76	1.09	1.54	127.70	165.30	2.36	12.26	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
744	MICELANEOS	Cacao semillas	579.00	12.98	42.36	36.47	9.58	4.60	3.59	124.30	439.00	4.01	16.70	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
745	MICELANEOS	Chocolate cobertura semi amargo	505.00	10.92	22.66	64.32	0.00	2.52	1.59	302.60	265.50	3.02	23.30	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
746	MICELANEOS	Chocolate cobertura bloque	509.00	10.39	23.56	63.86	0.00	2.64	1.55	348.20	274.30	3.10	24.10	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
747	MICELANEOS	Chocolate con leche de cobertura	455.00	10.81	14.44	70.36	0.00	2.57	1.82	371.00	247.80	1.92	25.00	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
748	MICELANEOS	Chocolate de cobertura para helados	632.00	5.11	47.25	46.53	0.00	0.32	1.79	45.60	117.20	1.59	11.20	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
749	MICELANEOS	Chocolate en barra con azúcar	473.00	3.81	17.40	75.23	0.00	2.06	1.50	41.10	154.20	2.83	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
750	MICELANEOS	Chocolate amargo	489.00	4.45	20.70	71.13	0.00	2.32	1.23	97.40	157.80	4.11	6.87	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
751	MICELANEOS	Cocoa en polvo	449.00	20.51	15.69	56.49	0.00	1.80	5.51	181.50	615.10	5.01	0.00	0.21	0.29	2.98	15.60	2026-05-05 11:55:00.81317
752	MICELANEOS	Cocoa en pasta	452.00	30.91	18.85	39.61	5.36	3.80	6.83	171.00	1156.00	10.20	0.00	0.18	0.49	1.87	2.00	2026-05-05 11:55:00.81317
753	MICELANEOS	Harina de sémola lacteada	384.00	11.06	6.22	70.88	1.71	9.69	2.15	52.00	373.00	6.10	0.00	0.20	0.21	0.00	0.00	2026-05-05 11:55:00.81317
754	MICELANEOS	Insuflado (maíz y soya)	440.00	20.93	11.90	62.24	2.53	2.93	2.00	114.00	246.00	7.65	9.40	0.11	0.27	1.64	0.00	2026-05-05 11:55:00.81317
755	MICELANEOS	Insuflado de quinua con miel	404.00	8.67	5.60	79.73	2.00	3.00	3.00	79.00	128.00	1.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
756	MICELANEOS	Insuflado quinua trigo miel de caña	392.00	6.12	2.40	86.58	1.68	4.38	0.52	223.00	194.00	3.20	17.70	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
757	MICELANEOS	Insuflado de trigo con azúcar	371.00	5.50	1.16	84.60	2.60	7.12	1.62	52.30	200.70	1.08	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
758	MICELANEOS	Lagua comercial	353.00	8.84	3.33	71.94	3.04	6.43	9.46	38.00	157.00	6.40	0.00	0.12	0.27	4.34	0.00	2026-05-05 11:55:00.81317
759	MICELANEOS	Levadura fresca de cerveza	63.00	13.47	0.32	1.56	0.00	83.43	1.22	85.00	254.00	3.40	11.00	0.36	1.04	0.40	0.00	2026-05-05 11:55:00.81317
760	MICELANEOS	Levadura fresca para pan	113.00	13.35	0.33	14.16	0.00	70.58	1.61	20.00	246.70	2.30	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:55:00.81317
761	MICELANEOS	Levadura seca	359.00	41.62	1.21	45.51	5.84	7.21	4.45	47.00	763.00	9.80	0.00	0.84	10.00	2.86	0.00	2026-05-05 11:55:00.81317
762	MICELANEOS	Licor de cacao en pasta	580.00	7.04	39.55	49.03	0.00	1.40	2.98	151.24	42.90	7.60	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:59:47.548726
763	MICELANEOS	Musli andino	386.00	12.39	2.97	77.55	2.44	5.88	1.21	153.50	187.00	7.22	8.17	0.00	0.00	0.00	0.00	2026-05-05 11:59:47.548726
764	MICELANEOS	Mezcla de maní y arroz p/sopa	570.00	7.31	40.03	45.13	0.00	6.33	1.20	147.83	236.33	3.15	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:59:47.548726
765	MICELANEOS	Palitos nutritivos c/h trigo y tarhui	416.00	4.39	5.70	86.71	0.00	1.76	1.44	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:59:47.548726
766	MICELANEOS	Pasankalla	390.00	9.33	4.14	78.73	2.00	6.90	0.90	80.00	144.00	3.20	0.00	0.00	0.00	1.54	0.00	2026-05-05 11:59:47.548726
767	MICELANEOS	Pudin polvo	400.00	5.05	1.73	91.12	0.00	0.68	1.42	39.00	1.30	1.60	5.30	0.00	0.00	0.22	0.00	2026-05-05 11:59:47.548726
768	MICELANEOS	Snack en base a quinua	528.00	4.38	29.47	61.25	2.74	2.10	2.89	76.80	381.60	5.86	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:59:47.548726
769	MICELANEOS	Sucedáneo de café	358.00	21.26	3.96	59.43	0.00	4.13	11.22	165.30	152.30	10.30	9.61	0.00	0.00	0.00	0.00	2026-05-05 11:59:47.548726
770	MICELANEOS	Sultana (cáscara de café)	321.00	7.46	0.85	70.99	15.50	16.07	2.63	33.50	191.00	8.50	0.00	0.11	0.35	2.00	0.00	2026-05-05 11:59:47.548726
771	MICELANEOS	Té de zanahoria deshidratada	379.00	3.95	0.51	89.72	15.14	3.62	2.20	59.30	689.00	2.90	1186.00	0.30	0.22	2.45	0.00	2026-05-05 11:59:47.548726
772	MICELANEOS	Turrón almendras y avellana	634.00	15.52	50.57	29.22	8.02	2.34	2.53	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:59:47.548726
773	MICELANEOS	Turrón de cañahua miel y pasas	423.00	10.79	8.70	75.35	9.21	4.26	0.90	102.40	186.39	8.39	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:59:47.548726
774	MICELANEOS	Turrón de amaranto c/miel	423.00	13.38	8.70	72.83	2.65	3.29	1.80	133.07	402.18	6.54	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:59:47.548726
775	MICELANEOS	Turrón de quinua chocolate y leche	538.00	4.74	31.25	59.44	2.75	2.64	1.14	170.32	175.41	1.46	0.00	0.00	0.00	0.00	0.00	2026-05-05 11:59:47.548726
776	MICELANEOS	Tojori con harina de tarhui 20%	393.00	7.50	5.34	78.63	3.07	7.33	1.20	84.14	114.02	7.20	0.00	0.19	0.14	5.00	0.00	2026-05-05 11:59:47.548726
777	MICELANEOS	Trigo insuflado sabor miel de abeja	385.00	9.69	2.10	81.89	3.60	5.33	1.42	66.30	303.30	2.81	0.00	1.34	0.08	0.00	0.00	2026-05-05 11:59:47.548726
778	MICELANEOS	Semilla de girasol	587.00	23.10	45.40	21.58	3.95	5.80	4.12	102.00	799.86	7.69	5.91	1.92	0.22	6.57	0.00	2026-05-05 11:59:47.548726
779	ALIMENTOS NATIVOS	Achachayru	74.00	1.39	0.84	15.23	0.50	80.97	1.57	0.00	0.00	0.00	19.06	0.04	0.40	1.27	0.00	2026-05-05 11:59:47.548726
780	ALIMENTOS NATIVOS	Achira	118.00	2.73	0.43	25.70	0.80	69.98	1.16	55.00	55.00	9.50	8.00	0.00	0.00	0.66	0.00	2026-05-05 12:02:51.955436
781	ALIMENTOS NATIVOS	Aguacaton	143.00	1.50	9.90	11.90	2.00	75.90	0.80	14.00	44.00	0.50	30.00	0.06	0.09	1.10	12.00	2026-05-05 12:02:51.955436
782	ALIMENTOS NATIVOS	Almidón de Jamachipeke	355.00	2.40	0.39	85.37	0.30	11.61	0.23	126.50	24.40	0.72	0.00	0.00	0.00	0.00	0.00	2026-05-05 12:02:51.955436
783	ALIMENTOS NATIVOS	Amañoque raíz	80.00	0.94	0.08	18.92	1.02	79.18	0.88	82.00	51.00	4.50	92.00	0.10	0.37	0.42	12.00	2026-05-05 12:02:51.955436
784	ALIMENTOS NATIVOS	Amañoque tallo	84.00	1.04	0.04	19.99	1.92	78.08	0.85	21.00	38.00	9.50	240.00	0.10	0.41	0.75	15.00	2026-05-05 12:02:51.955436
785	ALIMENTOS NATIVOS	Amaranto hojas	103.00	6.87	1.42	15.71	6.42	72.50	3.50	317.00	283.10	18.51	120.36	0.26	0.28	1.51	0.06	2026-05-05 12:02:51.955436
786	ALIMENTOS NATIVOS	Ayote	164.00	10.60	0.20	30.00	7.90	57.40	1.80	39.00	179.00	2.70	10.00	0.35	0.09	1.47	0.00	2026-05-05 12:02:51.955436
787	ALIMENTOS NATIVOS	Ayrampu rojo	74.00	11.79	0.38	5.88	0.18	80.83	1.12	54.00	0.00	2.90	0.00	0.00	0.00	0.00	0.40	2026-05-05 12:02:51.955436
788	ALIMENTOS NATIVOS	Ayrampu verde	43.00	6.02	0.35	4.05	2.91	89.10	0.48	38.60	0.00	2.70	0.00	0.00	0.00	0.00	8.16	2026-05-05 12:02:51.955436
789	ALIMENTOS NATIVOS	Caju pulpa con cáscara	55.00	0.78	0.67	11.35	2.70	86.91	0.29	0.00	0.00	0.00	42.00	0.00	0.00	0.00	3.50	2026-05-05 12:02:51.955436
790	ALIMENTOS NATIVOS	Carambola	31.00	0.59	0.36	6.26	0.64	91.23	1.56	22.40	0.40	99.23	237.00	0.00	0.00	0.00	37.45	2026-05-05 12:02:51.955436
791	ALIMENTOS NATIVOS	Chayri jugo concentrado	323.00	4.36	8.60	57.13	0.00	28.83	1.06	56.90	46.45	5.71	135.21	0.00	0.00	0.00	0.00	2026-05-05 12:02:51.955436
792	ALIMENTOS NATIVOS	Chipilin	72.00	7.10	1.00	8.70	1.90	81.80	1.40	248.00	74.00	4.90	384.56	0.33	0.52	2.02	112.00	2026-05-05 12:02:51.955436
793	ALIMENTOS NATIVOS	Chive dulce	366.00	2.45	0.90	92.01	2.20	3.60	1.04	115.00	43.00	6.90	5.45	0.00	0.00	0.00	1.50	2026-05-05 12:02:51.955436
794	ALIMENTOS NATIVOS	Chive fuerte	396.00	3.16	1.33	92.79	2.70	0.43	2.29	88.70	78.60	5.05	8.17	0.00	0.00	0.00	2.10	2026-05-05 12:02:51.955436
795	ALIMENTOS NATIVOS	Chive simple	391.00	3.06	0.21	94.29	2.20	1.56	0.88	59.20	32.40	8.16	13.62	0.00	0.00	0.00	2.11	2026-05-05 12:02:51.955436
796	ALIMENTOS NATIVOS	Churqui fruto	371.00	10.97	1.51	78.42	0.70	4.76	4.34	275.20	182.00	15.35	27.50	0.00	0.00	0.00	2.08	2026-05-05 12:02:51.955436
797	ALIMENTOS NATIVOS	Copiazu	22.00	0.00	0.50	3.40	1.90	73.20	22.00	23.00	42.00	0.80	0.00	0.18	0.06	1.18	9.00	2026-05-05 12:02:51.955436
798	ALIMENTOS NATIVOS	Fruto de palmera	333.00	2.50	12.54	52.65	38.30	31.00	1.31	19.34	61.20	0.94	1.36	0.00	0.00	0.00	2.22	2026-05-05 12:02:51.955436
799	ALIMENTOS NATIVOS	Guanabana	69.00	1.10	0.20	15.70	1.00	82.50	0.50	20.00	23.00	0.70	0.00	0.08	0.05	0.74	0.00	2026-05-05 12:02:51.955436
800	ALIMENTOS NATIVOS	Icaco	53.00	0.40	0.10	12.60	1.00	86.10	0.80	31.00	17.00	0.60	5.00	0.04	0.03	0.35	9.00	2026-05-05 12:05:08.42011
801	ALIMENTOS NATIVOS	Isaño	52.00	1.50	0.70	9.80	0.90	87.40	0.60	12.00	29.00	1.00	10.04	0.10	0.12	0.67	77.50	2026-05-05 12:05:08.42011
802	ALIMENTOS NATIVOS	Iguaguasu	92.00	4.05	0.89	17.00	1.40	75.42	1.24	168.20	9.60	5.24	5.45	0.00	0.00	0.00	12.02	2026-05-05 12:05:08.42011
803	ALIMENTOS NATIVOS	Jamachipake fresco	126.00	3.85	0.72	26.01	0.79	67.24	1.28	0.00	38.00	2.80	9.00	0.06	0.03	0.16	0.00	2026-05-05 12:05:08.42011
804	ALIMENTOS NATIVOS	Loroco	59.00	2.50	0.18	11.78	1.40	84.30	1.24	58.00	46.00	1.10	60.00	0.62	0.10	2.34	12.00	2026-05-05 12:05:08.42011
805	ALIMENTOS NATIVOS	Maracuyá	491.00	0.70	49.00	11.72	1.02	86.80	0.29	9.90	20.00	1.22	472.01	0.02	0.18	0.80	20.01	2026-05-05 12:05:08.42011
806	ALIMENTOS NATIVOS	Mistol	238.00	3.76	0.67	54.30	1.11	37.10	3.07	272.70	28.20	0.35	31.33	0.00	0.00	0.00	107.00	2026-05-05 12:05:08.42011
807	ALIMENTOS NATIVOS	Nokaraguara o coracore	70.00	3.22	5.06	2.95	1.01	92.65	1.02	137.90	0.00	0.75	133.52	0.00	0.00	0.00	1.76	2026-05-05 12:05:08.42011
808	ALIMENTOS NATIVOS	Palqui	400.00	34.87	9.85	42.99	3.56	7.05	5.24	88.00	299.00	6.70	0.00	0.00	0.00	3.08	2.00	2026-05-05 12:05:08.42011
809	ALIMENTOS NATIVOS	Paqui	368.00	5.24	1.28	82.86	14.52	6.39	3.23	210.00	84.00	5.50	17.00	0.16	0.16	0.90	1.00	2026-05-05 12:05:08.42011
810	ALIMENTOS NATIVOS	Pataste	81.00	2.00	0.20	17.80	0.40	79.00	1.00	7.00	34.00	0.80	0.00	0.05	0.03	0.90	19.00	2026-05-05 12:05:08.42011
811	ALIMENTOS NATIVOS	Piñuela	29.00	0.90	0.30	5.70	0.60	92.00	1.10	116.00	24.00	0.60	0.00	0.03	0.04	0.40	21.00	2026-05-05 12:05:08.42011
812	ALIMENTOS NATIVOS	Pitaya amarilla	57.00	0.52	0.10	13.58	0.75	85.40	0.40	9.90	15.70	0.44	0.00	0.02	0.05	0.29	4.90	2026-05-05 16:58:51.514601
813	ALIMENTOS NATIVOS	Pitahaya roja (fruto de cactus)	67.00	0.53	0.12	16.05	0.80	82.80	0.50	8.00	17.10	0.60	0.00	0.03	0.04	0.31	3.98	2026-05-05 16:58:51.514601
814	ALIMENTOS NATIVOS	Platanillo	167.00	2.40	0.10	39.00	1.90	57.20	1.30	20.00	24.00	3.20	0.00	0.08	0.03	0.70	9.00	2026-05-05 16:58:51.514601
815	ALIMENTOS NATIVOS	Tacaco	80.00	1.80	0.50	17.10	15.20	79.80	0.80	19.00	46.00	0.50	11.00	0.04	0.10	0.81	22.00	2026-05-05 16:58:51.514601
816	ALIMENTOS NATIVOS	Tapirato	57.00	1.25	0.25	12.55	0.60	85.50	0.45	17.00	18.00	0.70	0.00	0.04	0.03	0.30	19.00	2026-05-05 16:58:51.514601
817	ALIMENTOS NATIVOS	Total	138.00	3.11	2.49	25.73	2.25	66.65	2.02	102.60	83.30	1.34	566.57	0.80	0.30	0.90	40.54	2026-05-05 16:58:51.514601
818	ALIMENTOS NATIVOS	Yupuaroki	63.00	3.10	2.57	6.96	1.80	85.37	2.00	199.40	78.10	0.00	12.26	0.00	0.00	0.00	14.67	2026-05-05 16:58:51.514601
819	ALIMENTOS NATIVOS	Zapote	146.00	2.00	0.60	33.20	2.20	63.00	1.20	38.00	28.00	1.00	90.00	0.01	0.02	1.96	20.00	2026-05-05 16:58:51.514601
820	REGIMENES ESPECIALES	Chichi	373.00	52.12	6.90	25.65	8.49	6.38	8.95	256.00	636.00	184.20	37.00	0.30	0.16	1.52	3.00	2026-05-05 16:58:51.514601
821	REGIMENES ESPECIALES	Bebida lactea probiotica	38.00	1.33	0.41	7.36	0.00	90.10	0.80	35.30	12.70	3.60	0.00	0.03	0.03	0.46	21.60	2026-05-05 16:58:51.514601
822	REGIMENES ESPECIALES	Bebida para deportistas	30.00	0.00	0.00	7.47	0.00	92.49	0.04	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:00:14.777698
823	REGIMENES ESPECIALES	Bebida energetizante	45.00	0.00	0.00	11.29	0.00	88.67	0.04	11.40	0.00	0.00	0.00	0.00	0.00	0.00	2.37	2026-05-05 17:00:14.777698
824	REGIMENES ESPECIALES	Bebida estimulante y energetizante	34.00	0.01	0.00	8.48	0.00	91.46	0.05	3.40	0.00	0.70	0.00	0.00	0.00	0.00	1.27	2026-05-05 17:00:14.777698
825	REGIMENES ESPECIALES	Bebida hipotónica baja en sodio	391.00	0.14	0.72	96.11	0.00	0.31	2.72	91.00	143.25	0.77	38.15	0.00	0.00	0.00	0.00	2026-05-05 17:00:14.777698
826	REGIMENES ESPECIALES	Edulcorante de stevia	391.00	0.01	0.00	97.66	0.00	0.16	2.17	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:00:14.777698
827	REGIMENES ESPECIALES	Jalea real	160.00	2.20	6.25	23.84	0.00	65.92	1.79	179.90	400.00	2.48	39.48	0.00	0.00	5.70	12.03	2026-05-05 17:00:14.777698
828	REGIMENES ESPECIALES	Licor de coca	198.00	0.25	0.00	49.31	0.00	50.39	0.05	27.00	2.60	0.31	0.00	0.00	0.00	0.88	9.00	2026-05-05 17:00:14.777698
829	REGIMENES ESPECIALES	Licor de coca con miel	100.00	0.10	0.31	24.25	0.00	75.29	0.01	27.00	6.65	0.51	0.00	0.00	0.00	0.55	10.00	2026-05-05 17:00:14.777698
830	REGIMENES ESPECIALES	Malteada con spirulina	414.00	10.75	5.37	80.55	0.00	2.21	1.12	17.30	159.73	4.10	8.72	0.00	0.00	0.00	3.00	2026-05-05 17:00:14.777698
831	REGIMENES ESPECIALES	Mermelada con sacarina	157.00	4.44	0.58	33.49	0.00	60.47	1.02	73.09	42.68	5.38	0.00	0.00	0.00	0.00	6.12	2026-05-05 17:00:14.777698
832	REGIMENES ESPECIALES	Phasa	0.00	0.12	0.00	0.00	0.00	10.46	82.46	1121.00	63.00	728.90	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:01:45.169527
833	REGIMENES ESPECIALES	Polen natural	370.00	16.38	3.52	68.28	3.94	9.81	2.02	170.50	324.00	15.00	4337.00	0.00	0.00	0.00	8.81	2026-05-05 17:01:45.169527
834	REGIMENES ESPECIALES	Propóleo extracto líquido	137.00	16.82	3.41	9.76	0.00	70.00	0.02	14.72	0.00	12.00	46.32	0.00	0.00	0.00	1.49	2026-05-05 17:01:45.169527
835	REGIMENES ESPECIALES	Té sultanın adelgazante	344.00	8.20	0.62	76.38	1.80	12.40	2.49	43.60	193.53	9.77	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:01:45.169527
836	REGIMENES ESPECIALES	Té de hierbas adelgazante	344.00	6.25	1.86	75.56	0.29	7.23	9.10	769.50	236.10	52.29	452.38	0.00	0.00	0.00	5.33	2026-05-05 17:01:45.169527
837	REGIMENES ESPECIALES	Suplemento alimenticio TNT	374.00	2.56	1.49	87.67	0.00	2.62	5.66	847.20	511.07	21.33	771.50	0.00	0.00	0.00	31.12	2026-05-05 17:01:45.169527
838	REGIMENES ESPECIALES	Suplemento alimenticio SPIC	97.00	0.59	0.04	23.46	0.00	75.67	0.28	107.30	11.05	6.12	26.10	0.00	0.00	0.00	6.45	2026-05-05 17:01:45.169527
839	REGIMENES ESPECIALES	Suplemento alimenticio ALI	358.00	16.61	0.73	71.19	0.00	5.07	6.40	954.90	258.83	70.21	965.50	0.00	0.00	0.00	6.44	2026-05-05 17:01:45.169527
840	REGIMENES ESPECIALES	Suplemento alimenticio B. D	348.00	6.33	0.96	78.59	0.00	5.44	8.69	443.80	77.43	69.63	660.00	0.00	0.00	0.00	113.61	2026-05-05 17:01:45.169527
841	REGIMENES ESPECIALES	Suplemento alimenticio en tabletas	342.00	5.02	2.66	74.57	0.00	3.13	14.00	3086.30	2768.00	9.30	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:01:45.169527
842	REGIMENES ESPECIALES	Suplemento aliment, sabor durazno	382.00	2.77	2.01	88.32	0.00	2.27	4.63	1082.26	136.50	2.28	4.09	0.00	0.00	0.00	34.30	2026-05-05 17:03:12.993357
843	ALIMENTOS INFANTILES	Alimento infantil con chocolate	418.00	15.31	15.46	54.43	0.00	1.25	3.55	509.12	328.22	5.88	265.68	0.00	0.00	0.00	46.60	2026-05-05 17:03:12.993357
844	ALIMENTOS INFANTILES	Alimento fortificado "Milo"	418.00	11.87	8.70	73.06	0.00	2.32	4.05	528.69	544.27	6.89	29.56	0.00	0.00	0.00	20.48	2026-05-05 17:03:12.993357
845	ALIMENTOS INFANTILES	Alimento infantil "Nursoy"	500.00	13.71	23.12	59.35	0.00	0.89	2.93	284.00	357.00	8.06	68.13	0.00	0.00	0.00	23.71	2026-05-05 17:03:12.993357
846	ALIMENTOS INFANTILES	Alimento nutritivo "Enercal"	448.00	11.13	12.98	71.54	0.00	0.52	3.83	310.39	377.20	6.50	35.43	0.00	0.00	0.00	61.82	2026-05-05 17:03:12.993357
847	ALIMENTOS INFANTILES	Enriquecido lacteo c/cacao,quinua soya	432.00	16.19	11.48	65.87	0.00	3.16	3.30	404.50	425.75	88.35	28.61	0.00	0.00	0.00	6.97	2026-05-05 17:03:12.993357
848	ALIMENTOS INFANTILES	Enriquecido lacteo sabor chocolate	455.00	16.02	13.96	66.28	0.00	1.33	2.41	203.10	298.27	125.58	43.32	0.00	0.00	0.00	21.90	2026-05-05 17:03:12.993357
849	ALIMENTOS INFANTILES	Extensor de leche en polvo	458.00	11.59	14.88	69.38	0.00	2.01	2.14	313.70	278.28	88.35	19.58	0.00	0.00	0.00	9.67	2026-05-05 17:03:12.993357
850	ALIMENTOS INFANTILES	Formula infantil S-26	527.00	12.00	28.38	55.85	0.00	1.27	2.40	309.22	278.83	9.47	72.21	0.00	0.00	0.00	12.09	2026-05-05 17:03:12.993357
851	ALIMENTOS ESCOLARES	Galleta con h. cañahua y chocolate	416.00	12.70	9.99	68.94	1.99	4.56	3.81	825.00	598.00	15.00	24.00	0.00	0.00	0.00	7.00	2026-05-05 17:03:12.993357
852	ALIMENTOS ESCOLARES	Galletas con h. de maiz y soya	412.00	11.25	7.35	75.24	2.00	4.02	2.14	810.75	283.18	9.80	22.65	0.00	0.00	0.00	0.00	2026-05-05 17:05:05.02541
853	ALIMENTOS ESCOLARES	Galletas con h. de maiz y quinua	461.00	13.00	16.98	63.96	3.00	3.96	2.10	102.00	190.01	20.90	23.00	0.00	0.00	0.00	9.00	2026-05-05 17:05:05.02541
854	ALIMENTOS ESCOLARES	Galletas con h. de maiz sabor naranja	409.00	10.93	6.83	75.85	2.31	3.86	2.54	887.92	444.57	21.10	8.75	0.00	0.00	0.00	4.38	2026-05-05 17:05:05.02541
855	ALIMENTOS ESCOLARES	Leche en polvo con azúcar	422.00	10.89	7.01	78.78	0.00	1.31	2.02	235.00	440.00	0.40	12.55	0.00	0.00	0.00	6.20	2026-05-05 17:05:05.02541
856	ALIMENTOS ESCOLARES	Leche en polvo c/ h. de maiz, arroz. Soya	394.00	16.70	2.41	76.42	0.00	1.05	3.42	310.30	648.00	4.85	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:05:05.02541
857	ALIMENTOS ESCOLARES	Leche c/chocolate y almendras en polvo	418.00	11.34	6.22	79.26	0.00	1.19	1.99	121.60	175.34	14.73	0.00	0.00	0.00	0.00	6.47	2026-05-05 17:05:05.02541
858	ALIMENTOS ESCOLARES	Pan fortificado	353.00	11.00	9.00	57.00	1.66	20.00	1.00	67.00	172.00	2.00	26.00	0.00	0.00	0.00	0.00	2026-05-05 17:05:05.02541
859	ALIMENTOS ESCOLARES	Pan fortificado con harina de maiz	347.00	11.00	7.00	60.00	1.25	18.00	1.00	82.00	140.01	14.90	20.54	0.00	0.00	0.00	2.00	2026-05-05 17:05:05.02541
860	ALIMENTOS ESCOLARES	Pan c/h.de cañahua y cocoa	314.00	11.50	2.00	62.50	6.60	21.00	1.00	50.50	243.02	13.40	23.01	0.00	0.00	0.00	3.00	2026-05-05 17:05:05.02541
861	ALIMENTOS ESCOLARES	Pan de batalla con harina de trigo	316.00	15.27	3.69	55.49	2.30	23.21	2.34	58.77	207.20	11.30	25.89	0.00	0.00	0.00	3.04	2026-05-05 17:05:05.02541
862	ALIMENTOS ESCOLARES	Pan con centeno y queso	335.00	14.00	7.00	54.00	3.50	22.00	2.00	94.00	171.01	15.41	23.00	0.00	0.00	0.00	3.00	2026-05-05 17:09:47.705767
863	ALIMENTOS ESCOLARES	Pan con harina integral, maiz y anis	331.00	11.50	7.00	55.50	2.89	22.50	1.00	52.50	183.01	11.80	21.03	0.00	0.00	0.00	4.00	2026-05-05 17:09:47.705767
864	ALIMENTOS ESCOLARES	Pan con harina de maíz y soya	350.00	14.38	9.18	52.57	2.60	20.89	1.24	67.31	158.10	16.60	21.46	0.00	0.00	0.00	4.45	2026-05-05 17:09:47.705767
865	ALIMENTOS ESCOLARES	Sustituto lacteo en polvo	448.00	10.35	12.40	73.66	0.00	1.35	2.24	241.26	134.67	7.66	26.02	0.00	0.00	0.00	6.53	2026-05-05 17:09:47.705767
866	ALIMENTOS ESCOLARES	Sustituto lacteo con canela	437.00	10.19	10.50	75.47	0.00	1.32	2.52	226.97	174.95	4.60	34.06	0.00	0.00	0.00	50.36	2026-05-05 17:09:47.705767
867	ALIMENTOS ESCOLARES	Sustituto lacteo con chocolate	441.00	12.86	10.60	73.53	0.00	1.15	1.86	157.11	131.87	10.35	32.70	0.00	0.00	0.00	6.80	2026-05-05 17:09:47.705767
868	ALIMENTOS ESCOLARES	Sust. lacteo c/chocolate y almendras	449.00	37.13	11.34	49.67	0.00	0.17	1.69	52.49	253.64	14.01	223.45	0.00	0.00	0.00	27.12	2026-05-05 17:09:47.705767
869	ALIMENTOS ESCOLARES	Sustituto lacteo sabor coco	435.00	15.85	9.40	71.81	0.00	0.94	2.00	224.17	235.77	4.66	15.30	0.00	0.00	0.00	6.81	2026-05-05 17:09:47.705767
870	ALIMENTOS ESCOLARES	Sustitutos lacteo sabor vainilla	453.00	11.10	14.56	69.38	0.00	2.27	2.69	233.84	182.97	4.76	19.10	0.00	0.00	0.00	6.30	2026-05-05 17:09:47.705767
871	ALIMENTOS ESCOLARES	Suplemento alimenticio Mamilac	420.00	16.96	7.78	70.46	0.00	1.55	3.25	70.78	738.94	4.50	0.00	0.00	0.00	0.00	375.00	2026-05-05 17:09:47.705767
872	ALIMENTOS MANUFACTURADOS	Cafe tostado organico	209.00	14.30	5.20	26.20	0.00	5.30	1.40	102.60	194.50	4.74	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:11:07.895995
873	ALIMENTOS MANUFACTURADOS	Coco rallado	304.00	1.70	24.90	18.18	4.21	54.20	1.02	14.30	89.36	1.78	0.00	0.00	0.00	0.00	3.02	2026-05-05 17:11:07.895995
874	ALIMENTOS MANUFACTURADOS	Crema de esparragos sopa	423.00	7.62	9.22	77.27	0.86	3.91	1.98	98.80	130.20	1.09	3.49	0.00	0.00	0.82	0.44	2026-05-05 17:11:07.895995
875	ALIMENTOS MANUFACTURADOS	Crema de tomate sopa	416.00	7.33	8.22	78.26	0.98	4.21	1.98	68.90	62.40	1.96	2.27	0.00	0.00	1.35	0.22	2026-05-05 17:11:07.895995
876	ALIMENTOS MANUFACTURADOS	Flan en polvo	394.00	0.71	0.43	96.75	0.00	0.14	1.01	42.00	52.30	1.81	6.00	0.00	0.00	0.00	0.00	2026-05-05 17:11:07.895995
877	ALIMENTOS MANUFACTURADOS	Ketchup	149.00	2.74	0.12	34.34	0.00	60.20	2.61	22.30	33.60	2.91	226.30	0.04	0.07	1.50	1.00	2026-05-05 17:11:07.895995
878	ALIMENTOS MANUFACTURADOS	Gelatina sabor frambuesa	398.00	8.23	0.42	90.30	0.00	0.25	1.22	87.00	3.27	3.31	13.60	0.00	0.00	0.00	50.75	2026-05-05 17:11:07.895995
879	ALIMENTOS MANUFACTURADOS	Gelatina sabor cereza	397.00	11.95	0.00	87.24	0.00	0.40	1.01	35.90	2.60	1.41	21.80	0.00	0.00	0.19	44.32	2026-05-05 17:11:07.895995
880	ALIMENTOS MANUFACTURADOS	Gelatina sabor naranja	397.00	11.36	0.00	87.86	0.00	0.46	14.01	32.50	2.75	1.01	6.81	0.00	0.00	0.12	43.39	2026-05-05 17:11:07.895995
881	ALIMENTOS MANUFACTURADOS	Guarana en polvo	373.00	7.12	1.41	82.86	0.00	6.92	1.69	56.98	130.52	2.35	80.56	0.00	0.00	0.00	2.33	2026-05-05 17:11:07.895995
882	ALIMENTOS MANUFACTURADOS	Lagua de trigo deshidratada	407.00	7.98	8.22	75.30	2.37	5.62	3.05	108.30	323.50	8.73	170.00	0.00	0.00	0.00	0.48	2026-05-05 17:12:18.497173
883	ALIMENTOS MANUFACTURADOS	Lagua de verduras con aji	403.00	7.86	8.22	74.47	6.99	6.23	3.22	84.70	211.10	9.56	177.71	0.00	0.00	0.00	0.59	2026-05-05 17:12:18.497173
884	ALIMENTOS MANUFACTURADOS	Leche flukta con manzana y quinua	85.00	3.77	3.22	10.16	0.00	80.84	2.01	52.60	202.30	0.75	10.37	0.00	0.00	0.00	3.94	2026-05-05 17:12:18.497173
885	ALIMENTOS MANUFACTURADOS	Mayonesa	655.00	4.70	70.20	1.10	0.00	22.50	1.50	19.70	30.20	0.33	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:12:18.497173
886	ALIMENTOS MANUFACTURADOS	Mostaza	125.00	5.75	5.80	12.51	0.00	71.90	4.04	80.10	0.00	2.88	201.37	0.00	0.00	0.00	2.40	2026-05-05 17:12:18.497173
887	ALIMENTOS MANUFACTURADOS	Pure de manzanas	141.00	1.16	0.93	32.02	0.80	65.76	0.74	10.00	8.00	0.90	11.00	0.02	0.17	1.00	1.00	2026-05-05 17:12:18.497173
888	ALIMENTOS MANUFACTURADOS	Refresco horchata de coco	370.00	1.53	2.54	85.18	3.60	8.50	2.25	55.70	162.80	0.52	42.24	0.00	0.00	0.00	2.16	2026-05-05 17:12:18.497173
889	ALIMENTOS MANUFACTURADOS	Refresco instantáneo sabor durazno	391.00	0.00	0.00	97.73	0.00	0.05	2.22	0.00	0.00	0.00	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:12:18.497173
890	ALIMENTOS MANUFACTURADOS	Sopa de carne c/ arroz deshidratada	425.00	7.98	10.22	75.39	0.33	4.43	1.98	46.50	118.40	5.56	40.95	0.00	0.00	1.21	0.00	2026-05-05 17:12:18.497173
891	ALIMENTOS MANUFACTURADOS	Sopa de carne c/ fideo deshidratada	428.00	7.75	10.02	76.77	0.45	4.01	1.45	108.40	168.00	5.78	47.06	0.00	0.00	1.60	0.00	2026-05-05 17:12:18.497173
892	ALIMENTOS MANUFACTURADOS	Sopa de quinua deshidratada	424.00	8.64	9.95	74.88	2.14	4.36	2.35	216.00	138.00	5.69	76.30	0.00	0.00	1.45	6.10	2026-05-05 17:14:11.664897
893	ALIMENTOS MANUFACTURADOS	Sopa de habas deshidratada	423.00	8.23	9.97	75.02	9.41	4.55	2.23	48.43	179.49	5.72	25.88	0.00	0.00	0.00	0.00	2026-05-05 17:14:11.664897
894	ALIMENTOS MANUFACTURADOS	Sopa de pollo cifideo deshidratado	417.00	8.20	8.72	76.34	0.23	4.76	1.98	14.40	184.60	4.62	53.30	0.00	0.00	0.00	0.00	2026-05-05 17:14:11.664897
895	ALIMENTOS EN CONSERVAS	Atún al aceite	263.00	24.00	18.50	0.00	0.00	55.40	2.10	3.00	230.00	1.20	200.00	0.04	0.14	1.02	0.00	2026-05-05 17:14:11.664897
896	ALIMENTOS EN CONSERVAS	Duraznos al jugo mitades	105.00	1.13	0.04	25.00	1.35	73.58	0.25	12.00	15.00	0.80	37.00	0.02	0.21	1.03	3.40	2026-05-05 17:14:11.664897
897	ALIMENTOS EN CONSERVAS	Ensalada de frutas picadas	95.00	1.88	0.26	21.25	2.01	75.60	1.01	14.60	16.20	0.60	42.50	0.01	0.12	1.07	2.00	2026-05-05 17:14:11.664897
898	ALIMENTOS EN CONSERVAS	Frutillas al jugo	124.00	2.78	0.10	27.90	0.30	68.83	0.39	19.00	12.00	0.60	2.00	0.03	0.08	1.65	3.00	2026-05-05 17:14:11.664897
899	ALIMENTOS EN CONSERVAS	Guindas al jugo	116.00	2.88	0.10	25.99	0.10	70.71	0.32	17.00	3.00	1.70	19.00	0.02	0.06	1.78	2.00	2026-05-05 17:14:11.664897
900	ALIMENTOS EN CONSERVAS	Jugo de grape frut natural sin azúcar	43.00	0.63	0.20	9.74	0.12	89.15	0.28	15.00	23.00	0.70	7.00	0.02	0.14	0.66	30.00	2026-05-05 17:14:11.664897
901	ALIMENTOS EN CONSERVAS	Jugo concentrado de mandarina	54.00	0.60	0.10	12.77	0.13	86.22	0.31	17.20	17.20	0.35	109.30	0.00	0.00	0.00	52.31	2026-05-05 17:14:11.664897
902	ALIMENTOS EN CONSERVAS	Jugo de mandarina sin azúcar	43.00	0.69	0.19	9.67	0.12	89.27	0.18	13.00	11.00	0.40	20.00	0.94	0.11	0.99	23.50	2026-05-05 17:15:35.09758
903	ALIMENTOS EN CONSERVAS	Jugo de naranja filtrado	40.00	0.41	0.15	9.16	0.00	89.98	0.30	13.00	15.00	0.33	16.00	0.03	0.06	0.21	48.30	2026-05-05 17:15:35.09758
904	ALIMENTOS EN CONSERVAS	Jugo de Piña	84.00	0.41	0.17	20.25	0.12	78.74	0.43	13.00	15.00	0.70	6.00	0.04	0.09	1.23	5.00	2026-05-05 17:15:35.09758
905	ALIMENTOS EN CONSERVAS	Jugo de Tomate	33.00	0.28	0.02	7.85	0.33	90.86	0.99	13.00	17.00	0.90	22.00	0.02	0.10	1.60	2.00	2026-05-05 17:15:35.09758
906	ALIMENTOS EN CONSERVAS	Jugo de Toronja	60.00	0.26	0.15	14.35	0.09	84.98	0.26	13.00	15.00	0.70	10.00	0.04	0.16	0.82	28.00	2026-05-05 17:15:35.09758
907	ALIMENTOS EN CONSERVAS	Jugo de tumbo	21.00	0.45	0.30	4.19	1.36	94.65	0.41	8.20	29.90	0.31	0.00	0.00	0.00	0.00	42.30	2026-05-05 17:15:35.09758
908	ALIMENTOS EN CONSERVAS	Manzanas al jugo	153.00	0.85	0.22	36.86	0.56	67.97	0.10	7.00	4.00	0.80	11.00	0.02	0.11	1.92	1.00	2026-05-05 17:15:35.09758
909	ALIMENTOS EN CONSERVAS	Papaya al jugo	98.00	0.83	0.08	23.55	0.47	75.29	0.25	15.00	8.00	0.80	14.00	0.02	0.28	0.70	0.00	2026-05-05 17:15:35.09758
910	ALIMENTOS EN CONSERVAS	Peras al jugo	113.00	0.19	0.02	28.11	0.72	70.53	0.15	11.00	7.00	0.70	18.00	0.02	0.07	4.12	3.00	2026-05-05 17:15:35.09758
911	ALIMENTOS EN CONSERVAS	Piñas al jugo rodajas	107.00	0.63	0.14	25.91	0.27	73.13	0.19	13.00	5.00	0.60	8.00	0.05	0.16	0.55	1.00	2026-05-05 17:15:35.09758
912	ALIMENTOS EN CONSERVAS	Sardina con salsa de tomate	211.00	17.80	14.80	1.60	0.00	63.10	2.70	380.00	400.00	4.10	0.00	0.01	0.17	53.00	0.00	2026-05-05 17:34:20.993594
913	ALIMENTOS EN CONSERVAS	Sardina en aceite	331.00	21.10	27.00	1.00	0.00	47.10	3.80	350.00	430.00	3.50	100.00	0.01	0.14	4.00	0.00	2026-05-05 17:34:20.993594
914	ALIMENTOS EN CONSERVAS	Segmentos de toronja al jugo	46.00	0.66	0.10	10.71	0.22	88.31	0.22	20.00	12.00	1.00	14.00	0.02	0.14	0.74	2.00	2026-05-05 17:34:20.993594
915	ALIMENTOS EN CONSERVAS	Uva blanca al jugo	156.00	1.03	1.07	35.50	0.40	67.15	0.25	12.00	14.00	0.50	46.00	0.01	0.10	0.74	3.00	2026-05-05 17:34:20.993594
916	ALIMENTOS PREPARADOS	Api con harina de tarhui	419.00	12.16	7.20	76.31	2.90	2.63	1.70	97.00	244.00	11.90	90.00	0.16	3.80	2.90	5.00	2026-05-05 17:34:20.993594
917	ALIMENTOS PREPARADOS	Carne vegetal con soya	468.00	17.00	20.16	54.76	0.42	5.35	2.73	199.30	339.60	21.40	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:34:20.993594
918	ALIMENTOS PREPARADOS	Carne de gluten con vegetales	429.00	13.00	14.26	62.04	1.31	4.12	3.28	108.40	216.90	9.37	29.00	0.00	0.00	5.65	0.94	2026-05-05 17:34:20.993594
919	ALIMENTOS PREPARADOS	Cuñape	328.00	11.32	11.66	44.36	0.97	30.64	2.02	260.00	189.00	3.26	0.00	0.30	0.12	1.67	0.00	2026-05-05 17:34:20.993594
920	ALIMENTOS PREPARADOS	Empanada de maiz	337.00	12.38	15.98	35.92	0.72	33.10	2.62	261.00	121.00	7.90	28.00	0.08	0.45	2.26	0.00	2026-05-05 17:34:20.993594
921	ALIMENTOS PREPARADOS	Empanada de queso	354.00	9.66	2.15	74.05	0.52	11.74	2.40	163.00	116.00	2.40	0.00	0.08	0.48	7.90	1.00	2026-05-05 17:34:20.993594
922	ALIMENTOS PREPARADOS	Gluten seco crudo	285.00	23.18	0.60	46.84	0.41	28.00	0.29	104.80	69.70	2.33	29.00	0.05	0.04	2.25	0.70	2026-05-05 17:35:48.047059
923	ALIMENTOS PREPARADOS	Gluten precocido	285.00	21.30	0.57	48.79	0.19	29.09	0.25	101.20	69.00	1.32	0.00	0.00	0.00	1.47	0.00	2026-05-05 17:35:48.047059
924	ALIMENTOS PREPARADOS	Llajhua deshidratada	379.00	2.67	1.32	89.15	4.90	5.41	1.45	60.00	75.30	3.44	0.00	0.05	0.16	0.29	19.00	2026-05-05 17:35:48.047059
925	ALIMENTOS PREPARADOS	Llaucha	244.00	10.62	1.63	46.82	0.44	39.42	1.51	131.00	98.00	3.50	0.00	0.07	0.16	2.54	0.00	2026-05-05 17:35:48.047059
926	ALIMENTOS PREPARADOS	Pastel con crema	368.00	7.38	8.37	65.79	0.10	27.24	1.22	115.00	218.00	3.50	42.00	0.06	0.23	3.52	0.00	2026-05-05 17:35:48.047059
927	ALIMENTOS PREPARADOS	Pastel para api	479.00	6.94	24.36	58.12	0.24	9.56	1.02	55.00	94.00	5.00	16.00	0.06	0.18	2.64	0.00	2026-05-05 17:35:48.047059
928	ALIMENTOS PREPARADOS	Postre de chocolate con leche	90.00	3.42	0.53	17.96	0.00	77.75	0.34	85.98	10.50	4.10	1.36	0.00	0.00	0.55	4.60	2026-05-05 17:35:48.047059
929	ALIMENTOS PREPARADOS	Postre de leche café y miel	101.00	3.53	0.28	20.98	0.00	75.00	0.21	71.30	14.30	4.00	0.00	0.00	0.00	0.67	3.60	2026-05-05 17:35:48.047059
930	ALIMENTOS PREPARADOS	Refresco de tarhui deshidratado	400.00	10.25	2.62	83.90	2.30	1.81	1.42	34.22	145.20	1.33	0.00	0.00	0.00	0.00	0.00	2026-05-05 17:35:48.047059
931	ALIMENTOS PREPARADOS	Salsa de soya	45.00	0.97	0.19	9.73	0.00	79.05	10.06	168.00	56.50	2.69	59.50	0.00	0.00	2.31	1.69	2026-05-05 17:35:48.047059
932	ALIMENTOS PREPARADOS	Tojort con harina de tarhui al 20%	393.00	13.26	5.34	72.87	3.07	7.33	1.20	84.14	114.00	7.20	54.00	0.19	0.14	5.00	1.00	2026-05-05 17:37:11.175338
933	ALIMENTOS PREPARADOS TIPICOS	Ají de acelga	105.00	3.88	3.30	15.01	0.72	76.33	1.48	55.00	51.00	2.70	215.00	0.04	0.10	2.03	1.00	2026-05-05 17:37:11.175338
934	ALIMENTOS PREPARADOS TIPICOS	Ají de achojcha	117.00	2.62	3.41	18.97	0.56	73.62	1.38	30.00	50.00	2.20	199.00	0.04	0.11	1.87	1.00	2026-05-05 17:37:11.175338
935	ALIMENTOS PREPARADOS TIPICOS	Ají de arroz	158.00	2.62	1.13	34.22	0.92	61.24	0.79	20.00	45.00	1.80	75.00	0.04	0.15	3.52	1.00	2026-05-05 17:37:11.175338
936	ALIMENTOS PREPARADOS TIPICOS	Ají de fideo	178.00	5.22	4.52	29.22	0.66	60.29	0.75	24.00	59.00	2.00	134.00	0.04	0.11	5.75	1.00	2026-05-05 17:37:11.175338
937	ALIMENTOS PREPARADOS TIPICOS	Ají de habas	131.00	4.46	2.08	23.54	0.72	68.66	1.26	66.00	49.00	7.20	92.00	0.06	0.15	4.30	0.00	2026-05-05 17:37:11.175338
938	ALIMENTOS PREPARADOS TIPICOS	Ají de lengua de res	433.00	15.44	41.30	0.00	0.00	58.51	1.31	19.00	106.00	3.20	56.00	0.03	0.22	2.94	0.00	2026-05-05 17:37:11.175338
939	ALIMENTOS PREPARADOS TIPICOS	Ají de papalisa	138.00	4.00	4.50	20.41	0.74	39.76	1.33	30.00	57.00	1.90	59.00	0.05	0.18	1.20	1.00	2026-05-05 17:37:11.175338
940	ALIMENTOS PREPARADOS TIPICOS	Ají de patas de cordero	166.00	6.62	7.79	17.35	0.60	66.70	1.54	32.00	42.00	1.70	170.00	0.03	0.13	2.42	1.00	2026-05-05 17:37:11.175338
941	ALIMENTOS PREPARADOS TIPICOS	Ají de patas de res	128.00	4.50	3.64	19.30	0.33	71.56	1.00	28.00	40.00	2.20	58.00	0.03	0.20	2.47	1.00	2026-05-05 17:37:11.175338
942	ALIMENTOS PREPARADOS TIPICOS	Ají de racacha	113.00	11.46	1.29	13.93	0.18	71.76	1.58	25.00	35.00	2.60	12.00	0.05	0.18	2.91	3.00	2026-05-05 17:38:28.111687
943	ALIMENTOS PREPARADOS TIPICOS	Ají de sangre de cordero	119.00	8.18	3.12	14.45	0.83	72.84	1.41	66.00	81.00	11.71	45.00	0.03	0.11	1.38	0.00	2026-05-05 17:38:28.111687
944	ALIMENTOS PREPARADOS TIPICOS	Ají de trigo mote	127.00	4.08	3.55	19.71	0.46	71.56	1.12	27.00	50.00	1.30	45.00	0.04	0.11	1.40	1.00	2026-05-05 17:38:28.111687
945	ALIMENTOS PREPARADOS TIPICOS	Albondigas de carne de res con arroz	160.00	10.82	5.63	16.62	0.34	65.61	1.32	41.00	70.00	2.50	74.00	0.06	0.15	3.18	0.00	2026-05-05 17:38:28.111687
946	ALIMENTOS PREPARADOS TIPICOS	Ají morado preparado	77.00	3.53	0.22	16.15	0.17	80.14	0.96	14.00	14.00	3.20	19.00	0.03	0.15	2.75	0.00	2026-05-05 17:38:28.111687
947	ALIMENTOS PREPARADOS TIPICOS	Arroz con leche	24.00	2.53	0.18	3.17	0.32	93.72	0.40	54.00	34.00	0.70	147.00	0.03	0.18	3.57	0.00	2026-05-05 17:38:28.111687
948	ALIMENTOS PREPARADOS TIPICOS	Brazuelo de cordero	191.00	20.34	6.01	13.89	0.54	58.54	1.22	37.00	91.00	3.60	803.00	0.06	0.27	2.31	1.00	2026-05-05 17:38:28.111687
949	ALIMENTOS PREPARADOS TIPICOS	Cabeza de cordero	105.00	6.66	4.36	9.86	0.50	77.54	1.58	51.00	63.00	2.20	102.00	0.06	0.19	1.37	0.00	2026-05-05 17:38:28.111687
950	ALIMENTOS PREPARADOS TIPICOS	Caldo ajiaco	148.00	18.56	8.18	0.00	0.27	76.28	1.35	24.00	83.00	2.70	0.00	0.05	0.23	3.10	6.00	2026-05-05 17:38:28.111687
951	ALIMENTOS PREPARADOS TIPICOS	Caldo chairo paceño	36.00	1.21	0.47	6.78	0.12	90.48	1.06	20.00	16.00	1.90	0.00	0.04	0.12	2.36	1.00	2026-05-05 17:38:28.111687
952	ALIMENTOS PREPARADOS TIPICOS	Caldo de arroz	55.00	2.25	0.11	11.13	0.27	85.46	1.05	15.00	68.00	2.10	29.00	0.04	0.15	2.70	0.00	2026-05-05 17:39:39.991986
953	ALIMENTOS PREPARADOS TIPICOS	Caldo de huallaque	58.00	2.94	0.53	10.33	0.23	84.06	2.14	243.00	130.00	2.40	70.00	0.03	0.12	3.57	0.00	2026-05-05 17:39:39.991986
954	ALIMENTOS PREPARADOS TIPICOS	Caldo de papalisa	46.00	0.72	0.19	10.47	0.40	87.58	1.04	12.00	24.00	2.30	0.00	0.03	0.14	3.25	0.00	2026-05-05 17:39:39.991986
955	ALIMENTOS PREPARADOS TIPICOS	Caldo de repollo con pecho de res	70.00	2.91	2.47	9.12	0.39	84.62	0.88	32.00	32.00	0.60	0.58	0.03	0.10	1.81	0.00	2026-05-05 17:39:39.991986
956	ALIMENTOS PREPARADOS TIPICOS	Caldo jackonta	65.00	2.75	0.56	12.23	0.18	83.19	1.17	18.00	25.00	2.20	0.00	0.03	0.11	3.80	0.00	2026-05-05 17:39:39.991986
957	ALIMENTOS PREPARADOS TIPICOS	Caldo lagua de chuño	62.00	0.28	0.83	13.24	0.67	84.45	1.20	31.00	31.00	0.80	17.00	0.02	0.06	2.66	0.00	2026-05-05 17:39:39.991986
958	ALIMENTOS PREPARADOS TIPICOS	Chanfaina	123.00	9.16	1.76	17.52	0.38	70.30	1.26	19.00	73.00	1.70	427.00	0.08	0.50	3.02	12.00	2026-05-05 17:39:39.991986
959	ALIMENTOS PREPARADOS TIPICOS	Chanka de conejo	121.00	11.75	3.88	9.77	0.81	73.78	0.82	53.00	49.00	1.70	18.00	0.05	0.20	2.47	0.00	2026-05-05 17:39:39.991986
960	ALIMENTOS PREPARADOS TIPICOS	Chanka de pollo	143.00	10.44	4.98	14.06	0.86	69.70	0.82	32.00	60.00	2.20	28.00	0.05	0.22	2.94	5.00	2026-05-05 17:39:39.991986
961	ALIMENTOS PREPARADOS TIPICOS	Charquecan	144.00	4.50	5.29	19.48	0.56	69.58	1.15	28.00	49.00	4.10	37.00	0.04	0.17	3.74	0.00	2026-05-05 17:39:39.991986
962	ALIMENTOS PREPARADOS TIPICOS	Chicharron cerdo c/mote y chuño	231.00	10.18	13.08	18.23	0.75	56.93	1.58	31.00	92.00	3.50	0.00	0.13	0.19	2.44	0.00	2026-05-05 17:43:47.20805
963	ALIMENTOS PREPARADOS TIPICOS	Chuleta de cerdo con pure	196.00	6.38	9.56	21.15	0.36	61.41	1.50	36.00	77.00	2.30	40.00	0.08	0.15	3.63	0.00	2026-05-05 17:43:47.20805
964	ALIMENTOS PREPARADOS TIPICOS	Conejo estirado	162.00	4.80	2.83	29.40	0.68	62.02	0.95	28.00	30.00	2.80	77.00	0.04	0.14	3.02	0.00	2026-05-05 17:43:47.20805
965	ALIMENTOS PREPARADOS TIPICOS	Costillar de cordero cocido	163.00	7.44	6.30	19.09	0.46	66.30	0.87	24.00	57.00	1.40	115.00	0.05	0.21	2.03	1.00	2026-05-05 17:43:47.20805
966	ALIMENTOS PREPARADOS TIPICOS	Escabeche de pollo	152.00	19.45	4.82	7.71	0.00	65.46	2.56	50.00	81.00	5.90	13.00	0.03	0.29	1.98	0.00	2026-05-05 17:43:47.20805
967	ALIMENTOS PREPARADOS TIPICOS	Escabeche de verduras	122.00	5.50	1.74	21.19	1.57	68.40	3.17	22.00	35.00	2.10	124.00	0.04	0.19	1.76	0.00	2026-05-05 17:43:47.20805
968	ALIMENTOS PREPARADOS TIPICOS	Falso conejo	120.00	4.22	1.32	22.76	1.17	70.18	1.52	20.00	47.00	2.30	23.00	0.04	0.17	2.36	0.00	2026-05-05 17:43:47.20805
969	ALIMENTOS PREPARADOS TIPICOS	Fricase	121.00	6.62	2.89	17.02	0.84	72.35	1.12	17.00	67.00	2.20	0.00	0.18	0.20	2.97	0.00	2026-05-05 17:43:47.20805
970	ALIMENTOS PREPARADOS TIPICOS	Guiso de cordero	209.00	6.25	14.29	13.73	0.61	64.40	1.33	35.00	64.00	2.50	25.00	0.04	0.13	3.08	1.00	2026-05-05 17:43:47.20805
971	ALIMENTOS PREPARADOS TIPICOS	Huarjata	188.00	17.25	10.75	5.63	0.65	65.00	1.37	38.00	39.00	0.90	126.00	0.04	0.14	1.92	1.00	2026-05-05 17:43:47.20805
972	ALIMENTOS PREPARADOS TIPICOS	Huminta al horno	235.00	3.93	6.44	40.38	1.12	48.15	1.10	11.00	14.00	1.90	7.00	0.08	0.15	2.86	1.00	2026-05-05 17:44:53.646931
973	ALIMENTOS PREPARADOS TIPICOS	Huminta dulce a la olla	160.00	4.40	5.75	22.76	0.92	66.18	0.91	46.00	94.00	2.90	65.00	0.04	0.24	2.40	0.00	2026-05-05 17:44:53.646931
974	ALIMENTOS PREPARADOS TIPICOS	Jolke	100.00	6.12	3.20	11.70	0.25	77.78	1.20	17.00	84.00	2.80	0.00	10.00	0.76	2.20	0.00	2026-05-05 17:44:53.646931
975	ALIMENTOS PREPARADOS TIPICOS	Lechón	153.00	9.38	3.45	21.02	0.28	64.89	1.26	27.00	100.00	4.50	79.00	0.11	0.28	4.45	2.00	2026-05-05 17:44:53.646931
976	ALIMENTOS PREPARADOS TIPICOS	Locro	88.00	12.59	3.19	2.15	0.73	80.38	1.69	29.00	29.00	4.10	0.00	0.06	0.12	1.76	6.00	2026-05-05 17:44:53.646931
977	ALIMENTOS PREPARADOS TIPICOS	Lomo montado	164.00	14.50	6.75	11.39	0.00	65.94	1.42	31.00	102.00	2.30	108.00	0.06	0.28	2.60	0.00	2026-05-05 17:44:53.646931
978	ALIMENTOS PREPARADOS TIPICOS	Mote de maíz blanco con queso	153.00	7.74	2.98	23.71	0.14	65.44	0.13	100.00	57.00	2.80	94.00	0.04	0.25	2.47	0.00	2026-05-05 17:44:53.646931
979	ALIMENTOS PREPARADOS TIPICOS	Papa con huevo y charque	161.00	16.35	3.47	16.10	0.00	60.46	3.62	54.00	80.00	3.20	36.00	0.03	0.22	1.48	0.00	2026-05-05 17:44:53.646931
980	ALIMENTOS PREPARADOS TIPICOS	Papas a la huancaina	160.00	6.12	8.91	13.81	0.94	69.62	1.54	60.00	96.00	1.70	186.00	0.04	0.15	2.71	1.00	2026-05-05 17:44:53.646931
981	ALIMENTOS PREPARADOS TIPICOS	Patas rebozadas de cordero	287.00	22.34	18.75	7.17	0.10	50.34	1.40	109.00	55.00	4.70	6.00	0.06	0.24	1.21	0.00	2026-05-05 17:44:53.646931
982	ALIMENTOS PREPARADOS TIPICOS	Patasca	129.00	2.59	0.99	27.49	1.13	68.52	0.41	29.00	82.00	2.40	0.00	0.05	0.08	0.88	0.00	2026-05-05 17:45:46.302531
983	ALIMENTOS PREPARADOS TIPICOS	Pesque de quinua	91.00	2.82	1.08	17.50	0.14	77.44	1.16	21.00	52.00	1.80	0.00	0.07	0.16	2.09	1.00	2026-05-05 17:45:46.302531
984	ALIMENTOS PREPARADOS TIPICOS	Piri de quinua	105.00	2.97	2.45	17.69	1.98	75.58	1.31	26.00	94.00	2.60	7.00	0.07	0.20	2.28	0.00	2026-05-05 17:45:46.302531
985	ALIMENTOS PREPARADOS TIPICOS	Piri de trigo	216.00	2.28	5.87	38.52	1.31	52.35	0.98	34.00	154.00	6.00	11.00	0.06	0.20	3.36	1.00	2026-05-05 17:45:46.302531
986	ALIMENTOS PREPARADOS TIPICOS	Plato cubano	195.00	3.63	8.00	27.13	0.41	60.09	1.15	43.00	76.00	1.60	102.00	0.05	0.18	1.40	0.00	2026-05-05 17:45:46.302531
987	ALIMENTOS PREPARADOS TIPICOS	Plato paceño	123.00	4.73	2.87	19.44	0.60	71.80	1.16	10.00	82.00	2.60	140.00	0.08	0.18	3.20	1.00	2026-05-05 17:45:46.302531
988	ALIMENTOS PREPARADOS TIPICOS	Queso humacha	139.00	5.22	7.22	13.33	0.00	72.42	1.81	85.00	77.00	2.40	28.00	0.04	0.33	1.34	0.00	2026-05-05 17:45:46.302531
989	ALIMENTOS PREPARADOS TIPICOS	Rana frita	139.00	19.18	5.02	4.36	0.00	66.30	5.14	94.00	128.00	5.00	11.00	0.06	0.27	1.97	1.00	2026-05-05 17:45:46.302531
990	ALIMENTOS PREPARADOS TIPICOS	Ranga	103.00	10.44	2.08	10.75	0.67	75.48	1.25	28.00	47.00	3.50	2.00	0.04	0.16	3.50	0.00	2026-05-05 17:45:46.302531
991	ALIMENTOS PREPARADOS TIPICOS	Relleno de papa con carne	246.00	11.06	13.62	19.91	0.66	53.31	1.90	58.00	65.00	2.40	4.00	0.07	0.12	2.75	0.00	2026-05-05 17:45:46.302531
992	ALIMENTOS PREPARADOS TIPICOS	Relleno de papa con queso	216.00	5.68	9.38	27.13	0.30	55.83	1.98	92.00	84.00	1.30	43.00	0.10	0.16	3.08	0.00	2026-05-05 17:46:51.5353
993	ALIMENTOS PREPARADOS TIPICOS	Revuelto de carne	201.00	13.68	8.48	17.50	0.48	58.62	1.72	36.00	151.00	4.70	771.00	0.08	0.32	2.42	1.00	2026-05-05 17:46:51.5353
994	ALIMENTOS PREPARADOS TIPICOS	Riñón de cordero	122.00	16.06	4.38	4.60	0.01	73.77	1.19	42.00	100.00	8.20	40.00	0.10	0.23	6.05	2.00	2026-05-05 17:46:51.5353
995	ALIMENTOS PREPARADOS TIPICOS	Saice	116.00	6.30	1.31	19.85	0.44	71.60	0.93	31.00	42.00	4.30	0.00	0.05	0.14	3.35	0.00	2026-05-05 17:46:51.5353
996	ALIMENTOS PREPARADOS TIPICOS	Sajta de pollo	110.00	15.12	2.55	6.62	0.40	74.70	1.01	34.00	59.00	3.60	0.00	0.05	0.14	5.72	0.00	2026-05-05 17:46:51.5353
997	ALIMENTOS PREPARADOS TIPICOS	Salteña corriente	188.00	8.00	8.71	19.47	0.76	63.20	0.62	13.00	59.00	0.50	56.00	0.11	0.46	1.84	3.00	2026-05-05 17:46:51.5353
998	ALIMENTOS PREPARADOS TIPICOS	Sandwich de chorizo criollo	256.00	16.33	7.64	30.39	0.58	43.64	1.95	39.00	120.00	3.40	0.00	0.05	0.20	3.03	0.00	2026-05-05 17:46:51.5353
999	ALIMENTOS PREPARADOS TIPICOS	Sandwich de silpancho	229.00	17.25	5.28	28.11	0.56	47.48	1.88	30.00	98.00	3.90	0.00	0.06	0.20	2.64	2.00	2026-05-05 17:46:51.5353
1000	ALIMENTOS PREPARADOS TIPICOS	Sopa de fideos	201.00	6.07	4.65	33.79	0.53	53.64	1.85	57.00	57.00	2.50	81.00	0.04	0.12	1.65	0.00	2026-05-05 17:46:51.5353
1001	ALIMENTOS PREPARADOS TIPICOS	Sopa de quinua	112.00	7.72	3.04	13.35	2.56	74.24	1.65	63.00	60.00	3.20	111.00	0.05	0.14	1.21	0.00	2026-05-05 17:46:51.5353
1002	ALIMENTOS PREPARADOS TIPICOS	Thimpu	96.00	5.56	2.20	13.52	0.41	76.56	2.16	28.00	57.00	2.10	42.00	0.02	0.08	0.63	0.00	2026-05-05 17:48:04.503672
1003	ALIMENTOS PREPARADOS TIPICOS	Tojori	121.00	6.18	0.07	23.79	0.16	69.88	0.08	12.00	13.00	8.60	0.00	0.02	0.14	1.00	0.00	2026-05-05 17:48:04.503672
1004	LEGUMINOSAS	Arveja harina de	356.00	20.55	1.13	65.98	1.52	9.72	2.62	51.00	367.00	5.61	0.00	0.44	0.16	2.20	0.00	2026-05-05 17:48:04.503672
1005	LEGUMINOSAS	Arveja seca	345.00	24.62	0.91	59.68	5.31	12.59	2.20	79.00	368.00	5.50	0.00	0.51	0.19	2.20	0.00	2026-05-05 17:48:04.503672
1006	LEGUMINOSAS	Arveja tostada	380.00	25.82	1.08	66.69	6.83	4.24	2.17	119.00	461.00	5.66	0.00	0.17	0.26	1.87	0.00	2026-05-05 17:48:04.503672
1007	LEGUMINOSAS	Garbanzo	385.00	21.51	6.52	60.12	2.78	9.05	2.80	147.00	378.60	6.15	0.00	0.26	0.24	0.68	0.00	2026-05-05 17:48:04.503672
1008	LEGUMINOSAS	Haba var. Grano grande	356.00	23.30	1.22	62.89	6.56	9.30	3.29	124.00	396.00	6.80	0.00	0.34	0.47	2.62	0.00	2026-05-05 17:48:04.503672
1009	LEGUMINOSAS	Haba var. Grano pequeño	356.00	23.21	1.22	63.13	10.53	9.38	3.06	116.00	383.00	6.30	0.00	0.34	0.36	1.94	0.00	2026-05-05 17:48:04.503672
1010	LEGUMINOSAS	Haba var. Parda	355.00	23.30	1.17	62.92	8.48	9.30	3.31	129.00	398.00	6.40	0.00	0.33	0.46	2.20	0.00	2026-05-05 17:48:04.503672
1011	LEGUMINOSAS	Haba seca con cáscara	360.00	24.01	1.40	62.77	5.40	9.04	2.78	87.80	385.00	8.70	0.00	0.39	0.28	3.44	0.00	2026-05-05 17:48:04.503672
1012	LEGUMINOSAS	Haba seca sin cáscara	382.00	25.04	2.76	64.32	2.67	4.99	2.89	88.80	265.00	9.91	0.00	0.36	0.26	2.40	0.00	2026-05-05 17:55:26.615482
1013	LEGUMINOSAS	Haba seca sin cáscara cocida	120.00	7.24	0.80	21.07	0.80	70.80	0.89	63.00	57.00	0.90	0.00	0.01	0.02	0.75	0.00	2026-05-05 17:55:26.615482
1014	LEGUMINOSAS	Haba tostada salada	417.00	24.14	9.61	58.37	2.31	3.81	4.07	87.90	234.60	8.59	0.00	0.15	0.42	2.81	0.00	2026-05-05 17:55:26.615482
1015	LEGUMINOSAS	Harina de habas	377.00	21.82	2.03	67.75	1.90	6.80	1.60	85.00	255.00	9.60	1.40	0.35	0.30	2.68	0.00	2026-05-05 17:55:26.615482
1016	LEGUMINOSAS	Lenteja	357.00	24.06	0.89	63.26	5.26	8.90	2.89	67.00	356.00	3.76	0.00	0.22	0.31	1.87	0.00	2026-05-05 17:55:26.615482
1017	LEGUMINOSAS	Mani con cascarilla var. Perla	585.00	24.39	43.70	23.65	3.18	5.49	2.77	55.00	440.00	4.70	0.00	0.49	0.16	7.12	0.00	2026-05-05 17:55:26.615482
1018	LEGUMINOSAS	Mani sin cascarilla var. Perla	585.00	24.44	43.47	24.05	2.69	5.42	2.62	57.00	478.00	3.40	0.00	0.48	0.12	6.50	0.00	2026-05-05 17:55:26.615482
1019	LEGUMINOSAS	Maní tostado var. Perla	599.00	24.28	45.36	23.50	3.68	3.96	2.90	58.30	530.00	3.26	0.00	0.23	0.25	7.40	0.00	2026-05-05 17:55:26.615482
1020	LEGUMINOSAS	Maní var. Pintadito	592.00	27.14	44.48	20.70	5.24	4.89	2.79	70.00	532.00	4.70	0.00	0.62	0.19	9.75	0.00	2026-05-05 17:55:26.615482
1021	LEGUMINOSAS	Maní mantequilla de	611.00	31.34	44.57	21.10	0.00	0.55	2.44	85.00	1481.00	7.70	6.00	0.07	0.14	4.45	0.00	2026-05-05 17:55:26.615482
1022	LEGUMINOSAS	Poroto tostado var. Copuru	363.00	23.42	1.60	63.62	4.12	7.88	3.48	162.00	251.00	6.90	0.00	0.16	0.18	1.62	0.00	2026-05-05 17:57:38.855167
1023	LEGUMINOSAS	Poroto var. Colorado	349.00	23.01	1.56	60.76	5.24	11.23	3.44	88.50	267.80	7.59	4.40	0.49	0.17	2.05	0.00	2026-05-05 17:57:38.855167
1024	LEGUMINOSAS	Poroto blanco var. Canavalia	242.00	23.36	2.65	31.25	6.42	9.66	3.08	124.50	340.00	8.98	0.00	0.58	0.16	1.60	0.00	2026-05-05 17:57:38.855167
1025	LEGUMINOSAS	Poroto var. Cumanda cacao	344.00	22.91	0.70	61.54	6.02	11.28	3.57	116.00	398.00	8.80	32.00	0.00	0.00	3.30	0.00	2026-05-05 17:57:38.855167
1026	LEGUMINOSAS	Poroto var. Cumanda guiraya	360.00	23.20	1.51	63.29	6.34	8.51	3.39	101.00	370.00	9.90	37.00	0.00	0.00	2.47	0.00	2026-05-05 17:57:38.855167
1027	LEGUMINOSAS	Poroto var. Cumanda negra	351.00	21.03	0.52	65.45	7.41	9.00	4.00	148.00	242.00	10.10	14.00	0.00	0.00	2.58	0.00	2026-05-05 17:57:38.855167
1028	LEGUMINOSAS	Poroto var. Cumanda blanca	351.00	23.11	0.91	62.65	6.38	9.88	3.45	101.00	502.00	9.40	8.00	0.00	0.00	3.85	0.00	2026-05-05 17:57:38.855167
1029	LEGUMINOSAS	Poroto var. Ombligo negro	358.00	24.44	0.75	63.26	6.57	8.02	3.53	101.00	302.00	12.00	0.00	0.00	0.00	1.87	0.00	2026-05-05 17:57:38.855167
1030	LEGUMINOSAS	Soya var. Otootan	440.00	32.62	18.12	38.63	6.31	7.52	5.11	365.00	706.00	12.00	0.00	0.56	0.29	2.44	0.00	2026-05-05 17:57:38.855167
1031	LEGUMINOSAS	Soya var. Acadian	438.00	34.03	18.80	33.18	6.38	8.89	5.10	271.00	645.00	11.50	0.00	0.39	0.27	1.87	0.00	2026-05-05 17:57:38.855167
1032	LEGUMINOSAS	Tarhui var. Blanca gigante	417.00	17.34	10.50	63.36	7.51	6.70	2.10	58.20	268.00	2.31	0.00	0.05	0.24	2.24	0.00	2026-05-05 17:58:50.494633
1033	LEGUMINOSAS	Tarhui var. Ombligo negro	434.00	17.40	12.30	63.35	7.50	5.00	1.95	54.20	271.00	2.10	0.00	0.05	0.28	2.26	0.00	2026-05-05 17:58:50.494633
1034	LEGUMINOSAS	Tarhui crudo con cáscara	424.00	15.30	12.02	63.70	5.40	7.20	1.78	54.80	289.30	1.98	0.00	0.04	0.26	2.25	0.00	2026-05-05 17:58:50.494633
1035	LEGUMINOSAS	Tarhui cocido con cáscara	182.00	11.90	8.94	13.36	5.30	64.10	1.70	49.20	127.00	1.20	0.00	0.02	0.12	1.24	0.00	2026-05-05 17:58:50.494633
1036	LEGUMINOSAS	Tarhui seco sin cáscara	440.00	16.30	14.02	62.09	7.54	5.20	2.39	98.00	258.00	1.89	0.00	0.04	0.52	2.00	0.00	2026-05-05 17:58:50.494633
1037	LEGUMINOSAS	Tarhui tierno	117.00	11.00	2.04	13.78	4.28	72.22	0.96	103.00	91.00	1.25	4.40	0.02	0.14	1.04	0.00	2026-05-05 17:58:50.494633
1038	LEGUMINOSAS	Tarhui harina	403.00	10.86	6.32	75.76	3.24	4.48	2.78	215.00	280.00	2.40	0.00	0.06	0.32	2.14	0.00	2026-05-05 17:58:50.494633
\.


--
-- TOC entry 5024 (class 0 OID 16427)
-- Dependencies: 221
-- Data for Name: dietas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dietas (id, nombre, peso, talla, nivel_actividad, calorias, glucosa, hba1c, colesterol_total, ldl, hdl, trigliceridos, albumina, proteinas_totales, hemoglobina, ferritina, calcio, fosforo, vitamina_d, vitamina_b12, fecha_creacion) FROM stdin;
5	prueba2	80.00	200.00	activo	1900.00	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-13 11:47:03.104693
7	Dieta control metabólico	68.20	165.00	sedentario	1900.00	95.00	5.40	180.00	110.00	48.00	140.00	4.20	7.10	13.50	85.00	9.40	3.80	28.00	420.00	2026-05-15 08:40:55.214257
14	Dieta control metabólico	68.20	165.00	sedentario	1900.00	95.00	5.40	180.00	110.00	48.00	140.00	4.20	7.10	13.50	85.00	9.40	3.80	28.00	420.00	2026-05-24 19:25:36.902083
13	Dieta control metabólico	68.20	165.00	sedentario	1900.00	95.00	5.40	180.00	110.00	48.00	140.00	4.20	7.10	13.50	85.00	9.40	3.80	28.00	420.00	2026-05-23 19:03:34.416592
\.


--
-- TOC entry 5026 (class 0 OID 16440)
-- Dependencies: 223
-- Data for Name: dietas_tiempos_alimentacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dietas_tiempos_alimentacion (id, dieta_id, tiempo_alimentacion_id, fecha_asignacion) FROM stdin;
2	7	19	2026-05-16 13:24:40.778298
3	7	20	2026-05-16 13:26:37.514209
4	7	21	2026-05-16 13:28:52.752506
6	13	23	2026-05-24 19:06:38.956763
7	13	24	2026-05-24 19:10:45.427926
8	13	25	2026-05-24 19:12:12.203057
9	14	26	2026-05-24 19:26:12.988429
10	14	27	2026-05-24 19:27:39.052163
11	14	28	2026-05-24 19:29:01.739973
\.


--
-- TOC entry 5028 (class 0 OID 16448)
-- Dependencies: 225
-- Data for Name: pacientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pacientes (id, numero_carnet, nombre, apellido_paterno, apellido_materno, fecha_nacimiento, genero, estado_civil, ocupacion, procedencia, direccion, telefono, fotografia, fotografia_tipo, fecha_registro) FROM stdin;
33	7424180	hugo	veizaga	taquichiri	1996-10-23	Masculino	soltero	estudiante	oruro	Tocopilla y Calama	60433493	\\xffd8ffe000104a46494600010100000100010000ffdb008400060606060706070808070a0b0a0b0a0f0e0c0c0e0f1610111011101622151915151915221e241e1c1e241e362a26262a363e3432343e4c44444c5f5a5f7c7ca701060606060706070808070a0b0a0b0a0f0e0c0c0e0f1610111011101622151915151915221e241e1c1e241e362a26262a363e3432343e4c44444c5f5a5f7c7ca7ffc20011080500050003012200021101031101ffc4002f000101010101010100000000000000000000010203040506010101010100000000000000000000000000010203ffda000c03010002100310000002fd00c8000005000000000080004b0000000288a2289402a288a2000024d42288a88a22c000000501288a48a25000080251400000148a2288a22c014512c0000000000000000002a0a82c0000000000d8b900000000000140000000000000000000000009e68f4b9f5a80000022c80a4000000000000200000000000580a0000000000002288a58a22c0000000a2288a2288b0040000000000362c000000000000001400000000000000000000279fd23cfe808b0000010882822a5042a0a82c000000280002000000a588a0000000000000000054b00052500000008b10a2000000000036ab22c00000000000000000050000000000000000000040010b020000000000048a82a0a9680000000002000a588a0025022aa0a82a22a500000000000000000000000022c00000e82c4b0000000000000000000050000000000000000004010100042a500004042b30d310db9c8eb78abb3953a5c534cd2a5160a82a0a008000a00008b00a000588a82a5000000000000000000000004a2000e82c02000000000000000000001400000000000000100404042c010a94a82c0242c992e1c8d639f13bcf1e25f7cf9fe63ecefe07a0fb9d3e27b0fa37cdd53ab16b6c8d20d334a8288a82a0a00000000000a01622a5000000000000000000000008a228d8b04000000000000000000014000000000020a82a0b0101008090a90ace4db9d3ab9e8dcc8b2644609c9c4bc5cd73e6e9e03b72ccb3b75f1d3d93c70fadf47f39b8fd374f87f425f7bcdb4eee5aaddc535714d5c534cd34c8d222a52a0a82a0a94000000582a0a9400000000000b014800000000370b00000000000001400000000000082a00000042a00110b10464b24359982e710e8c68db34ddc8a991cdccc71df22f0d705e58e9e6ab8bcd359c9372434cd2f6f3697dbeaf93a8fb7dfe1f78fbbaf9fd4f6efc3d0f5df3e8eee7aad5cd2a509ca3aebc5e93ab36aa52a0a2160b02a500000000594000000016512c00000004362c000000000001400000000042a000000020b0082c010242e642e660db964eb8e793a33aa890e97953b4cc8dccc271d7133c75e559c75ca9cf44c5b06b3934c52e549bc42dc52dc13bebcf0fa2f9e5faf9f9963f41ebfcd7697f4b7e37a0fa1cfcfe73d7f3f1e35f47dafce7d84fa7af9decb3b252dcd288a82a50058280000002800000000a080000000d0b00000000000050000000004000000010b004042c42e592ccf13af2f1f88fa98f965fa7cfc70f4ebcf4f474f16cf66bc5d4ef9c653d1788e9899579ef8cebe59ceae7150cc4de7343456b30d6508d8c5a493a64853352adc8eae765efae5b8f777f99a5f472f1d35d38653dff0053e2fd23ea76f0fa63bdcdad25290a0a96000160a001650000000002820000000342c000000000001400000004059440000800201008196073c78e3af831e15ebc732b52db275957b679e23d5d3e7ed7dbd3e66a3eaf3f28f65f07a2bd9cde74cf8bd1e5564b9cdcd4cb425a12c0516697a4c0d650ce75530dc314134acdd6cce6e4d488a9b24de575f5be3fdd8fa1db9748ddcdad5cd2d82d88a94a94000a940160a00000005828200000008d0d40000000000014000000800000004008040441181c2fcf8ebf275e0b6e0b34a2594bac6cb330445bd39ea3b4e037dfcbab3e878f8c3bf399358b94a8aa82a0a0a88bacd2dc96dcd3589936844a1bc4090d66aa28bac5082fafc9a8fa3ecf83b97f43e8fccf63f47dbe4facf6de7b2dcd2d88a94a82800a94016500000000b0000000023435000000000014000000400a4000008040104066e49cb7e6397875e597cbc378d4ac93520d5837245b810522880b0094a0402ca8a22825042a235205829d0c749b5c6744bcf58000005835943572a160eba59eef2725fd0fbbe0fd393df79ecd5cd282a58582800a940160a000000000000008d0d4000000000050000042c00000004b010024b048266e4c783d7f1a3c7e7ebcaacde2c8d422c2d82c64b734b0a4b000002c9410a220a5800000a21652dc5379cc2a002d8000a95001651a88eae557d5e5e9c4edf6be2fd68fa7e8f3f637734d5cd288a94594000a94016500000000000000d0b00000000001400004b02c000042a001012c24b092e498d798f9df33d1e53324ad62c010080000580082966a202288b4cd08285201422a22c00288a16400a82a058a00014588d4688e9d16fd7f07be3dbd3c9b3d771b3573a165148016500582800594000000000000d0b000000000014000080b000022c001002104b9266f333e0f67cd3c3e772574ced3ace38aef9c88ce53732282c08014cd058002d25090228942ca228801a30a22895a33359028000b22c280016235ac68e9be317e8fafe558fa1ecf93d17ed77f93ef4f55c6ca0b6509600a002a50002a500000000000d0b0000000000140012c0000001000404b04b0910ce75e7397c0df8c6b36b7890a68cc444b4cdb014100005948d163560e9a5e13a5383acb39b630d08b4c9532d646b34d6759201604b00005948b016a288d6402dcd8de43a6f9745ede9f27be5edeff003fa53b6f9f4282a5162281650002a0ac8d5cd28000000000342c00000000005000802880000801001024b099b0cfc6f77c13cd9d668912eb3b2e645dde71290d4010148b573aeda978df4ee6bc97d30f3f5d7a25e77d10f1efd1aaf1e7d7c8f3f3f5e0f33b138bb613967ae6cce7a6530b2cb01652541288a228200a582c059422281653b7bfe67d197afb3c9d4f66b3d4df4c68dd9459408a002a500012e4ba94594000000000d0b000000000014002028200400010008419b09cf7e43e5fcaf4f9c922cc82b582dcd0800016897a7b26bcbe8efd26f1ae88ce7aece1aec39dd8c5d8e6eb0e59ea97863d39af2e7d393c93d70f267d9ccf263d9c93cf9f4e2e783a4b30ab24d420459a19d648d40a32016a02a2290bace89db868fabdbc1ee97d1df87a4e9d31b3765282885940160a000500582800000000d0b00000000000054a202cb0012c0002012c12c24433e6f47ce3e2f9f7caac84000012c29a2516f7cfd0ce9d1b9a9a946e68d5c53501142c0a33368c4e839ce90e53ac3973ef95e7cbd383872f5f23cbcfd7c2ce13be2ce6d6533359b958b2c0b286750935096000b2a88b73410edf43e57d93dddfcfd8efbe5d235655a228160a00160a0028005828000000342c00000000000152c2884b2804b0004004b0442675933f17ebfc43e7f0e98b3360b000a42eb22a52ee7ba6f5d1bce9abb8cead556922d25a15692c13523335093508a32b4c67a60ce771719e90e5cfbe23872f5caf0e3d30f367d19b9f3ced8d671359b2dcd4b20b2892d32a2289aa32b0289f4fe76cfd377f8df523bef96d7773a165859401650001650059400050000000d0b00000000001404a0220a012c80a4b001024b0ccb9387c4fb7f08f9f2e6c8d42000b000bb9ed9ae9e89ac6eed49565684a6ad974496aa356317432d0c3424b04a3136394ed0e53ac8e79ed17867bc3cf3d198f373f664f04f671af3e7af3b39e3b6359e4d67590410582dc8b0282ca1734a437eaf168fbdf43e77d4977a82d9408a9402800500140002a5000000342c0000000000500012028008804b2808092c339d64c7c0fbdf00f9d8d66cb2c12c1652289b9e897b7ab3d71d1acf686a514143573a2d92b7714a9a22899d530d8c5d422c2122824a332c599d48c4d4339d8e79e9938f0f560f1e7d3c753973ed9d678b59d64120a000a962c5202dcf53bfd3e5ed8f4f6e5d57412d954228405a94016500594000a82800000d0b000000000000500220a012c802002a024b92637838fe7fef7e6cf31ab3282c526b216755bed9e8e7b6a6e5d6a51a94aa26a6859a1a50aa968200090a90d66213504a24d4333525ccdc30de4cac2635231cfb64f3f2f4f1ae58db538f2ef8d67869358400a0160a20b076e3d0faff43e67d38efd31b2d94a0a25a1015654000a9540a0000000000d8b000000000000510a220a010802002a4b066c332e4f9bf9ff00b7f0884b004059a2fb31f431acef3bcead6a5b6d16516514ab668b734a296512892d317430d0cb432a84b0448b024b0905ccd48ccdc39cdc39e3a64f3f3ef8ae38e99d4e18edcb78ccd66e428001658b01d79ecfb3eff97f5a3aef1b2d94a0a25594000a10059540594000000000d8b00000000000054a0220a02084a20a4b04b092e498d738f87f2bea7cfae46accc08a2f6e7da5f4fa79f4c6eef3a96d9a8b6529495469aa96d1540a25082a00102088a24d0c35222c22c333509297335098de639e750c67593963af2d4e5cbbf2d6794b3788280588b2c160bacd3ed7d4f8bf6a3aeb3a2d94a0a25582800a10059540594000000000d8b000000000000500220a01012c004b112c26759973c7b703e1fcef77cfab2e6c00537ecf2fbb3bebbc74c6ae962d94d02d94552d96ad945968523508a2542c0012c810a424b22022e44b092964099d48c4a39f3ed838e379ae5cbb73d6784d677892cb028000586b3d4f6fdaf9bf4e3beb3a2d94a0a20168160a10058281650140000000d8b00000000000054a0220a120292c004b111158d64cf93d3f3a3e1f2d67492c42d33abd25e9eae7db1be9d31bcdb54a52d94b73a2dcdad594a83483494acda8a899d08a001001104925b110172b0675922c24d6493598ce77939e3af3ae3cbd1c6ce1cfaf3e98ccb2e4058ab2a006f1a3ebfd6f91f5a3b6b3a2d94a050096800a1000281650140000000d8b0000000000005012c80a4001292012c24b092e171f23eb7e7a3c78de35328294bd39f7cebd5d79f7c6b5565a06b3a2eb3a1a9a269452ad8282a52ca24a33424d40a008a24b092c88b164b91104b01063508418dc939e7a735cf0edcab872efcba6394d4d6200a000349b3e97d7f9df4a3b6b1b2d94a0a0095400a1000281650140000000d8b0000000000005012c80a8b20280842cc0d4b0ce3793c9f9ff00d0fe7a3cb73ad4cae4de653af6e1df3bf5f7e1d717a5c6a5b652d94bacd35652d9aa9541410d5cd2d8042e6c04085d254b248104a24b092c24b0840656c12675239db098dc38f2f471b78f3ebcb79e32b78cb5104165a0874e7dcfb7eef17be35668b655a0a200a94028401655045954000000400e82c0000000000015288b0002110b2519d4ae6d8cac266e4e5f07f41f2e3e16b58d4cc526ac5e9e8f3fa31af4f5e7d336f4e7b97494b653562cbacd35735682a23485b724db36ac82820005922c45044092c12c19d433350ccb0842c424662c433cbaf3b7cfcbaf1de79cb378044b059401edf17b0fb7ecf2faa35652d94a1688016500a0000a059400010b0048a993b8d40000000000014080000928e7d10012c24b0ce750c7cffa3e193e0f9fd1e7d3342a55e9ebf37b31aebbceb36ea6637788ef78daef7968e979e8ddc68db1a3505588a83501734d44a580482550480011040464b9992ccc2e260bbf30f4cc58b24ad72e995f3f0f679b53cf378e9cc10010a94beaf2fd03ebfafcbeb8b652d94a0a25016500594000a0594000801012270b337dc3a64000000000005020004b0000804092c267594cf8fd7e58fcef9fd1e7d2e41bc7697afaf87a31ae866599c0ae7d235d396d75ae54f46b813bde117d57cbd0f45e1a4ed9cc37ae7a37216d8349a20a44810d482a44ae7a2c98379e78379e5997a4c66b73964ef38e86359a74e1b3bb162b1a59cbae53c9cfd1c7a679acd600000dfd9f8bf50fafdfcfe88d14595694080165005001650059401004021c35cf35523dc3ae40000000001400200080084b002024b099d66b1e7f4f9a4f87e1f5f8b480d77e1eb97b75ceb1a72cf197b7296bbeb8c8edbf3ee3ace63a679c3a4e793d3d3c43dd7c357e86fc1e88f4de5b3a5e54e9716b771a34812c2242cce0e93943ace3ccedcfcfccf563cb9b3d6f2d5f4397484de4e756ae378339bcecf4efcbda5b725e926a38f2f472d67cf8e98de212ca08b0d7d0f17d68fa3eae1dcb65294595420050028005940000004218d79e165cd9bcf7aec3a640000000050004b00008008404b0024b099d66b3e2f678e3f3dc3bf0d480e9eef1fd1ceb58ebc71796354cee4520b6a33370e79f4caf2bd70f2bbf2a9ac68efdbc9d337d5d3c7d23d3786e3beb96eba6b1aad6b36c66e65cf3d738671958c7235c63526752c8d6ce4f4697cfaf448c35924d6026cc63af3ac74c6ecddceb375bc6e1c3d1cebc78ebcba6332cb902a53bfd9f8df6a3dfd79752d94b652a594002800a9404585a00004b2060c617151b37b373a8d400000000140008800400020040410332e6ccf93d5f3cf89e7ef8398af47bfcdebc6af2eb8cde16e1759d58cef456a6e275bab25d68e73a8f363d50f070fa985f9baef933565bbe763d5dbcfdeb7bc6ecd54b1cf58973c7af9e5e397356376ce7bebd53974e9b4e5beba396fa2ce79ef93cf3b665f3e7d195e19ef838f3f473ae36ca74e5b3a6f3bca63a43cbc3d7e6de79cb37880553bfdaf93f623d9d71b2d51655a200028005940401616800821e7df3cdb2c8bdf3bd40aea35000000000500402004b0004004b04b08b098de2b1f37e87893e072fa9f38c596be9f7e7d79ea73e98978e75656d658a2ef3577ae394f4ebc43db9f18f667c94f53cf63ae14e5cbd5cd7cfad45eddf8773af4e7d3536ab31cfb738e3e7f579e5f34dc97277b1d16c6b394eb7cd4f53ce3d19e183d13cb57bce7b18e925e4e90e58ef2bcd7acb1a962d53979bd9e6d4f2e7a73e984b12d94f77dbf97f5a3d1ace8b655a0a20001400594040016a0b019d70cb34cd6b3de965d403a8d4000000001404b200012c001000412c12c26759ae7cbd184f93f1bef7c73cfbba5fa7b9ac5c73eb99798ce910b73cd7af3e36ae837be1993d57c2b3db9f368d165e9be1b8eb9b179e6c5ebe8e1d8edd396f53b336c9cf78979f1edca5f3f2ed88d769ab1194cf1ccb77be1cecf73e7e2e7eb73f9baafa1cfcbdb34d657af5f16a5f5ce5d2352c26372a57425a4c79fd3c2cf1f2edcba620b1668fadf63e57d68dea52d9568288000a001650100050048c72ac5b1a37a5dc94053a0d40000000025012c00012c004b0012c12c12c24b2b38de53c5f03f45f0a386f9fa17e8e8c6b9f3eb8971125461738bba9cf1cb59eb1f46cf079be97cdd66759e8b3c966e5f53e8de7af05e9cb3aefae7de5f367a657a77e1dce9be7d353a6b3ab33cfa7397972ebc3379464f45ceaccf0ede731d7afb759f8de5fb5f1ba66e65b902df6ef3af274e3897d131da5be8e1d73aea9a8e7549bcee904cf2eb8af171efc7a6305b99b94fb5f4fe2fd997aea52d94a2280002800594040014072df0ca8cd77c74d40a014ae82c0000000805012c00012c004b0012c12c12c24d4339d4b397c8fb1f1a3e6fb3c7ef97d64ceb19de65e78e98cdc73df3b6f0d72dccf47a6cebe9e5e893cdf23f45f3f53e64d4d47bf3f5b2da73c5be0f4f9274e9e8f2faa38b74cee97a6f3bb3ad9ab33cfaf397872f47197cd3a663b5cf34e5d3cbdb57dfdbc1bb9f67c6fab6e7f36fa3e4de7976e9f4636df1c6bc9e2f779ab8f4cb4f574f27a31bf46b3d32cb509a9499d44ce779af1f9fd5e5e98cd9759b6d3bfd7f91f5a5fa5652d94a2281652500005950000146239c97149dab63500002ba8b000020000140400004b0012c004b04a24b04b0ccd4ae5f17ed7c78f99f4be77d58eb0ceb2da5e19f4625f2f1f6f05f2e3d38d39f6e74f4f6f0ee3e93c3d6e718f5eaccb7a8e2ed65e13d1178dde259b9b33350d75e3d6ba6f3ab338e9ce3970f47097967ae6267a68f3f6e9d2ce38f4cae1d354e58ed2cc49ca2f1e957cf3d1a3c97d2385ee95d33636122ad928ccd4b3cfe2fa1e1de795bade274bda5e9f73e27dc97ad952d94a0a05948500000a84a82c15c7a71ca9336fa31bd40a00280ea2c0020000005020000200040012c008092c24b0c7cbfabf3cf8ff0047e6fd2cde8a965b65ccd97967d1938e7bc8f367d23cfaed4e57a0e7d22aa434524de4cb5659ab4c67a6474c74ae9aceecce37ccc72ebcb3709a32d22ef1ab345acb630d8e79ed0e59ef238ced0e3ae90c4e90c5d1736c24b092e0b0b33e1fa1e1d67825de7b6a6a6bb7d9f91f48f75959b65282a500a00000000048e599ac5275b3a0d0000280ea2c0020000005100000200400010008092c24d431f2beb7c73c1f4fc1f4337509685a588a5ce3a438bb238bad395e9aae37b0e77424b92cd64825d2299b98d6b1d2baef1bb272ebcd79f2ebce396b163a026a535ace92dcdab60024b0c348ccd0cb4ac37173343137239cde6b2b11e5f4f2d4f9f6dd67b6f3b9adfd0f9fed3e96f3ab8b652a52a50058280000001c7af9f2a336f7e7d3502a840a0043b0a08000000054b000010012c00022c008092c2039fc5fb5f2cf37b787a7372d25255b6551623432b04a25524d430dc31ad1739de4cd0024a37bc74adeb36c98d665e7cfb728e18ebccdeb9f42d68b5414152800928cb432b09350ccd431359592ab9e7ae1313a653e73bf1dceda749ae5eff0fbd3ea6b3ab8b65165140059400000010e7ceb9d1d2ce8350550b00018d708f68d020000000152c00012c004b00004b002024b04b0c787dde23cfdb9f4cd6752685559a1a94a524d173548a32a24a22c339d6484816a69a1d33a4d5cda99de259cf7938f3edccc6f163aeb9ecdd9a165051a968b4c4dc2293335922e492c26751731099b9b267593cfe7f5796bbf4e7d0cfa397becfa3ace98b65282800028082a5042e35c6334c577e5db50352800020271bacbd4360800000005800004b0012c00012c04008092c33e6f5713c8b89ab729757365b73a2d85d5cd3514852508b08a24b0c677833123566a9a9a3565ab4499d49739d431cfae0e59e991be7b3b6b1b05154509504d539e7ae4e73a432d430d4339de4ce779319e99b319d60c79bd7e55e9dfcfbae9f5be67d8b8e96566d945945940000160a80079fa630163aea5dc59680012c12f38e7df9f58ec340000000016000010004b00004b00210024b09c3d1c8f9eebcb3a59655956eb25d5946a52dcd281628a2024b239e77839ad2ea52ea54b65b6dcd2c9219b9339d64ccd439dd64ebbc7435548a00a02020901108419b919b098d66cc67509e4f57917a74e3dedf57d3f9df4af2dd952d94a0582809400000438a6b9d9be7decd0dc500004070e98cbad5aea28000000152c00004000100002012c00808099d64f2f9bd5e4968ce96174957494b651acd35650aa00419b0cf3e9ccca22dc8e9ae7a3702d6cccde4c4b9266e0b2435035d78f53a5ce85944a1012c12c2104092c24b9242b39d6530b833e5f470b6f5e5a5fa5f47e77d3bcad12d9459502aa2502a0a82a51cfa70c96335e8e5d75165d400002123974e7da152bb0b4100001404b00004b00040000080101002024b0e1e3f77865833a516a175734d20d5cd3694a28a22c24b0cf1e9c22b295710ebbf3f5aebac6937be7aad659473d7396635812556f22f7f37a53a5500104b0104b066c1019b066ca99d4339d611cf7cce535d579cbbb3d5f53e67d3d634964b651654000001405949c3a73c5d67513b6a5d4a96800009cfa70cb7d33ba453a8b400000004b00004b0012c0b0004004b04a202024b0e7f3fe8fcf972966ea58117683494d5cd34835ac68b73412ae6c31e6f4f9e338bce6b2e3cd7ddbf2f5b9f56b86cece44e93185e98ce4d72e3e5afa1bf9dee8eb057abcbebb9e966932b2514880092e0b02129032b919b09cfaf233cba646e44e7d1baf5fd0f07bf5ced962d8284a0000001560e595c56b1d9363716500008271dccba8a10ee2d00000000080012c00400000200400808092c31e1f7f8d7cd65cee852a1652d94552da2a0d0a1119b173c7bf33c73a665e59efd6cf9dd3b725ebbf3758edae3a379cf33a7166b974d755e3dba6226b8e8e9ebf2fa2cf45c692a0088092c12ca92899d424486759accb072e9c866c2675ccedae3d6cf7fbbc9ebd73b658a0a0a9500000012e25e5aceb167a38f6d4a35165000210e3d7976ca8d18df18f60b40000000020004b002000000804b01001024b09e6f4f03c0b274b7365a835734b73a8b73a2d052b4cd2c066e499d438f8fddc17c5db03ae66ab95b9977bc5470ed557ae065ce3a48596db7b76f3f567d3be5d19aa1011900408418d6612e6ac418b91cf58112b5982eb1d2beafa387a2f2594a94596402a0a000072ebc33563377d71bdca2c59400418df18bd71b12aa79fbf2cbda3540000000020004b0022c00004082cb04a202024b09cbaf23e7cd49d2095616d94a0bacd37724db23520ac510009cfa64e0ea5c3a43863d031774e79de4bcbaf35e72a5b74a9345bbce93af5f3f567b31a4012c24b92c42c41195b9b09109964637ceacb912c5df5e1e8b3e9f7e3daf15945945950200582a0a8271ebcb16897b68e916545828101c3b71cbb58d290e6cf4cdf48d0000000002000800228801072d5263a05c5348008092c33cbaf33c39de27491255cd5d5cd3494bacd3411616c201162ac82a04a32d532d43337939ce995c73ed85e1ad96568968954bbc693a6b9d4e8cd4b1066c1058422c24091098d62d990153355ac7ab97b2e7dbd33abc6d94584a0a000200039e2cc6ad9b3a8de6800000c73d5cb74a4b83976e5da5ee3400000001000012c000200412802022c008092c339de4f179fd7e49b8b26815655d5cd4d5c8d5cd2c834962c408aa549542c1714d66e0acad4925b9a32a250968cdb45952d94d5cd2c4080410a91212e044599d732129a9539dd76b2fd1e7e8b8d6b3a668284a940160a82a0b08e373ac69d78f6b36352a5000048e3d39f59744b1cfa71975d31baee8aa010b000000000022c008040000804b002024b092c38787e8fce9aca26c16896d94b65b2a5102eb3449935714ddcd4a916ccc97578d5f4666f59e79ef839ce995ca42a0aa80b2a0a94bac58d25042c42c90d48210635856592e506758b1d79754efedf8becd73fa5bf91f413d173a2d94a9500a0000012e65e5aceb9d76e3df514d45940004b88e5df8f696c2c70edc65ed4aec2800000000000060dcc6c02022c0010012c04008092c31e0fa1e397c97399d361aaca3771a3496ca0029944656dc8e99e3c97d3c78c9aeac55d412ef88f7eb86b599cf9e66ba5e693a5e43d17cdab3d0c6d042a52d522c160b0267458b924b926759339a32419b9b31c758b8d71edcee67d5f91d93f43ebf8bf64d5cd284a01400010bcfa72ca59716f6e5d76a96c58280098df2875c6d40cf2e998ea34ec00000000000006742000801002004004b002024b09e6f4f25f9b8d633d285589757037714da0a12e758332735d73c736b79c45e8e637ae52bd1bf253bce5a5f572e784dde54ed788e99c58b710efdfc3b4f7bcfb67b6b8eeceac8d322b297520a90d6592e50650664092c62f2b3967337cba65a8c592be8fddfcb7e823dd6516545828160a01072ebcb35632e9d31bd40aa0a04b072ebc72def3ab42ce726b37a0d3b0000000000000100010b012c008010010008092c26750f93cfd3e7cf48b26ab356d88bacd34cd34c8bcf5838f9bbf0b7316dcb7a393d1a3cb3e8eabe5be8f33c9d3a646b1624d7336c436e63a6730ddc0ebbe163d9d3c9dd3d1ae3d5967585a962a434ca9204426758266ca66e5270e9c37cf0ab874c55c90ebf63e2fdb8fa9734d254a94582a0a001c7af2cda4c3b6f37728aa0580070edc72eba9692cae5be7d7374353b05000000000010000128804b010020040010104b092c3cdf3feb7cbcef9c59b2c5b6596950522c19b0e6e83863d32b8f555baceecbd796abadceae71c7bc5e1cfd5897cb8f6657c77d983c93d725f167d994f2cf47338bbc4cf4bb95e9e1dce99b19cdb99485048904098b8a44b266f3b31c759df204504d64dfd2f97ea97f4b7cbe93494b734d212a5000871ebcb37508ef73772d94028009c3b71cdef62ac44e3db8f65d22bb8000000000008000010010100808001001024b066c2787dbe79af9f3133d3a3165ddcd5d5cd4d5944b06b3a0aac4d64935956b14eae5aaeb7993a332b41220bcf5954cc95cb7931cfb6631d14d5a8bbce92a43494ca15112e75824b0ce759a99b8b1cb5cb58c25d730160de3725c6f16cfa3ebf8d66bf51d7f37f463e9de3d136c53484d3234c8bc7af1cdd88ef73772d83482a500cf3e9cf37b0d12e64e5db8775a2cee140000000000800004b00202101010b008080812723a63c7e69afa5e6f9dc65e9796dbeccdcdbacd5e973a4d20b02ea52a092c5ccb82c4567591be593d17cf4eee34ed795b36e6359992ccc5b1a46ad856ac95492c8a896192a2cb964464912c98b8b33cb58df394b900b0e99d497165b290db9d3d1edf9765fb3e8fce7597f4bbfcfd8fd06be17a4fa8f07a93a73d738ddcd8ef73adca82dcdad334a889cf78cdec34675993977e1d96d8b3d01400000000008000800404419b0800042c4041ca7cf97af8bcbc17bf2df0ade43a74f3759af46b96f3bdeb9ee3a5c6a349452b571a2a021666c964de4ce759a937139cde410d5e43acce84eba39de90ca8d2d17352d819656a219b82b2b359812669866c66e6e79e359df3b7350003a425c58b0012b50250222f4e43d7eaf97a97ec75f89db37efebe47b63e8de3bd4e8c54db34b734a8266e737b0d467598e7db8765b62cf48500010a82a05944010b0042c04412c24b2842c48b019cf9e5f478bc3e15f578ef0b10d674917779ec9d39ee5efbe5ac75ebae7acdebae5b3a5c6a352aa505c96c48255d66c4cb5085b214928ca82e5757356c41a952eb285cab721266c95192e2e6ab24b19a659b19b9b24b2e79e753582c40165372c9798b165028020a58806a763937995e9f353ed75f8acdfbdbf81a3f43bf8be83e9df1fa13a32b119cdf4234b9b98e7dfcfdca2cf505800aa88b0042a0b008042a42a0442c80810a2623a79fc9f3b37d9e3f366dcf33796f9d1001165574c6a5df4e773bebae7bceba6b9ee5e9ae7a37714db34a94ccb25582e7708d5ac5d925dace4e839cd665845b909561acd064a8aacd24b222e524b9a66c2e59b194b19b9d4219c4b35800059a353599798b2825969000582a0a205008b06f03af5f317dbeaf95a97effa7f3defcbe967cb98fa97cfab3b6734e7dfcddcd5cacf6050082a0b0082c020b20b20b20b20b2033c65efcbc5e68fa53e5f05fb3f3bc9c2ae1751cee504a50811655412eb1a5eb9b9cefa74e1d33aebae7b9ae9ae7b8d6a5345165228cb514b526dab25ba4e774accde4e7cbbe25e57525c6b1a5a0540524b124b9066359ccad6591966cb24d4b9444ab212cccb2e41006b3b352ccde4ad48058a00000b0a96165200837268ca880d5c8ebd7cf17dbe8f95d23ecfabf39e997ebfa7e37d38f422e7dc14020b000402020242c42c90d49937c3cde497d3f3fcdc576e57519d648ab3368ccdc33688004960a0585e9259674e74edd3cfd31d3b6f8ee5edbe5b97773a2d94b6548b050d58ae9ac5b94944b098d178cebcb3ac5b059a00804b92675ccb264d4ca99b84b96759492cd3352c8a04cc2e4001bc6e378df35ca2c0a00000512c00b620802960b6002a0b0041658ebe9f125fb9ebfce6e3f6c82c010b10a808090b12ac662e7cde597dfcbe5715fafc7e670b7a639aaa5324b2a54cd8440b14844a944a594359a2583a5965ccb0bbcc97b6f86a6bd3d3cddb3aedacd8d6b14d31a379834cc3a5c53a30b3a5e6addcc4b9b259cfaf35c3365ba8042e59359646192e52c1099b9d6644b0280012e59c8b9000bbc6e5b8df3322c0a00014941000b73a89604b280a08b4ca8950b0006b360b9afdf231442c42a02022910479e37f3b9f8f3befc7834d71b8b2c96ccd90d6b304a01042c12288aa00416596a0a835bc6e5cce9cc22cd6b166ba76f3f5cebd5ae7bc6b5ac53a334328d4c45deb8f436cacdb3b3522cb195b24973734b9b93442241864b966c24b2c92912e5000148a26752e702e40035acee56378332ac800a016000001acd802e6aa02a0582c522c2cb0149653590fdda316a020242c99379e1c4f64f0f297d7f1b3c16d9cb4dccc35266ca90acd4d482a0ac8212a2a9002a52c010d225412f4e5d1778ebca5ca2e6d85def9eb3af474f374cefd1796b37ab1574cd892e4bbc0e9714deb98e9999ab79d35198a82c45d499b1330892c652cb22c48b10029658148b06758b322e00594d6b1b95cfa73482a002800000005962cb0020a2c294c800000000fdd2316a42c90b9e7e3cbd1e4f17997ddcbc1bb7af2d72d4e9398d428cc359a241008b02c0b00b008a2000582a22d854d42513aa74cebced675051acd97a6f96f3aedae3b9aebae573ae979d3520ac8e9398eae54e8e636e63a4c0db30dc90d499194b19b35944444b028016594140098de2cc8b80160d6b1b95cf7802c8b0002802880000de6c8010a02a0000000000fdcc3151ccbe6e7f2a5f4785cd778b9d2ea0b8b8a484d321289501100a94962b4c80082c1165202a058160a200def3669cfbf148280d6b166ba6b9eb3ae979d97a5e765e932352020b734d242c12dc8d3234c52e666ac8b2c4b1944b0b1655160558a0a882b38de2e60b9000bac5110a944000280000000a200828000000000a22c3f6f9e5e2e57dbe3f1f917b7925d5a66a4d2ae505c8812c94243504828000a2012c4148a215408a22a482a88035bc6a5ebcba49788d45941655c97a5e7a97770977714d31634c974c8d3234cc4dccab4c8d490a8b2c411102c15548595549452012c4c6759d620b00000800000a000000000a9a88532b28000001600160a94fb1c396b96f0d72aceb2d2c64d499ad6644d4022ca8000042a0a82a0a8402cb0582800022c00a88a835ac697a74c75c5f3e3bf1d4896ad9652972b94b730ddc177703770976c8db034c8d3234cc4d322a2aa0211651565515560250a4119bcecb93588080a42c00000a00000000001acea2012aa149600000000283d558c6b5cedae7359b122900100022c052000580000000014084aa80b000000588e9e8f2f6ceba71efce384d6772dcd377373a4d0c4dcb32b28058289484a82a0a82a5052288b496d965b6595562a2504b092f3d49835cc280000002000a00000000001acd802c0962805800000000f5e71337a4c4a66882a0400010a9420582cb0000000000000000148b00000874e74f54c6f1ae38ebcb5258b37ae7a9add965297137130d4b32a20a4b11650014956596d58d222d55215651562c44b0473b1cacde02c000000000000000000000000d4b20082800000000160eb1212ca1000000010a80002c2028000000000000002a000000237d7874975c7b73302c6b34deb9ee6b773a9a4d231372b0d44ccd2b0d448b48b48b562d8955458955652280b01065cecbcd37cc280000000000000000000000000d458808b00a0000000165344040000000001280200000000000002a500801480000002160e97994840160e9be365f45e3b9bdc58ccdc33343334aca922896962852165508a94590b33cece98e7359d64b90a0000000000000000000000000006f1a8804b00a0000002c165350008a20000000000008b0000005200002a512c14000004a22c0002a22f5e3d4e73af200582eb157a6f8d97bb96a6b6cd82d32d0cb508a5cb448a500994dce79b3a6312cd64d640000000000000000000000000000000588d4d644d420a000000a000fd02bf3f7f410f80fbd0f82fba3e13eec3e1bede4f8cfaf0f92fab98f98fa12bc0f713c2f748f14f643c8f543ccf445e0ee386bac38ba8e4eb930dc22d32d0ca88a2288b00008a22c051bc58f778bd5c17884288a20165160deb917b38a5eee03bb80eee03bce30eb9c2ca840a0000000000000000000000000002880000000dc9600ca8800a0005003fffc40002ffda000c03010002000300000021f7d24100c0000000020825befbefb2cb2880c30f0c235e430c73cf3ce39eff00da4d06926134d349041475f3853cf3cf3c30c3bcf3cf0c31cc00000000f7df7df7df7d200000000000000000000000003e7cf0803605df7df7df7df7ff00ff00ff00ff00fefefc41041041041071c30d3cf3cf30c30c34f7d341041041f7df7df7df7df7d30c200000000000000000010834f2801af7e28638e7befbef3cf3efbeff00dbc10410c30c30c1041014f38800000035c7df7d341041c75f7df7df7df7df7db40000000000000000000004f0443cf3cf3ce3098e3b8c30d3cf3cfbff006f0418cd34d3cb041041041041041041f40000d4d241015f7df7df7df7df79c7100000000000000000001c924e24630c04d0d877b5d818e2032c032dff000c10f7f7df6f3cb041041045b4df7df3cb08010b09000f7df7df7df7df7df7df4000000000000000060492462460c42d171d52586faf745c4813218ecf1c73cf3ffdf6f2c104107df7df7cf3cf3c200c21005f7df7df7df7904104100000000000030c310638a2c865e187a7ba9706f5db53b97460a69e4d4ba0823cb0d3cf7bcd241041f7df3cd38f3cf0800077df7df7df7df4800000000000030cf3ce34b30700d754ae69ada6e99ffcf9f2c38ab5dbadb76166bac8e04ca67cb071f75f69075f3cf2853cf3c205f7df7df7df7da0000000000433cf3ce0c60c724a5d7e2ba8f14182ce6f2658688ec9ade7f069a6329981c69c8f2f7b41041d7d57cf3cf3c03cf3cb01f7df7df7df7900000000001cf3cf20118134511861310a0c81b0e4e4c1b3bd22bafa7dff00a3529ba82cd9efd645c4bcff00b41468434f3cf3c03cf3cf2cf7df7df7df6900000000072873803ce386284637ce57469c396a1979bfff001d30cf7c36eba90f156d3d880908759be200d08024010f3cf2c03cf3cf3ef7df7df7df6100000000cf3ce00120e19725edca2222915ca92f5943f2009105fbeb0723fe3994e08f4f092b09b4668f03c210a0043cf3c73cf3cf3ef7df7df7df4000000013c13c800e1c9195358f97c3ff002ec7fef7dfeca938c0811ebaf2f427f0ef3f6994cf742dc49d1ab80f0842c014f3cf3cf3cf3ef7df7df7df4000000473cf28010128c088c37e7cd7adfefd430f182049bcb3c93c0a3eef3be1c6124f388ea357174b766aa034210a00f3cf3cf3cf3cf7df7df7de40000014d3ce04320614b1ed8363e6efac72e72bcaebcb38bca1c83adbedb21beb8eb3cf3898f3079d2e698b6a10b00528034f3cf3ce20f7df7df7da4000003c73c034804a2c9aef5ece584b9c33ef0ee6e76e3afa99f892abaca65a813cd9cf3cb8f20fa1547581ef00408034200c3cf38000f7df7df7da4000053cf280080185102aa5c161c3dbbffbef0c79077ced79f206f6ca6a865aa7aedb8e34f0b7cd3b7a9166ef28014308b00000000000f7df7df7da40000f30f28028120638613b0f4d61c7cc7ef4ad236e1e1972df7753bdfaf74b6e9ef2c7283830c3b42da1a7653c200d96528000000000f7df7df7d840000f00f04f2060091870b3f79d72c31f5d5c1db78cd713811690b2fd22143df1b20bee3c3870d9e4a39dd56a3cb005ba024000000000f7df7df7d041010f14e14f00f14409b043c38d75c3f0676500a21c5003db3ef4873cde4e1c54e7492bbed163e32451f05c1b00d2c034014b00000000f7df7df7d041014094a14e048103300abacf2c30e11006f06fb8b8312cf3ce3478902412ef5d0b3cb6b6fb60efae7b88eabd2843ca14a14f20000000f7df7df790400100bca16a14008e2c0a3def5c30c072d6a712e012aaeb9c831d67004dafa923c89c7bbe7934c33d5804a36ebe0bc896814f08000000f7df7df690400001bc002a9002883408bcd7af39d06e5a756e4c08e18a2433efaa320b08f1a465a07a0051a6c35ff29501607e2b4a92a00f0c00000057df7df690410000bc0168be0281141af6fbef8489065f41c66c323aa1057b6645284b3878a288c37780024486dd78fd55207cad1f48f0043cf3cf3c57df7df690410040bc01e0aa034628db30debf73ff0058fef5c5ec2841884d67e78b3fdb22caaaaee3c580004a92d93afd556a34f01f68428034f3cf3cf7df7df690410100bc03e4a851491ed8b0f20dc01bfbb8c14d200830ce19af3c67865e68c02a8696b3480365aefa3bf9452b14f01f680a8000c3cf3cf7df7df690410000bc01c528555db65972cb22cff0dba0ccb88334c046305b7973865c5c622a8a89bade91cf3afb7ce9043f90b01f6d041000434f3cf7df7df7db410100a81a852854c4179176fb7bee90a8a331dfee8c3964401c154c560d14b345a230751ef8c492b9f069461d80f01f7d041000000c20f7df7df7df690005a872846955d91204f6ef47632cbaadb117ff0092eadc51279779c04134b0801799af73fb60964bb2415410a0f03f7d041000000000f7df7df7df7d0005a0dbc028020f02dc7548056a92a9ee396457625920744479d107d2659093e32e2978ccea0eefbe5c50258cf01f68048000000130f7df7df7df7d010d2809e594a3011aaebb1ab6a6b60657380c6bc9761b499c6ed8b1443567146f5dcf7ced6ab6f05179502fa8d00f3c020000118989f7df7df7df69000f2800c92800861bf7b031f63af555de5d72b59a881b632b3e0e308c14a35e423509358c218a451f7d542fa8528f3c000000e04ffcf7df7df7df61000f2853802823c547653eaf47c9cef0fc08551a5a9ba20ed9a0e9d61ab0d0dc1c1486c60c208220547c412fbcf20f2800001c13e5a8f7df7df7de40000f20f3e58229ed231436718944138697efd3649e83a59aa44830aa191ebe90931843ad4c60b6981351a02fb4f86f28014f287bf630f7df7df7d800014f28f3a69689241e84f207ae6f2bff001994632b7bfc7a422ecd9e5cf31e9611d44432d031ff008a729f69296f14f8af6c014e16e421a0f7df7df6900000ef86f82b8618ab7d6dd29bb1b426d6babb839cb383bd5936c807bd2d69a4dff502caf2d85fa283dc6c0bef14faaf7db0003e11a6def7df7df6900013ee96f84b145a651decd5f195a96826945abf76fadac113b72f6895504b61de827bdceb5945960898000b6f34faaf7df0c733d10abef7df7de410005bef96e84e0459631d448579b9dea810eea4997f9ab9d59ea13c3be16ae97d899f0f0fad0ff082961210096f14faa77df3c9b6299fbaf7df798410825bee96a94a145962398d6bba24229b62dac6d8509a8fd3cc9e7a3bfe8241e22afea38439b283d203481609ef14faad7df38350042fa0f7df410430825bea96a14a12596cbd267abc5da01247840826246553d5ee82e4c9736dd377774c62488b5897695100160a8810f29471806ab829efbcf7df4b0c30827bea94a140004be0b04313279f1c047d73598f68be2d08e357550bf2ea3be5be5e4b3e180028778820960a8e00f3c34d7290279bef3cf7dfef0c3080f3ca3c81c0000aafaae0647a3156c52c3b75c9efa25784ad8c9c8372432471db55924a2626f4da44209627c00043cf3ce9a0424bac30f7dfff00ac3004f3c83c12c01c0aafb2c3f5f46e2113ee0d9278e79c7f929074bbb62dc93837b7e951caac0ddfd3c9908a275b400000205587fe0c1045f7ff00ff00ac3014f3c13852803402a5aa003ccf63ec8f7e3baf092863cd018ade5a7023c75fbcfacffe38a88730567f50aa814a00000004ca17fa04104df7ff00ff00ac3014f3c52850001402af86b234b4a75348800e189250d18233f676dacb78aea061c37f9fd60ab2c10f008a96092f00308149590541041f47f7ff00ff008c303cf3c528528014128ad6bacb03674b18ea6bae3f54d2f94d7a2515519398729a8834528d1a440ba96628baa82d3cb0cf5bacfa41055eebff00fec30c30bcf2872852101002ca5ed96be9930c4cdacc282ebf6aff008a0e1610e573837f0f8a3842c48e37f6c63dea82b82292f38c2a6d5841055bd10c30c30c25bcf2df6174106952826abb5ffd318c5d8b0f04708571396cb6b450e59f4ad37752673be898e6f946eb6aab54ef8e38a5d68a904107f0670830c30825bcf15e45b4d06910426bb896f310011d4b4c24a0fae5e338351f13208ee7a7fc309a48e518343a9be1eaab0f7ffefaa3957c904107fe5b0820820825bcf15a55d79128538a2bfb723bc1476d547aa401b538178ff46bc7d2079ffbacb1baa38838c321e707e9970c3dff00faec0b4690413456f708208208203cf15a5de40028128f3bfa84944bf9f319e40d724ab7c7e82e9659aa99c323bf716863f871536dd377e5922c30f3ce272706904127f05508208208003cf1487da4002852cf0ff85a2a141efb8c573c63e28776e0caa97df8734c59971e615fd949ad13b847c22bdcf0c30c313406904514947308208200003cf14a34800120510a6bf8529384146415d641e3137c39f0aff1696ca4d23d545745d3021f9061a4268a290f7bcf3e33a0a6d05d04c13408000000003ca3ca3080461ec0086afb1e9bf75f6c57c49785d16de571e7e15b2421cf3df7ff00ae08aacc603aa0560b550414e30fcd0107df784621fa00000000073c014f00a04400b34a6bf851c3778c45f1c496301c4575fe2a0a91aee83d9a5ae8a8787882a2a5eca1444916d34d66c343275e47d07f8830011cf3cf3c001d28b1c000b1486bfaf3c3742ba165da24f2023aea096824c4911593a815f7f3ce0046d63c41778275475b5183e6a3a4104799f602f3cf3cf3cf79f02768e74204e14169ac29cf90fa91c7c164c1d3f69c72a43dfb720829b6951604904f6625b46ba4cd51e41c455cb80bb4107dd02e00f3cf3cf3da41c43f40a4423cb3c569a4673386b8fe1b75d893e4e1258d6990b8adf9c18139b9d66d32ab9803d45e0a6d465045e2d0ff005c156b801700f3cf3cf6104105da45214838138763abeb5bcd19ee68ee256a63c0cb93dd65d114b1c3c15df56da5d41205382c18c459b0d04122f9d10edf4b8d5481fbcf3d84104177da51a10128f24fc6992d665d128b67035fefe7ec4614e89428eeec180d96ace7ce5e602179d9efd43c159c7369d373fc30dc19ff000cfbcf71041041f7da0481862cbba1b26b26505cfd2525198cf44ad0ab016322cf0a9268f3a78f55cf0b0ea835eaafca393b33cddb11771fbce0407613fbefc1041041f7c014020b30d922aa895e3b70390df4dd8a895d30be5fc9f55a29cb9c757a6044bbb5ce987dfc2c33eac021be9fbe57e490d6d3792ffbefa30c30c3ff00032821ca9eea61a0dfb492594edb7f768322ec8485180c559dce68f9dcda655a31cafc6d7ed00f211cf2fb61e3051f0eb1c2c73127ca208638ea9e998910133d2479e8047ff099e644a95d5e4c4f0347e4ebc91684259bc462594a84b1487a8cb8c4faa034313fc18a1741726d620068330bef4e4b6392bb4328fcaab8bdb2713fe8caae455f7750497cfcf0882fa6b15aee9bca36be16866c03eb0c2454fc3a1cf2c33f4fd1cfd0c7e4d5122fcb2b8a4ae4aa79a6ba6666c69b57c6da389ba50bb8375272270e65ff004431c60424e3df5776edbc7ba92a0c2e6acfeb38f3cd0a4d37df0820e4448e17ca239ac9aaa39b251460f372b794a228bbcb30386ae60706bff9f525e6b99ab6ed641f5f03617eeedacb0c3fd4bf0000f3853c1cff002c430c5c13a7f33909162aabb44ff2d030a730bf24af6d2d979250b674cdc1c4d17716cc57d4dd821143a1ca1b6c30c1eb0c32a4b8811ce2073c6cf73c438d24f04f8c0347828a053d68c9c19c1ca31a7cb1045e8e1b0a010090f501f39ef5ac6023d76df56e65b216beef366b0d7e284ee73cb3cf3cdd367c32c73cd18b2cf822a66911be57ac662c30e3fcd93064115e7e994dc0355f70a9e50ee42c9cf2a96a1789e0e02b6f510fac32130fef3cf3cf3c68b2fc900f3cf3cf3cfa6e2b95e06f65728b0f79db041c7df6d392cb70f4e362d9988f00410f085244322910f78056af84103f8c77ba0f6fbcf30f3cf1fad8e0cf3cf3cf3c684e3b5cb8236929b7f8bb4183c769f5db2d8d350901d112762492ca21b30d3ac8f4079da3b6354ed89f0c306729efbcf3cf3cf3ff00e8f3cf3cf3cc34fe5247c3c2bb6ae4fdf6505c579c78030cbd0c38e57296dc64787bfbebb767052943e8509ecb9af078ff000c30befbef3cf3cf3cf1b4f4f3cf3cb3cb0880692ef1e899830c24b0c32df55b51041d3038f51b258dec1e7da59b033c287af082fbfe92b3c16d674bf867befbcf3cf3cf3ce225d8e2cf3cf3cf00b18a59f21041d78f7db38008c34e0243c6000000a28c0546f8b11cb72fff00fce6fb071ff333fbd6b3a010c30c36fbc200000d3cf2e2cbb3cb3cf3cf3c349ea804100424db55b0072013cf1cf2ca040000b91e69ce0c4acfeac569149ab04d816b631546c0000000000013cf2c20073cf3c0d3a34f3cf3cf2c3f186104000436cf1e21080473cf3cf3cf0cb0001657dfebc0c0d09dcb9a6f84b82b8d97d405a900000c30c00043cf3cf3cf3cf3c5c3980000f3cf28965ac0001000400b3cf2c004f3cf0803ce3cf0c016fe4bff00fd70131db60f7e0d238322a298e6a0000f3cf3cf00014f3cf3cf3cf28b8b5c0000d3cd28641ccf24100004102433c63cf3cf08520000010814f0e3ef4efa2162fac31c2c7023fc5e66000000453cf3cf0013cf3cf3cf3cf28f97dc8000d3c000fa60f184120630d2dfff006c3ecb6f0a28a08a18cb30d386d03b2cfeaa30721ddc4622380000000c33cf3cf38010f3cf3cf30f3cf2c60da7238c73c800ffc40002ffda000c03010002000300000010f6dd7df30f3cf0c0430c35ff007ff3f3cf38c1c71f791d68328c73cd34c210c738c33fb2e70d7ffbcf38e77ba5befbcc00c32c14f3cf0f290f38000002ff00db4d37d34bdbefbef0c0410410410410c30cfe3da6507725df3cf3cf3cf3eb8e38e3bffafcc30c30c30c30f3cb2dbefbefb2cb2cb63cfcff00241041ff00df7df7df7d34dcb2dbef3cf3cf3ef8e39efad075f55043f3f2c73cf7ff00ef7fff00ff00ff00ff00fbdbc30c3d7df7d0430c3096fba88238a0b7cbef8ecad349cb6f7df7df7df7df7d6fefbef3cfbefbefbefbe0c5a6527957dff19495ff00fc904d671c7defef6f0c38cd34d7c90c30c30c30d7fedf7d03d3c3930d3c0d6ffdf7df7df7df7dfcff00befbefbefbefbefba0d905d955a4d37db64236b0496d66d45dd4feb6043077f7df6f3c90c30c35fb6f530c34d6752d377c0c3fff00f7df7df7df7df7da7efbefbefbefbee8377115d55da41f46b80843ae221721c519f532df53efbcff00fdbcf6f2430c7fd397cf3df7df6dd4bcf20c6fff00f7df7de67fff00ff00ff00beeb2cb2cb2fae009f59055d0e7fb240d6f5d968a7b569b0397bc204bf30cf08aca63ba84f2c3cf547cf7dd79f7db750c37bff00fdf7df7d876fbefbefb208238efba98736915d91af7a89bf82a7fa32f4f9fb756ad1a670aa8b7ad145d3eb489fcfcdbdeb55cf7df6957db4994eff00ff007df7df795befbefbee863befb8d7f5ff00e71002c0da9c0054f357da1da89e6dcd2ec9befda87f214450c4caed99f3c7d2ff0001df7df7d07df7d668f7df7df7df65fbefbefa209efbde591428ef25c73d1363cffa1d7e3f103bae466428b4e2d6cc9e64cdd49a6c341593719d0b231ddf7df7d07df7db5df7df7df7df57fbefbef827aa765a7e87bfe9a3b896e582f28e3f0db307ff008b70f834efd68d1a5889a8ef7cb7a0fd92f7fd9f490e5f7df6d07df7df7ff7df7df7de5ffbefbee8efbfb6b179ec29fe7f1d94efe4d058ac48fc257174d6b7903fb95c65f1459714f95fc6227b44dd16ef84397df7d77df7df7ff7df7df7da7efbefba1be1796c191926a5f0a34bcdd4a7cacbe0be59f904c58c3b4ee2430d05924835dd48d30ffa644b9734dbb650e1d7df7df7df7ff7df7df7da7efbee867bfe750d59104cbc3f39d0e6a8ed9046925d645ce890c6007c49607ffaab26c00099c4bb19f2933e9ddb66d8d7475f7df7df79f7df7df7d9fefba096dfd9673797f1fe5d63bc4d567a22960ccaa2cfeaec6280460e35f31ff4f393c3383eb2db0590ba8d9ae71f5a6b4c1f7df7d95dff00df7df7d5fef820be7698f7e458f7454e8caed0773870fa0af08a56f5b3dce0e3ef7ce7dd4e34d9c810cd6c918eee9f049fd3fdbfd92d7775f65f7dff00df7df7d5fef825bef7505d845d67a71daece7b5a88afda3a9cff00ca3a54f4a6210db3d3fd69aadbcd2431e462210c4632d5ebdfb0f73d3f7df7df7df7df7df7d5fef82fb1e5105111c377ac06e5250a636ec06a371e7bfa4318737c427442284f3fcfc207287fea4add197481f0f72ff2610e3cfdf798c3f7df7df7d7fee82f81a6ff00c933833ddda1424ebee2d15a8559e95796daf8c6564796d35ee38277ace63c3c6507ebd472731fd3bd3a71fcf0c38c30c3f7df7df7dfff00f92f95177a00af400eccbdaa48259878bc99ce449fde158f9dbbd5c11f227d3f047ffbb3d772830652ef896bd37efddb5e9bc30c30c3f7df7df7dfff00a960d555590472431d751bd30aeb4f815e4a3460f555b8152eb9e431797a02d5e9f9ecebde35b6f32a2bbf8feb93fae1fe9f630c10c3f7df7df7dffea920fd457714f5936f9718d2f92d0babc5b3611953dcbf0e4d4f432bcce4f77f76486beb4d66eb0e38e6815775577849829f4b0c30c357df7df7ff00fef801e9a437d4f3526f1545beea281a22f9ef33d379cd99751475d9c2ab201129ba382f7ca0ff009220ff0017a315d475fa45814d4f0c30c3afdf7df7ff00ff00e800e9a572eaa00947a4bb8a984ab227d275ae37201305e01d3d99f1612c7f705dae92fcf082f322e67bd4e5d6a6f5dc410b7df7df7dafdf7df7ff00ff00a870e9a5b8b6a1c369ae779ba0aa5e6ea8a07af07194da30803446657016fdb76465b8fcf388c735af6f440e8af975e8ba0409f7df7d1fdf7df7ff00ff00a920e986a494b1837b8d7ab7f15250b7cd89b038baeb5d40b800abdef548d1664a16bbf4f1efaf6426671449a27173e8f00035375f7df7df7df7ff00ff00f820e90485346795bf9f719070c98f0658838e1a4506534d6cc1aebb60f0b12482f3bea3634b3b564b57553506997feffeb000b79f7df7df7df7d67ff920d51d4514a4c738e3b18a01e7530795521071c9ed928323242a5f0b0c12c88010ba772a4487ae48d71616167975fdfeb000f7d35df7cf3df7db57f8a5d171447d269d174d777629d7cb369af431065bf7a5551b6a2f91c324518a0bd16178ef78d7f402ff00041fb6d95ffdfeb000c7df7dff00ff00bcf7df49fa05c9dc823c530b3b7362dcf55f6595282a8511a3a9d5fc24ac427a6d559356f7058feae87f7b511662116b5b797fe8fe000003196dff00ff00ff00fbcf49f38d450dff00a809902a46a1098ec95e3411a55ca9de1ba7752ea8435df1ea32080627cd168b7afbac2ec700357f214d3cf080001057caff00ff00ff00ff00ff0055f08f1c06991c114d2342330ab932494e7ecb002d53ac4e5f60a8faa9639e6cc823b181a4b8b1cb39f1e9157d7ff3873cf2800093de3aff00ff00ff00ff00de5df08f3452c03000424be12ac4cad9edfb591a2f7dc4573d63c4134baddff32e60530d6df0a373c37414ec607d6bfb4d2cf28008b3168bff00ff00fdf7d97ce00f19f2a5aaab2a0fe0203dc84bd65ebd01909c6ffdd7f539168c21b9937a8465098622b87df77eccd9217563f51fa8f3cf30f45bcaff00ff003df7973ca14f00f031f72e610623013cde89ced1408cd69c8f1689c25d199d141f3cf022abc3df55b7cccbfc57d93eb7cbf5cdec5389329011fdf7df7df7df3ca0ff00efee964db7b958780e59942b2e8f24c0faab0a0759ce1924f84223d53e67732afa7fff00b3b1fefdf8491de3f795fdb14e223b1065f7df7df7df3c13fbdda6f6ff00b73735e995bf784ff41476913871ab68a4a4147aa5561ea47e8eefa7b64cc715c1367794091fe3f685ff00f0c61e7c27dff7df7df7df385bfed596f1eff62d63926ed1202902139b5f745ce566e77c599ae1e99f9ce11b8c80582a6791d14f5d850c1fc3f689ff00f3c6a77529fbf7de6577dfaa5bfbd55575f754191dd112b1f8cc8cd98892b93bc3814813dbe97dcc8ec7592e51d3a21bb1df2d7a16c70edfcbf682ff00e048dfb577e1f7d87df7ff00aa5fff00d55d35c5f458991d8a672c87446b85de1bed98594e1386fa157ade2d02703820c0233560bf565a570438e7dabbcf6255545637fdf7d277ff00ff008877df55543fd7e557a8e8bbe8d2677f479cbfa99702e039051638ded80452d7c98218f0224cc2554d7bc7563ef753c3ff00734a986d7f3cf7dfd3ff00ff000bff00faf92c9fd7a410462529a73a441360ab8e9d5c4669fd0d38c22abc6fb81c19472be17d5d56055b5ac32b71fcb34f38cba140be7300f7dfff007fd887ff00f2e99f9f5fa6954275666d871f79e99318581dc819eee25f6e0c4ab0cfa3b4e982cce5dbdda2ee6f5929bbbcf3cf19eb673edfde45f3ff00ff00dfd097ff00bbed5d5ff3ae9a7f6626c88bfee23383de89489832e37089b7bf88a6f433cc86499518987f51c8af7d8ebad3d3ccc7199d7a57d05bf7ff00ff007fd8d7febd7d07dfd7ae91532fbc8a00dee0b9ea8dad9170aab5270f9be68833a49a62940233b67725a1fdf5c30455c33db19cf0bb44f28f4df7fef377daff00feb57d055fd7beb02b15805c9df4d2220931b23ac9c989ef7ae08e2cec0c772df39a69a674f2cf5fd7efac12ff00bcf88dbd927cfbdf49cd39ff00ff00fa7ffd777d1dcf47ac70b7f6bec37f5a2b28cc1c8ac7919c5a07baac2ffdfcb830f6ff00bbab364684b124558218166d4e7372f4cf3ffdd65bff00ff00ff00ff00ef7ffc6f386beebefcbaa305fccf5d9c25e10720651e658576ee693d6f513811e96994600eacbf6c745e65a384ef9cf39b8a39cfbfafff0065fbff00ff00fbef7fafef6f7faabe3efbac4c38e2eaa7ee85c45074a02b270e1b6176f7f9b8cef605d728a33cddeac643b5833dbffefa8a81adcfff00aff659fbefbefbcf7fadef57886bd75d3bfe3d655bdcbe92cb8ea87626765125565164d44edbba2a61c2a20845486cd42eb3bfcd36f7fac23913efff00a330cffbefbefbcaff00ad4f5b9bfad71dbaeeaf5a6e8e8654dcb5338df36b94d8d159cfe1c04b4eab221184a6102cf83726bde62c34cf3d8af457cfbad05002fbefbef3e8ff00ad527f53fad75c7ad8fefacef418dfda46d21a0677756202fab4a4b59c3833d41cff005737ae336042973b2cf0c30c62fa520e04aa243dfbef3cea20ff00ad567377f3ff000fbfb86efe4b338b6930c14ce7c45f01cff9eab561d389f14db1db90058d57da1373cc215dbbcf3e67d4f0505c28d156c32ca20830ff005fd36334b2c59e7ead5df22f849269c60f8b04952197af9cbfc683c6d18b0d12251513f8a3523ac18175070b9ef96e97495f74e635010c20830c37ebfddb4b54f3c36ff1b83f7a273b00646794dad39b41b77e22752b3349ba42c9f5989fcf2c137464d749d1ee134d2e871529996a387cbf3c31dfff00ff00ebff00ed41e49f436f52bcd7c1eff7fe99e14b08b9752fca788a91cfac318acb59d77dd7618db6a86beb475f9ca4ec62a0e1a34e64e19df6ff00ff00ff00ff00fca61fd513935d4d155bba0017efc023d55297c2adcdf62638194f376eeb5611141606379d28a20695ca8445ef20845d758b98002d43ecdcff00ff00ff00ff00a5bf3a80ab7afc7dd7d7860b940ed6432de1532b7d519db40ad047e9023a3478c6472f2b66e90edcee019c67cef0c7c8c5f48404277817f0ff00ff00ff00ebefff00fdff006677f27d963798e55ef5386beb3c3de1a194b612a3e2a83486f9824467f87c33280b624536afb64984e0b074f5e6446ff9cd5441f7ff00fa7bff00fb7fdf1a575173fcfc273ef6a35514251bf512feea22f9820f1e2fc48380198c4c49a9897f6e4d7fe94e28428002973f69c3187e387046f7fa8eff00ff00ff00ff00c54764d74f661ceb0b54b668bc8b98a130f26d57df14edf7ae460d70c62885d20875d92def0e23d46e2931cf577664488177833121ff00da3fff00fef3f7df43a4b9e795b9bba69f8454ed933aaeb3a0550b37230f2cb8115c880b8bbce36d9bd89de517980d51ba783b92fecab08f15ebb365ff00b8dce30000e0faf34c7c6b997443c18f4e80be4bdb0a4535ca242657c751e65d41d73864309da07c3ebb2f5ebbfd45b7eff4ac32256a2e17ce373d0d38c534dad1b575cb7f0e5d7e9685149d11dc23de6b20f9d48ae6861e2d83cc308ecc5ad5c070f43db819691fcef14df762a7bfd9302db37573a3320fff00037c7edb6779c751b0dd732c65e323ecb37294c39649945d10e56e6b555acf1d4204a76fbd5a47e14830a9782b7cf2c376c27c61fda5aa28a1e30c37c72db6d765df5dbac4f7c002dbec66abe5e2a8d95cad9f82a96920a0bdd975f09573b1a6a57b4bc008307fcbf824f3cd1b8263b20d34c8c641a7fd9f558d32ca6d73d39f8ed64a2f28982bcf7dcc6634f09c8278ca4edc4c6e996fe9298433e6dc2dc449082ec928df7cf38538a3ea44971d89f6332905b4dd9fb9d828cc440ee18b030d072f29983c182385b45f39abd6ccc96ac6f8f9ec7c59b955800942681a889e7f5e24e20738b22854f38011e784c92f7d69688a3359df3be3762dbdb4f4245f9b567fa49324b737f919462864cef5fb1ad17f2111877aade0ca44ba69fb3cb3cf2828a71413cf20320205261b4bcca8b3bb68fbeddece7f0c7d60992ffacd071503a5203a2a402a09087b0d86645e272a388373b60a86e50bff003cf3cf288cc8a8714f2c33c71cb8a3eb4b2c638e4a5fbb6ca6041c3cf2c3c6eb5cbee92bf5287e1ab4c81c247bc68e929b4788b4982c972acade0b7fbcf30f3cc2478cd04f3cf3cf3c4b66feb0a56c97e6ae8c2b6de7c769f6db740d5c51394e294b8d2811c11137d56f7217c3bcfbf8fc9f63ab26e42dff00bcf3cf3ca3c9d4814f3cf3ce347de494b61f3ebce6e0418001d79c78b38cd409156ea41a0b8e427d090c2d42db901675ae04b9293f2bbb88a0ff00ff00ef3cf3cf3ca22ca1814f3cb3cf28f7f8b3895484241f55f3cf0df5db45210c4d0c20636f9421196800a171eb8475bd629a137754bc3590f2fe77fefb8c30c34f3cb0f4a160cf3cf3cb018cc6f8e9bce1d31ffeb45f7534954347d57df3cbc205a60a0d0225b027e20b3a81ddb03aa5c817d07c2033cf3afacd3cf3c63cf2b48c330b3cf3cf3c0d4d9ee8208728a98643c81de4c020c38630f3cfa77736aad2a3a1fc25eb0ddfacd161d47250855bcb0cf3cf3ce0c738f3c83cf38a22718c30d3cf2c7455d28830c539801fd2c779d3cf3c718f3de3cf2bc933b17f81a6baadebf586dc16ebcc5a7987f3cf30c30f3cb10d3cb0cf3cf28202cfcf3c034f283075030c20c34c243001cf3873cf0e0bce3cb30f2a5903b2d6938d43ebbdb62e4139f7cbd68ddcf3c01cf3c33cf2853cf3cf3cf3c1c62bcf3c234d68bc28381820c74a60d4c00914fbef9eda20c30df52880f752bb6bb6db9d6d178cde49d0e3d1cf3cf38a3ce34c3ce04f3cd3cf3cf341c5475f3c21c100f2122a1083423011d3f7cfa8c34d85304804d5b098d3950aff0038bfaf1015e0238d9ee77cf3cf34f1c33cf24f2c53cf3cf30f3cf1c90f0fbeb4b3cd49ffc4002a11000202010304020202030101000000000001021110032030122131401341325022513342600452ffda0008010201013f00e3afd1f7f4d0ff00434515b1c922d3f5dfee29155bfb94514f86994f635b2994ca653ff8aacdec7ff1b7b1a2b81feca8a28a677427e957ece8a28a1e52b12c50e0774597b28a28a28afdb515c15b9a43821c1a2996278ac374277bdfeb971216cad9474a1e9a67c7438b3a99d4cab12ad8ff00637b2cb2f624259bcdee68713a0e83a497617ec5893628e3b0d0d14cee2c2562cd7156d9f917ec1b22ac4ab358a1a3a4e93a44a85e938d8e0871677fd6b3cb22b6d1457b4d7aafd98c50bf44f15faa55fa4bfd62c53c2f7d8d7eaeb8ecb3a8ea3a91d4596597e93fd52cd6db3a894c726751659d458a4751d4290a45f3cb73def7bf5922b7d8e63917c36cb1485314cea45f235fa57b10b7b2731caf09965e5eeb3a8532331484f6aded77c31fe9622df39d0dd9785c4f36290a64664662e363f45fab116ed49a4395b2cb2c42cd1db37978b2cb14d0a4426277c4fd27b973c45b752748949b65ec4cb2cefc7798c88c9321313be16fd85c4b6c76c9d235276d978b2cb1713e08b23234e627bdfb2b9990d8dd1aba8c7b97131f04591669cad0bd2ae55ccc86c9b26ed8f6a2845965eea1f026459a4c4fd25ee4366b4865f33e44cd3641f617eb3ec8acca46a4ac6f6a2d165e5eeb2f81899a7234d8b73defdf5e4599becc93e1b132c7b98f8a069b16e7eeae18fe5966a325b56d5bacb2f8e0cd36c5b5f03f7d79596cd425c0f2997cef08d216d978f4e52a5ea323e30fc1aa3cd89ae04f2f6566cb59a795e4d291176b6cbd26e89cefd4fb23897824cfbcbc751d4751d637b9ecb1b2cf22450a22438e2883a669c85b25e96a4fe97abf6471a8c90a2521a1a28e9144f8cf8d9dd16c522c58784cb3bb169b62d11e950e2d0b084ac9c29e74e445ec9be17c1a93ac4216efd4fb163558fc965e2cf22a475a5f475a1f725163584ec586484c8ab229214923e447c96390eb1688b1f74490c83a669bedb25e785ef6e90db6c8c6d8952e5b2f72133e8d478658df72c4f2c536399649111624c90a85248ea6f1450f162629098c6234a42ccbcf0bdfa92b75884697a8b087e0d4637d86c78b2cea91721a91dd17944712449084b167532e4548a79b148ea6311a6c8f7597e79e72a47dd908dbf5562e9927d8912ca4d9d0347c737e10b4356bc0f4f517d0dff6b64458979258459488e94a42ff00cf225a121e9c91d99280d5613cc1f720fb65f33744e57212b744524bd558ff00624fb12245e110d36ce98234ea8ff51f82714c9458868888fa2431162442269355994d5d31e9c65dd0d74f9278427889a4fb2c7d0f9b525451a71aefec326489781bee47c9a515e5929f6a2d334e545f6356649927e10d9e4aa121782448f05f712685a9f544274fb316a45a27aa894ed9a73649a68d48e5162668bed97c17b64e91276ec82b62f61f92631a1c45d88cc6eca77e45368f965439c99d2ce925117819162f048914c4bb8b08b639168f968f998f52cb2cb6211a0fb168722f975658d38d2f5d61921943456132c4cea2cb6f632221923be13d8ef158a28a653c2349d4b0d8b91ba4376c846d8b9df13f24863796ace93a4513a4548b43d91b6c4486848684b6b28a28a28a28445f745f61f2eb4bb508d354b8ded7c4eec91563a3b6ea651d290d6521086328a28a2b75145142474888bfe3cac9bb91156c4b6cdd2f55921f2a45091f43f386b6d091456e598f8e5d5952c69c7749dbf5592df58a2b62d8f35c15c0842e3d577212ee88aadb27488af558c7c7456165bdf59be0a1612edc52748f2cd3572dd37de84a97ad21f23658b086b8eb72c2c7d716abec234976dadd220adb7ebc87b96d636211621f7db4572a16dbddacfbd088f65b759d46882a8af5e68687b93d92f0493231cd978511f675e8222b6d6d6e91277220adee97f29890f73f424865145668ac3c559d3dc504389594b0f1f5c6b34c5c5aaea223496dba469ab6de26e97acc7c8c4f148e9121b1bb7ceb2b8b5df617834d5476ea3a89a6aa0b1a9dfb7acc787c5622cb10c7e315b28ac5145702e2d676c8f944552dba9dda42f185ddbf598c7bdef596b08656ea2b823c5a8ee4c82fe4b779d4112f0cd256afd763e15b13c58f65145722122b8192f07db34977dac87793c6a7e2415457aec7c2b2e84d58a99d235bdecb4596b62111921be064ff001623457ded9fe26978c6a79485e171572bc32f81bc51477484d749d4db3bd9d4ceb134cbe2bc212ec45224b8755ff1c697e3b757f120bf8e25de6b8ec6f918c6f1659658e4751ddb2b6de5a3a4ee8522d16379b2f162c4109762a9e1f06bf8c43f15b757e88f8585f9fb0c96cb2cb1b214fc94b14289d2561e2994343896d0865965965e108d38e1e1adecd6fac43f15b757ca12ecb105727e956f98c7ba38b13148b1bb291d28e91ac58e48934458f7211144552caee3b2f7335be8a23e16dd5fcd0bc0fc1a7e5897a0b824863df658a42675162658d8e43658dedbca11134d65f822e98fba1c18db5e50a48bc596cd5f28fe85e36cff00c8844bc1a7caf85963997263435baf165963933e467c8299f221c90d97b1b1b165088a20b62fcb1f638a64b4931e8c92ecca99d4d794292353bb12ee842d92ff0022c4bf166978f56e894c5072ee28761449c092cdf7db6b6749d274958bcd963785948488a23e362fcb7761c5325a4896933ba7dc524d168bcbff0022c4ff00166978e75b653a175c8d3d255dd0914344d762686b6d8ecac7d09e1b2cbcd9659786444511424242f1962fcb81e2704cf8a47c7a88b92148b25f9e25e0d217a329244a7297642d2f1646092db2f0490d50f67d6c4851144e91f12c242445142cb17e4b97a6fe8704d928b4c95d8a43f0697df3bd48a3e493f08a98b4e4fc8a29096e68a2701a18b3435dca121086493e148484851121085997817e4b9a8e94c7a7163d244b4a54453896b9656c8687db674457d14b37bebb928a64e03585b50b2fb8d62b6d09091188a250961664457f2f4a8969a67c725c2da4399fc8516c50db5c0ff2112564a04a3b6c4eceaee7516363de90911425b10b3220bbf0bf4e52a3bcd8b4c8c4ae692fb22eca4344e2355b53684c4cbd97b2311212122b16591d9221e785fa168734398a0df7144a7e84d7621e70d1289288d6eb2f36f08485112121216d879d9221c2c5cada253fe8519c85a5446284b14573b256a4276b124491288d14514749d2514514242424242425865ec86c9223eb3747793ec434d5f72b0915e9cbb9a6fb566489458e27494514514514749d22894242596cb2f0886c684bd57acbe84e736421d22c57aac8ba9e59498e0388e2749d27494749d2748a224509658cbca23e3da5a6d114de12628b28af524893a64256b0d1623a51d0740e0741d0741d2749d251450c6c6c6f28846d8bb73be35fd0924444bd766ac4d3953a10d0d1629179a28a28ad96390e45979845b62492f41f1a831444bd992b438f4c88781924345898a585b5b1b2c6c6cbd918b6c84525eeadcfd466a44d379921965898a4751636596365979ec24420d90824bddaf728e8efb2501c1a1967516596597ba3a6d91d248492f51fea189e5a250b1c194f165965e28516c5a4c8e9a42497acf8be35fda3a17ff48e85fd9d0749d274b3a59d0ce8674b3a247433a594ca6514cefb28adec5e7752fe8708bfa3e289f123e247c48f890a09092f72f7ff00ffc4002b1100020201040203000104020300000000000102111003122030213140415013223251614260041470ffda0008010301013f00fcabe1e3f6d45cbd21a6bfe9ea4d177ffd557e3a299e8b28affa52121ba1b6cb3732cf0515f1dfe6de561b1c916cf384d89978a2b824c6abbdfe7509618cf07813c5a45966ea379b8f0cda288a9224efe4af99b4da5146d1c4a28a121f81bca58f26d653e1629098a48df65fe9a47843684ef29d968a43586e912966f3658f0d6516589e131fe8243950dde532cdd42923f90531cc721be699636ba3c9627f9e844ddf0b2f85963e8bc242543e579498e35f9a893f8d637d4a4c9485e87f97f4329f5d62bb2fa144aafcb486fc091bfcfa1b1be55d15f05311457e422f16c58ae49366d66c67f19fc6cfe3638336b2994fe0a2cbfc27c921e6ef928b647445a68d885146d45236a1c0fe31e90f4c7078aed4458ff25b1f35ec86936461158b2f378b3c1487144b4ec9688f49a3632995d68bfc97cd234f4bed94791d945704cb2cb2f328d8f4c9409446ba562f2bf19f2469c2fcb176ae1438a64b4c969b1afd05863e5a70b684aba2f1e4f38b371b84cb371b874c6913d3251a7c97e63e0c841b64552e7478e858ae2c9c2c946b8afcb7c62ac846b858fa2b85f159923520343ee7f39625c12211172a2b8d97c2ba6489c698f9afc644b34411155cef35d178be6cd58925cd75dfcb44b869c7aefe14d135e47c1617e321e63122a90b95159a5f0a4bc1a887f97621bc22084bbbc77b3510d7e6bc22047b57048ac5f54fd31fe6bc244178165b2f09885d4fb3507eff003e243d0ba2c4cbe7786cbc5f344d5a2687f1d7c37c23ec88b9d1595d54ca2b0d9658b0d1a9124bcfc64be4408e3c96c4f36596514515c68daca2cdc6e2f83646599a26bb9f34be35e74c58f22e146d10b83c212286328da522d0b14492a23e189e19343ec7d087cd773cc045158a2b8228a121a1e11143450c7636cb10859685866a21f63e71586f9aee784405845628d86d59426218cfb111192f18a36148a12c2c515864d125e7b1f28ac3e85d6f0c78444425c370e7fec7ab0ff229a7f62c210c68a228586ef1b494d2f6c96ac45a912338bfbc2e52279acd727c97843e95daf3122212c325a89129c86db29634f51aa22d486a88b1a1e1087eb115f66b6a34fc12b9797982f029b446562be2d1a8b2ba5f18e24fa57c08af22222c4db141dd9389e06b114dfd1a1024bce131e2258d88a546a42c716bda1c5d9188a23d3209a909dae2cd4f84fa97c08911098a8693121c22d13d047f12142084ebd2149898c4496109e1b1c996366d428a2d1eca165619a88af24624a35db1c377d4be04048422de2d96cb65366d59f1458863108786b878e542450cd45e31089a8bc777a5f2e0210b37feb166e65b2848af05086321868431a2b2b92c32452b22a9135e0fbeb4b0df5af81110b8d1450a384b8318b9b28a7c566c628ff5144ffb47d7f437d8be0404228ac2eb62eba2995c58a251a8e975ac49f25cd7722024259ae97c1725c6f93c450d1aefcd75a1f6aef440422b35d378ae4c4f8515c9e203359ff5f63ee5dfa7ec422cbe945158629652cd75bc43c21b357fb9f0b2f821624fb977e9fb10b8d62f297912286b0c4b290d0fc17c6cbe6e5486dd1a9e5bea8fa1f25d2bbf4fd8845716b847d8bd924abc628da8a47829915e2c64de165f4b25544fdbea5e1127e3e743d885c7ce5615a66ef07f2345da165258bc4f0b9d71544913f6fa63ec64b93f911f643d0914515c1f08b4544f0868a1254451428236a2701aa7d545145124f6b25ef0f9c3de1f143c2f8d121e908597c1aca1bf18b2c44579c2951e0689ae745628a28da6a46a2c9fbe9861f062f43f908d37e088bb2f288fb1b2cb2c931aeb5ec46bcd28b25e5f4af43e7f62f91a4c42786ba2f1b5891b58a39b370e436378ac5668ac31ba763d7491abaae7d2b12e4f0be468b10b9a1e12b62d363d39515289192a13cdae2b85612e1a8fc1a8a4dfb36be95ef12e28785f2349d3222cbbe356c868b7ec869c62b163499b1efaa36248a46cb1e90d342c5899585c58cd59f9a2645e1f38fbc3e31f63c2f5f221ec87a162868ac2145bfa21a7145a10a8714523624ef1b51e8b2508c912d3698e2c4848a28a2b832734932536e4d8fca3d3c3e71f787c639fa2fe3a34ddc50b8d1142691b8b48df1af63d488f63f5314fe932dbfb2d972f66e1cd7f9371b93251191a1f3933ff00227e2b117ec627e3a2231f15eb2fd15f15e7424445c56131ab2a871b434d322da4466c5a87f23378da7f433c8992aa11ef9364e548d495cb2c8d0d358ae31c3e2bd32b0fe4e936a4888b9d0b0e2cdbe4da310acdb8acb2857c6c91af3a47de5af02b4c5355e50e09fa634d718f35eb32f8e93647488e9453f2c88b0f82422aca115166c438a36a3694ca1d705c99266b4ade163fe394c5314e2fe8a80e0be98e2d1118f8af5997c5f2434fed8dc22399b99a5abf445f259bc5d0e66f379bcdcf92cbc36364d93f32e1ff001e76d0a6268ab1a7679e0bfb732f8918366d50273ff18b148d3752b232f1c92166c79490915878ae0f0d8d8d9364bdf07eba1613a2e27f43362fa25068a17ac225f0926c8c12f63957a2526de58881a7222ef3584fce2cb436390e66e239b5c9b1b1b1b1c89c86fc325ede50fd0bad7866f14ca4cda6d6512ef51b1411b6236916d8df0588b2e9234e658b86e2c721b1b1b132122df0be2d8d8e43631fa25ef287e85d565f8c596cdec532e2c9255d3e0be11d39336d14c7b8a6feca68716562b14c45b6884da21a96278b2f17864b316265965f1b1c89487366e65b243f7943f5d2b0f85e536291707d290b45b168c45082371f43cb932ec795842f43213688ea0a5c521a1c471284470f832c6c931b28a2890f28974ac3e85d3085b2315146f253626d96d33750edbcb7c5613224bc2136424424278f39631a2888b14565b4363637c66b822587ef9ac3f80a22f06e370d8d96596597c1718b255b7116424464228acd14515c2c6c721c8721c8be3abe17044b0f9aef516c5a624897865e2d0c7c2868ae486842f312b1174c84852132cb2cb2cb2cb2cb1b1c89486c6f085c359f044be3c2363492f07b425486365e6f3e0b2d17d0889354f088488cc52148b2cb2cb2cb371b8731c8931bc22b358d57e7858dfc5506c5048b58a67d1f43ac37c6b0faa2495c7084852a2334291bcdc59b8b2cdc6e370d96378484b0914b0d9a8ee5deb0fa53584c6d0e69237965965965965965e6cbe56459126a84c8bc3b37b37b14cde6f379bcdc6e371b8bca450965939d21bbef587d2cb6c639165978b17c2848921fb22c4f0d159dc6e371b8b2f34288a225c27249129393f80badc91b8bf929f913b4484c8c84ca1c468ae35848da2425c1b27351273727f057c3bf8688326b0990911c34389451b4a2851c50970b27a89139ee7f8b5f11337708ea3446699eca28a3694242457196a4513d66c6dbf88baefe65911e53688ea0b5132d145145159dc97d92d68a25ad63937f19143e8dcffc17fe8bff0045ff00ac53ff0003c5965965fc243f5c5366e97f916acd1fcf23f9d9fcecff00d83f9d8f564cb6fefe57d74fffc40032100002020004060103040202030101000000010211031012200421303140501341516015223252146162700542818090ffda0008010100013f02ff00bf6bff00c2d3e2b0e1dc86229ab5ff004fe260467f430f0b476fff0093365965965ffd3565966a2cd4596597ff004b366a1ccf90f90f951f2a3e542c542997ff004ab63639126391a8735f7258c4711b67c95f5218e431d7dc58a8522ffe88be936363649921cd1a964a84a1f566a8a352be4614f9f72135f735d0a45ffd0b6596597b9b2521cb26d188c9a76532b2b1b2cd6431e48c3e2efb91c55447151f223596597f9f58d9a8b2cb2cb2f3b1b2593a3128d489359b6596596314a8f9e5f721c4bfa90c572ffd8d6d7d484a5f714cd46a2cbe8d97f98b65f498d92c9b44da25545f31cf635b68b14da3e46fea61e2bfb916ff00b1f2afb8a57f514c4cd427bdce8f995917f965ec7b2cbcecb18c6498c9324cef9d1469391c8e47228a5595649d0f1a5f7162bfb8b1da8f721c43be6c9710eb9330f8c9590e23ee471932f2721e2d12c7e462713221394a6614b917f95ea359f21acd45ecb2cbcacb24c6c934397325472cb90ce46a35649145746cb2d898b1647ccd7d4c2e2a4cf959f2ca8c49624be8378b54626a4616269910c7e4431ed9197e4ed92c547cb6391a90e66b350b150b110a5932c4cb1963312490e4a86c72ced0e5bde55d388c5268f964cc394e8b9d72258f38b357c8f992e4c8e33a30a72d5c884da213e427f91b64b15227c492e20ff20ff205c423591691f2afb0a7fe84d32e85886b46b14cd5ccbca53a3127658de4bb6fbd946928a2b7d962658a8f998b899244a4db355177960ce88626a216417e416363993c464f15939b2f3b626cd6d23e43e435c5a16222131c91aecd5c88cef27246331b13e64bbe49f428a285119a4673e9def8f7302261ae5f90b64a46263d189c412c535166a2cd46bff4390d9acd66b67c8c8ccd63c4309a2ec94d189cc92c9e7cba56decbca8ace8a349490dee4323dce1df2445fe40c9c89e252b3171ec726f6d965963cf9891c8b49164647cca873e66a1b3e9e0d15956559ba89793d88e5b30f8894111e364438bb17156c588c8e2597f8d592998d8c6363b686f359d15b2cb2cd46a2f2d46ac9bc9f5ecb2c722cbce8beb59ad91c5923fcbc4387c4d5123aac8fe30c6cc4993e6626cbcecb2cbeb3eb5ef5450c8c07d1ecba1878b387621c74cc1e224fe829dfe2ed93993c55662628ddf56bced3950de57e0242858f0e8ba66071088625917f8b33899523126cbdf59532bd1dd0e5e1eae446747cbcb98d984ff7230f1151097e2d3951c4625b31399476caf659a8d4fdc588949572cb095b3062410bf1493a463e3f32736cb2ff0001ad981dcc3109fe298b34918d3b7c86abc65eb92288d187a51866ba213b13fc49b31fb33b3b31256f28d1ff00c3f621e93965c8e5b175dfa846a3523068f9a28f9b5320d2238885f88319c5632ec4b12f2a2d21cdb11658df8afc48d0fc343ca189436c87242c66616291989fe1ecc59a463e26a96c6fc748793eb2f35721cacc397d0d28c189142fc3f1f13446cc7e22537b2f2a39785451424389468349a4a28a2b2adefc4add79e89108908330d084ff000e6e8e3312f912da916589a254fb6cae851451a4a288c4d051a798e23859a0712b2a28a2bd161f721288a0aec8b59217e1dc462e8462e2ea3b8d6c72fa6dbcacb2f6a42c23e367c62c2341f19f132301407034761c0a1c4d2381a0ad9457a08ba2124d0a6464458bf0e6ce371add0cbdf7d2ab2384c8e12161a349a51a4f8cd26946928a28a1c4d0691c0d2691a349a4d234514574a86bc1ae5961ce8c391a9109214c52fc371a7463db67d3279bea461643052144acf49a4d251a4a28a28a2b3a28d268349a4d2381281a07028af2be992306744591228a17e16cc6a516cc69ea93f070f0f51184514514b2512b3ae851451a4a28a1a28d24a22e4356691a28ae8d75d67097330a642501342fc319c5cea3449f81870b231a16de673d9cca2b6d742b2a1a349288e3cca1a1f468aea5b2f35dcc0d0e2474890bf0c671528b998da6f974167c8bce10b211490b2a66928a28acaba57d4687134928945143456ebf07849aecc8a592fc326f91c53499395be87d37455b210a348a255792f3ac9e6d128b47268a4389435bef3aceb2bff473dd19533038cfa3238b1684d7e198871724df45ed8ab66160895159575e8a28a2b2a2b2e651cce673399cc767339fd87abec35fe8658f26ba48be9a91878ed7d4c0c5bfa9117e1588b91c525a89751230b0c592e9d15d0bcb9f80e2992c31e1bce86bc58a6d9c2e052e6457e17238b4a2c974d230f0f958964915d3b2cb673399cce673f0acbc98d0d0d64d0d7878381abb987c3c22417e193671d5a87d3c2889084ba94ca2b3e7e350f6490e250d0d7830ee60c95762247f0b64fb1c44b549f43956488c6d90850842de9675e8286879721a18d78186cc1a23142fc331ff008326f9b1f4628c2c3fae5425bd2f079f8b243593c9af021dcc28b4405f85b38bc4d30649de4def48c3c1faec4b2af02cb399cf2e7e3b1a1f239144975e1dcc0a6887e18ce3e943a291851e62c975bff87ff32e673f398c63593eba670d2222fc33ff00213fddd04848c159574b9eca2bd13cd8c687d6470ca2e2888bf0b93a4717a6c95564f6a2088ae95756fca63d8f263eb23846445f85cf99c552992621ed4612108af62f279318c7d5470c8c3fc2d93389fe4fa1044509097adbcdec6359318fab86ad981874410bf09797112d306c9cdbde9186882c978565965ffa2dfd8b67ee39f817d46b2631f562e8e15d91fc2d9c5ff064bbeca390844572222eaf3399cce67339e5cfa97d0aebb1a1a1f551c37223f85cb99c7ce951563dd123d887997e53c98c90c7d4470cc87e172748e327aa6263da881117b77931e4f727ba26061f24450bf0ac6ec63d5e4b9e72c91023ee1e525931f521dcc05c911fc15b16c662c6d338886979447b62888bdc318f29675d1c28b6ce1fb0bf0b9a38e8f3c90f6451117bb648975386ee61217e03a96cadd238bc3d4386cac91017b3be84890fa9c3983d85e9252f328d0ba4d1c4afda4ac7b6261a16db2cb2fd5b66b13dcc90fa981dcc117a36c7cfd4712bf6b26316c89016779d96265979df9f659659795e4c5214b6b1a2487d246061fd4c1f46d8ddfa86632b319549e579a22888b26cb1e21a84596588b2cb2cb2cb2cbd97e1d8e46b1ccd46a2cd45e6c4cbdd24343e8c7b981fc48217a293f52cc65fb598bcdbda910447263bfa1dbb9dcd22cb99cc46a66b351a99a8b35165e57e0597958e46a1c8d46a2d1687245acaf62793d8c687d18f73067461bbf45297aa663735471184a0c96688a1210d9266bd28b6c8a2cd4266a359a99a9966a148d46b46b3e4351626596597d0b2cb2cbcb50e66b350e6722d64a8acd3cd9645e779b449745180acc15cbd0c9ec8af513fb9c549b98f3461a16527239e5cce66a67ef2a4fea7347ee63d4732cd46a66a6596c52922322f2b2cbe932cd46a350e6399ac72353351a84c4d6e79c589e6b26490fa1056cc1c3a21e81b1f3cd2b17a7663f631bf93d91441721121d9a4aced1a8d4cd4cd4cd4cd4cbcb9e7cc8c85459a8b2c5d16cbc9be65d12997d0565e765e6f25b5a2487d0c15fb8c123e826f64557a9c78f2b317becc3ee456523f71cf66934ffa29fd8e7f63e36cf859f01f151f18e034f2b351ad9ac5335a3509ef63246a1b2c94b27951a58b0cf8cf88f88d068341451428143ca39ace6892e860ff00230d7621e7cdec82f55c4bfd8c97d76612e62ca4733994ce6289a4e67323134945654381a09608e0d159f3c93239adac90d8e437950a02c33423e3468342341a4d08d268341a0d0389450d0b25b24487bf03b986f9221e7be6f38ab7ea99c55b892ee3c91811cd8ecb136733996731749c6c96114762f24c88b25b1e53ce8d2288965450b672db43cb48d0b964859d1244b7e02e660c05e74dec8aaf55231eda6622927cf34602e59b1d9cc48a28a12d966a351a8d46a2cbc9c50e2359c08e4b63192d88512b3b2cb351a91a8b2f3aca8a341a4d2242d922487b518369985dbce6eb6417aa64895d9c4e18d1423057ed1e4c69896eb351f21f29f24bec6b91ae47c8fec7ca8d68d42916b26b380842d8c64f3ee463b2c731499cfee73fb9521eb35c8f90d65e745146934e559564d1225b51c2ad461c685e6c9dbcd2b7eb1a1c4e33f88f28ae661aa8e7cf7ea1e29aa4c511648a18d21a149fd44c4f263ca22108593c9a24879422564c9335648d51352fb8e7ff002359c8711a14d8b10be8a2864896d470888f9b37b22bd6b38a8368940f8e883e643f8e6f74a67ee96768d68f98f9cf9c58fccf9533565d88bc98f288842d8c632450966d8d966a1e28e52ab35b3e467c82c514cabce3213cde542d8c992db138523e631f3ce2bd7331ff008b26dea35330bb91ed9decb25212196398b548961c92bce71aae55cb244709d1cd179479e5211110b259b18c62d9290c860b918f0d396a755f4d893673447128d779c0421a2b7324890f643b9c3fd08f99379f762f5ccc683923160d49e58317621e4f63121f22522cc3c3d442091c4ff1cb0de9926717c47cf352d35cb282b9230e3c8786896156513e84965110842cd8c90c8e544f914d90c2231a38bc3b80f6f0d87c8c5c1fb138d098a42e650989f465d890f623869fd08797274b6417b091c4c1f73ea602673d8f365d129650859870a28c685c46a9ece170b9d890c6e9327dcc3ca5dca288e4859b18d124444b294ad90562e421c752a389c0717b30b0dc990852248c7c334e5190a4212e8b44d0f3d22461eab385c493e4fcb93cd737ec6471989ce8b301ef631e49112244ab389c0faa1e5c3f0f7cd918a8a351299292a2461a77977349421090b3631e76624b9164246b16291c5b2494cc6e129f23e1990e1e4d98784a05a25344e76328aca2c5d2c51e762212699c3465dfca93e5b20bd8cfb1c5c56581db6b59486359222c522331490e993e1a2c8f0f18b13a2ce651a4f8c51a18964d64842cd8c7b251b447050b091a0f8cd0423f764d88d54398e63cb49a4d2692842e8e2a1e688c5b30a1fb9186a9795276f38ab7eca471c88a6d987c96ea1c471348e05656c52629c853909d9a6252291c8a396d43c911164f263cab6d6c70b3e32586cd0cd068341a0d069349a4a15f466b9125924509d2305bd68876f264e96c82a5ec99c6c79590fe4477d1a4d2389f1a3e23e13e2349425b6cbceb37921216c63dab6515b349a4d26928a349a4a28ae8b27926c8d8db30aecc295af266f9e7156fda71aff611ee43b78365e74515d142cd8c7d2a28a349a0d269349a4ae9bd98bdf2446f2c2b305bf21ba5b20b97b3671cb91851b9115d2be86928a2875d24c5b18f24579f8cb2446c7660ca99873e647c79bcd2b7ed19c748e1fb8997d0a2b6514515b2f2e5d18a164c6318f25d5a2b6515956e7b3139a3eb945964254614ae5d85dbc67b20bda4dd1c43d4ce1efc1bcde55d242dac64b25d5a2b2a2bacc9aa644ec7362ee6049dae42ede3623cd737d493f53331e1f63017814565457550b279b1fa2c62223b17ccc195323dbc67cde705d4c47f4f52cc630d965f9cb63cd8f35e733144265ba159c3db991ede2cdf2cfea2e9c9d222addfa9662987ea5e4b25e05e56597d0648fa912cec70c90bc59be79c3a988fe8457a96622121f8efc16b34217519cf2adef74b289c8ee60c1462bc57db625cba6c5ce5eae437ccbcd78cfaef62166bc67b18b2c0fe447c59e6bbf5311915eaf10be7e3bc9f5dee5e63191cb8744578afbe705d4ef217ab92b1c6bc863e8df510bcb90c42ec70c47c47db362e9cdf220bd63313c863f15792f39b188833005e24f38f37d49f36457ac662790c7d259bd9658862117e5318b2e15d8bc47df264174d8b9bf5d88b9790c7b6c5d063dc8895e4b242424347082f0df6cd8bb74e6c82f5d3ec32cbf1592cecbc93dccb2f7fd48790d963c917ccee70c2f0e7db35dfa8f9b17ae9f625e3b25df26c7214ecb13132cb2cb351a8b1b350a5b3ea43c8797d448e47723c8e1fc49f7ce0ba6c8f37ebe44fbee5e0b2794891d884ec4c4cb2cb2f66262fd1127230dbb22f35dc8f90f2a164ab2e1d788fbe71edd39905ebd989dfc89acf49f19a688c84f759397222b9928590c22a8b2c5dc8f8f63cecba134cfa1c376f0df6ebcbb8b64bb7ab6632f219342c9551244911659658e4391763446392265964088bc77b18b916602fdabc39e6bbf4d8b9bdb88fd66376f2193449b47c84714d458d9a8d42912916450c4391acbce2c4c5d7bdcf279c512ee7d08185dbc3977ce1d3910daf9cbd662761f90d1380f0c586696691a349a0d26862c31225df3a28d3944445f88de6f38b18d9130bb2f0df7ce3dba7323db63ec43d64fb0fbf877b9a1c451349438945159a27b2b3594589f971a23461f6f09f6d8bb74df716c990ede7d97d4912efe55159d159bce59216759a132fc3be861f730fc2976cd77e9b177db2ee2f36cd57973427d3912efe751456d650964bcb7bf097321e14f38f7e9c886def2f399c8ac9f498cc4fe5e95a2bd22460c48f852ef9c3a7323b2443d6b31573f58bc663d8f24c840c38d2f0df7ce3dba7223b2643d76321f9765e4cb2cbf31ec79bcf49878242085e13d91e9bee2d9323ebb15721e77d77d25950fce7932f740824e4280bc37db62e93177daff90bd74fb0f3af1b5235a1e20b10f9109a28d3932fca6f27be328a43c5d32b30f8d8e9e67ea1fbbb1858f19f852ed9aefd3911efb7ff006f5ecc45cfc6d4399acbd9629bb2321b252351a8b2cb13f39b2c9651ee6a518a92303194e2bc198b28f7e9c886c647bf8d29c63dc8cd3f27190fc2b2c788399ab2b2f6e14a9762731c8bcacb351a8533578cf74988e44b2d6ea8e09a17813ce1d3991d92ec43c6718bf2b157225e05bc9c8721b2f2b2cb351632c8cf91299a8d46a350e459658a64665f4ef7de6f6cd9793cf8497ee20fc0977ce1d3991d93ec43d84d7227c9f5d8d8e659659659659659a8d4597d34c8ccb2c4f65f85263c96cc374ce1a76bc0977ce3d397716c991f60cc75fb84bacd9390e4597b799cce7921228d0564958d56fb1484f259df51ed64f35b207096bc07df38f4df716c991f63c547eb93eab24ac786cd2cd2cd0c8e1363c1a44708f84f810f873e01e09a2454cd522dfd8b7f63532d96cd46a2cbcacb22cd445e4faaf6b649ef4ce0e56bc0fae6ba7f516c97717b1c78dc47d665143814511d88434992872340e0380e068341f19a0f8cf8cd06834b39e49964589f59ec649f428e0a542f097499f5dbf517b192b271a7d6e765159566b3459d90dde4ca2b91a798e251a4ae4343aad9a45034942f09927d04cc29f33027fb7c25d262efb7ff006f678f1e7e1bdd658879fd0faa1ec9674242d8baaf631be94654431f9185c67d191c44faff005e9b23df633ea2f658dfc493e7e03db66a35166a2d165a1c8be4cb1bcac5b1e485e231f41ace2c6e8c3c59afa985c5fdc8e245fd4b2fa0f35d3911d8c5dfd85963918988abb927cc5e3eb359a8522cb3517bacbd8bc3631ef43cd0c8c8b218b38fd4c3e2dfd45c4afb8b1c5888d68d48bcd8b25d397621b191efe8efa7639a31388487c512c77f73e465917e432cb2cb2cb35165965f92c7d043df66a2d90c492fa8b8990f8a9187c511e2590e2ec8e2a64989e485d297621b191efeb673489710bee62e396d8fbe7162f2ecd46b359a8d459428945784f279b1f4112ead8b11a218d42c7171461e326cb174e5d886c647bfac9622462e2a64e691aad927fb73658989ec5d77b28d269349a0d269668144d25794c7d043f014989919d10e2190c6b148b2cbdf2ec436323dfd4b639a48c6e292ec62e2ccf958de5cc45e71166bc2adbcb2af01f80fa087e0532b25230f11d90c63e65f71621f20a6597b24436323dfd44a44a746362bfec4e63c5d4a8ae8213dcbc662f3df45f809a35668d7fecf9058ed0b88910e228ff28c2c75246a2f2910d8c8f7f4f3c6462713462710e44a59ae82166b25e1d654515e03e8bdef7aca5e422da3e5218ad323c53443884c8c89320f63177f4ae5462f17f444f1dfdc6f50c7d35b9165ed43e8d159566fd03deb29793658a46b30f17491e291f3c5a218bfb858a8f90d63177179f63c448f94f98f9e3f7388e2ef92353cac7b2ba685b178afc2b1bcefc1594bc743db629335b238b42e218b88218e858a98a6b509f9ba89620f88e64f1753e46b7f5913c4ff00639ffb25242121f596484c592f02b2ad94564d7a697955bec5887c861f1061e2ad44271f2ec9e2512c63178967c8cf918e6d965e77d74f34c4cbc932fa8b2593dd5d565f932f4aa461633b17155dcc3c652f1ec72a317894bea62e23a2737f7d95956caeb2da84f25d5593db5935950c5d0b1e57e44bd2d96d1f2b238cd789639a3e65f727c4457d49f131a312772b35b793f1d6e4c4c421657d3bd97b1fa359bf4ddfc47248c4c63fc8ff0066363fd88cfeec962a63917e521acf4b59d899162e9279588b35656b2e594b62dd7bafc67e990fc29e2a462f106bd5f524d2246a2fd05bdb162164b6de56597b167cb2be8bf2966fdc62e2244f154899759b5e744e43dd1132f25b6cbc96fbcafa0f27e52cdf9c87bd75acb35231716977317124df739e4f9e5c875e722896e4262792daf35b2cb1979be85f9cfd93912c43e51e3a3e631b19bfa88e4365fa18b1325bd3132cb2f2bdb795e565f4de57e23e93f60e44b1689e38f1c78c89ccf9647263acf91cbd0a24ba084cbcaf7d965965979d965965e6fc67d17ebec94cc4c7489e2d92933509134564faf5e323b8fa57d0b2cb2cbcecbf35f45fae6cc4c5a3171d939b2249d914374771fa74264974acb2cb2cbfc79c8c5c6a31719d8a43e65f2115ea964fb79f65f8cfce5e3b63c43171c9cf51210f3437ea564bb12f26fcc7ed25889189c413c764a6d9621ed7ea565124ba565e765fa67e7bf1678af292287dcaf5eb2594974acb2cbcafd23f6ad9a863db65fad88890fd9365f9ff004f15e4dfb48b10c7ec5bf42bc5a1e543f6488bca43f5f27e897e189898c7eb9bf48fc46f2b2fdac727eb5bf4bf4fc31310c7eadbf4cbf0d4f27b93f47637e9d0ff000dbe82627e75966a2fd4fd3f174cbf2acd43917ead7e20a3635d0b2fc6b35165fad43fc3e2c9c5f7e8d9a8d45f5ecb351a8b2ff3fc3ee385aa271d2fa7659a8d66b359acd46a351a8d46a351a8d45fb45e12ff00c37fccfd17fe67e8bff33f45ff0099fa33fee7e8d2fee7e8d2fee7e8d2fee7e8d2fee7e8d2fee8fd1e7fdd1fa462ff00647e918dfd91fa4e37dd1fa563ff00a3f4be23fd1fa6f11f63f4ee23ec7e9fc47d8fd3f88fb1fa7f11f61f018ebff53fc2c7fea7f878dfd4ff00131bfa9fe2e37f53fc6c5fea7f8f8bfd4ff1f17fa9fe3e2ff53e0c5fea3c2c4fb1f14fec7c53fb1f14fec6897d8d12fb1a59a59a59a19a594515e142e5f5317bfe1ebc2fffc4002710000300020201050101010101010100000001111021203141304050516160718170918090ffda0008010100013f21fe6e94bff8f42613ff00c28dc1c6c5bbaffc7a1df20b59ff00f25d4bcc0a5ffc5a9461f2d5158297ff0011a36378589118fe87e87ec7dc14fc8944ca52ff00e1d4a37c487f71bfd90072b19be3250bef6361cf22042e294bff008052970a5e146c6c6f348104f6c5bc8e454d8bf72704ff00e0dfb0f38b1d622de14a5294a52ff714a528df00b0528d8d9702315fbc24b513c02721c0b5e4afb1828292d31bf65a90d8519f22fb08fb2725294a5294b8a5294bfd65294a3e65ab251e138a364bc9a074c16388488b41a0832c04b51047b0cf43cb2d6e59f6897158a9785c51e04ffab6f14a3781e0b28596c62443f236a8b3ecab0205bc14625bc0b0e4c42120e74c4674c2cab1a04950fd0d3d897eca94a52e18a1d5a5562ff4f4a378528da1b908bc23c37147fa37f67e86d3b1eb0904a40c40d6281f9044349d89c1ad531b5079a358c144c3a867f98f3647d9461e69da45cc5e746c08a7fd2b6363651b1a21a10351a8ac4ca3341627d0a06b857f67df17a1fa0c5c60aa88450ebc1d86a8d178cc52285f70c4cd054d1682f547e364074a19682dd8f43112cd38b684ff00a2a36365122430fd450ec42f26ec4b301af221f92d1b29961e60df09a2a8de8a840a65c2108ff38cb841a16288553af179cc6766258403834a09d4211862254a0aff0042d8d8942fec52e8d8592303be8d80d016c769a374a38a21a2102b61de90f45d9548cd832e111654a76234c70210388a2738af0258326c82886085936274d0c28b7d9e01a10d42fe79b1f03471bd8d0d99b2b1609e204f7a12a87fb04226ec5954494bb317a22c2e130ae0698413ccc419058104a5b637d0bc99a758464e68f03610de563a87e8fa02109ff3946f2ce37431b1b3c51412af04873e862130de0942597ed8d2e861336c88287fe8cba1010f76521068d150daca10bb1e257f653fc0951fe86bf7c4544591bc2e0b45140813584cbfcdb63112e30e678ca27ac5c77127d08b265fa2b1216eca8a621db25a21dcabb3628690b8de2f2d62899fee1a31aa58d86b0a24db3a8b6595f218a5a74c9842af631366a1320ac40413fe618c490c4c8418d8d893121734748ac64e0b0f6194cd46eca6928de3d0a52f05c0b1e0856d8d1a217d07be1384265747621a4cd8a62d4a91b676a8dafe61b1276763636de68c513c148cb2ddf511dbd4a5c2f1498a88653c15ae8bbf45f46131bd629b2318573aaced42c27fca31bc4a48702a445de8d1e20b8ae565e17d13d74a8910b6c486ec379d97d0a378b948d38ad510124933519545fe46e1b1bc56e45037627ac4ca3b6c6d97c2152f1877d05c53d8fd48426610632f16bd25d8c46b031b43ad059e2904459213fe4d8c5d8f36f0139126c6ce9d62946e51aa14a5c6c78b8d1af41fa970b45131be7bc42139b10c3c7b1c4c1a937aa40e85fe458c4518eb83d160d41970fd0a78f827334a52faa8c86bd49d0fac0842fe3d8de32a7a43ce28d8d39d109c1f06b3e3927d8f8b5ecb5ed6e0b10d1d1d3a1c71b5613fe358d8de36766698f965f3444d4103e93fc8e0b51a634bc65a7a3575ed0fdd3e096876db19fa4ba170e743510bf8c6319e2ba0e1b62c8f531fe884b0d295971be2a106a708244d9e4d5f246b3384a89c60eb1abf6858263960e3d9d82d3623aca0bf8b631e0b1d7a2b611a9828de1bbcfc15737be1662464f60c1f05ed1336d0870d1d0c68e85a102ff18c784b9865fa2b78a3c1311114ff00988691a11ff0ab0b8c26159fda37b839c1cbe066c62086b298d521b5ea4d7084211f7c9042ac52b065846aa16875813f634a27f2ec63241f75ac11d8f17d91e0629da11d7ff93fe145b459195f24115b8f0a15625825dd46f0747fa768ecd0a199825c189c570439e85d717c613832ec36a4148102d0a3f023c57b2627f30c65d65cc8cc0b84512f029bcd1594595c5ac74ac44bec841fb367d0e86bc876d0431ce0b3765890c983109efaa42a41df46fe84346c21317b18d897cb3c3248fc114c523bde52c53a1b1be5309ba0df6851742084b8bf226a255de39108c6fef29e358f1761bf103109e891c213d47a1e3ed086aa3f0c251610bf89631cb10ccb1bc1b596ab59bd73eb0f73606ce849882662c13c90f041a1d0cde0cb2f7c2cd89dae8962c42109c7bc25eba6f4c773a021c67f8122082fe21e4cf068051be172f8c82fb15637b0b7484a4fd9227d2c484270426213d12e3dc62c26334376683e08d426109ac35e842323fa118f4cb060eaa8712c364c5fc4b18c2dbe4cd8c6fd0794742d8d8e74291210ab097db137e0b89636409ca2323c4c270631a1b106350da9a0606760986b95de1586efa14afecfd0a1e1e20e8685fa091442fe218c7d110fc7a23f6cc4ec7f8c3d218f94151305fa1289324784122660d119b28b9841a1a1a20d0d3ca3cc30fd08a27a4936b8aa2c0c4684960bf89631098e9422d07cfe984cef2d25a9be04b921235e9ec9c2610cd30cac9a2165d0d3486bf60ba1f08b58a2ca8359464c2212c813a1de14721a2506c931ef22627fc3bc31f43562f24ab3b7043420abec48544c2210b11893c259446412656119260c46341b10ff0081fe46be8409f427d06543e7ac604f28781ae138f6c2e531b778d246b30076ff0088318cbb5e8eacec21f46b82e2f62fb669d0b62612209620909108c4231098a528d8aca3789978834427e130c7fe1de212bc0a74cdaec6a8f80afd36f344c785c4910df6208585fc2b18c5520fbbdd3b610f878e1617b04242c48244e0908a41221127e05e266993d16528e0d94a47d0d2e3a7583f321ec03c714a95870a21290bf8863c76142de8c122ef6335f4242ac58425846cac499d158beccc93fb23fb208c8c44c4786b1714a5c319a222220ff18318d2c83c180fd2a5e540425e0bf886318d685b7f43ef3a228420daa45bf384d9a0985a766dc08d90bfa7e989fb82589cee2e28de694b978689886beb0d7e0ff187a8c8da6404ab22ebd64545a1f50517f10c63192ff014bf466cc512d8de6973622a846ec4211e44848486250895f78485ca9a294a57c5098986b8bc3cb63123fe8684d0d4340d13d65a8395b15c5bc17f10c78770d970994e6f65a14bc09226082138412170a8b8a51fe0afa3fc1fe08f08c84e2f8b1b28df06b0d60b6230e871d647eaf5088090485fc4319d4593cb1ebd0a15415244544209684b0b0b96c4c36c6fe8ff00186fec84fdf4ae6f0796b2f0e0f04130bd0a343f511b10ad0bac17f12c6c53457a1e5f0a0a48f28a8b6c21610b82118932317eb8a7a571ff004bcd8d65e1e18f26241112c58f92fa1a9c7be20d57f127865863b17485d8bb1d2d2e2fa1ada2491ac24244121108c582161611714b95294a3a4646420d10842717c5f11e8620ce828fd0af926cdd7f14632160bfe014d8ca8d6f1523d91041182424244c4c21212e5a364f5dfa0c4c7865c253bd3342f1a43f4909b368da4217f10f0d05acbe47df24599a25259975854d9b15364c4270533bc33fe62971acb7c6f2a3c544146f26e0d262d3661380fd38c840d0bf893c1b3786e0f1f3a0d102fc3a1310584b8a37947fce07f8103068e8418dfa0c79a365e0a4c3468e86443570342c13d0ae4d61bdd9d5085fc431e0f5c6ac21905820dd9aa841042c5171b8a27c96d89613d0d1482a28d9562108e731a67f834b0d0f621458947ea2ed0ba31f485fc4b62886a790d382585ad09023ec4237c362b94b13d2a365295617d565e4c7a2e1883104f2b05107c9f0f0761da3a085fc33c36542812a2c79486c4a224c4a589316189104212c2cac55ca6262657aaf9b1c1ac318986971628f8c382c25685a666217f0ac631e38ecfb1892342432e90851366c228b0b0b085e9af46f26f94c4e130d65a1e9e4d6f03105d0fd3eb1c48217f04d8c1b2f09028e1f62ecb8421da15a4334842c2e0a8b2b9513cd59be831f2a5cbc51b2971a18d51610e828f07c1a9cf492a11d442fe098f09e1b18c6862c54ef95a286859b10b0b0b3588a265294bc2a2e1bf6b0888344ceb0f146314d1e0f83e741dac97cf5367799841a20f1d08493637e3090912cea8ba1613c2c2e34bc6f1a8a5e3e314a5e7ae6f148c51b18f0d706fd36da3a3e150f76d0c243bc9e1e350da151ba2ef1d1447861410b15e7410a517a9783e2f9ccbceb0d8d9a1bc1fe8a8f3763c1051fa485d04692f844c66df0af0ca6c2eb57143b784289a104583fd89bf05776c413e04504ca2144ca2f41179af46e1861861a0d8c378b179c173452eb0a7a66c413485d7c140b85f0af24a76768c68b8a58b0a25957633a47ff004c777669850d8d938a0b0d6144cb8266f8a1e69734b86c8103082481a7d9dfb258e41e1bc4131887c093d15a8228153e08ca8be198f0838742795994c3a1aa20d2409d413a42fdb35999f9c0db1449c4e2178d10a5ca65e34a22946361343c46b81a8ff181e2163af3869b841a98d38c6d09946268dc20d7a232091085f073dfc2b1e08268846576599a0d5114252ef6c564efecb4642bfd3b1a7a19aa6bc354a1de4912bc8b7157817340a52e1b2e8b831392a5e468290ec91427da94f254506a8690e607be86d102812c7d61083c831f3ee320820be0228ef0d9e7f86633b30d1be4e837071fe0ff00585f5454ede355b1201f4ac5b212b6cd3c9fe8fd8fd857e45f69da22f8278ac170b2ceb150c751e3617f62c65b82c41b81a631a22821463ec8e5d60d51721f0b9908d087542f7f043508658245f0af2669d2656ce1664c26871196b04a4455e4701495113180c9b32320d884d0fb06fa09881260c27842c36363648d8ab6503441e36637c210550c1217f4dd1e244131d7104848a2350a3e74411a828bdfd5c163b645f0cc632aecc5afc146847819de895d928699bfa1a1315301096354fc13e0c6df4317810f05827114098fb50bc88498a884c4f0d8c361299da4ef03758c46589d85635a9ae861b0e07811f63c4d6145be4063e55107463a0bdf45659e5f8578631e2176261605c362b3fc9187e5286bec53e053d0d378c2bea26c27e0ff00021f8194be8f0c2610b64413188713160a61c43631d0d9c113318f12fa85e0128892123165a31aa188c0e47b10158d9b8908d9d04c9f1a3541d042f78dc43e07804a7c3b1e2cc1a3524676c29346c763fd0a5e06c7f81422c4c5898ae165cfa1a1a5f42fc086f1986a203a1c586b0c81c83a638313902840908241111091131a0d22106910841a4c6c38661ede2824cd8eb1a0f8a1c19d8bae2bdcf8c58edc22f88633a0aa90d19761c5d3c14867f26d81685642289e30352491a1b8d0718c647a13c185968621d451890c46de62160b0c60683c5ba4361a2c65878d8863b15362614df22a0cdd042f7921dbb86cf2fc4bc1c57e84f785857472414ae0c5a330b29e10868bce43f03f125d8fb1313ba27e8fb11f9150a1a241f80587924946d0b610962947227c31c28c2fdc890ed08a4fb127d9468919afb3f43617ee0ae13123177c584a084d7bf42cc253e258d16c3e215a2d1f0481ef0f67ac3294a51a215e0a4fb08fa2088823e88968fa4aa6020d7035e28e0c3c8a41e05837d0c946ef4791c92ec4487484363bc0c5d08e357e7831d1ad889457e70a1797b131742c2f75142587f4457c633a8c63368ad874a48e8c51bf0ddc3c523d1b36448e86521a218b3bcf112b34c4c57b22cab1d1e44f0e119505b9a848d0a547f9c1aa47e8747d1fbe14c8615f22eca34321ac08826184121219623107c3b0ed43a0bddb4435629777e35e164ab1713511c8c74a63651b187f48bf634d21aac3e114e1b66e8eabd9833a3b745e7123131a0684cb182230c42499876174687f66c36377e07be12f7ff8e0e346c1a8245c31a9d388416771905e0982c3685eefc22c24e0245f18f26116cc69a64d11a48a1883c31f435ba421fa8d98c613f4698a5bab1d82222622c4c134ff0006d3d1753a1c946c12e4883c9b0e7617423a189c2eeb24825cd091f14bb684f61ae316350a5e43b46cde11bc313834866ac6d43642c2f721dbb8669bf1cc685705a8de016831d1e0c6c7350e6763302839fa1f079435d50a4b05fea36d08a8ec4e00b82d62b924d9a07a5712a82610e853186b69687943d095ac3e443646d0c45c44c8744210587d1b2318d1279a4361f444d3022f756732a0945f1eceb844f4634b45636cd8e8c7830e3de354360cbb50234c49b1ae93823442463f633ba3be3a425476c13046307c1bd9d31683fcf1889fe87a7b1013c63a820e437a42c25e45bacc3082ab3d62130d6589926276878cd60d0642c2f6f00b148af8f631b6c0919d3a2fe66606b23193220230a58c7361482d3486e36d0b1f88cac2e24b23f01e0a28d0d096b18d7621e091ec375e4fb14cea5690f07ea57c8ec9830b122a365dcb363a6813794c22e4211fc740b15b19a104a4e8af306862d8db8c341536e59f38705b2ad9e111dad23ec40dae91a1ba2474cbb0d780d8a20d61042489fa6c6d0f66843f647d9f706573d08e9d60499b37c76518831a1ec523ba70cdc2f730b0fe4919d06b26708771171b3641a29f8199fa13f43c5412217e4ff04bc0b352198c38210484c20a58418d08221f6420b0d0b8947b1866c5c89bc67163367562ecb80ac744d7240bdc523e5058c6254148f5617183441acd452a2afac20a6f045c0f644244121905c1686e0a4420b309c0c9fe867fde6d084271771b19acb5a132681a63d288445d617b68f3864fe44f2a21348af45c186ff19ff0dfd1bfa3fe6237e314a84b8fd069f634b0b2c623664c797ce46858584b333b363a6cd90846464210689868986794685de040ceb2fd0b9edece0b30b5f28669211ab3f11fe04cbc6611f4427e11fd142097068a51f894b3fa3e2f1b3ce2610414512098c3c2c2128f109fa4647f64c908c8f24c2620d104c52882d40bb185bf05fd0f53d0eaf6cd152d770c82bf29132efe1b1e8afeb1bc517084270a4229704db1ee44689c5896c458220c79530c762109715883489c26684cb43c3c3a3a3a6c46d0e6d3b09b4b04d1d1419f6f2f00b09a45af4e0be252a6356c39274d9bc51613c2e30984b445081a1110841e165885c431a10520842c78e2b3bc6cd9b1f1797486c686b0db16ef176f4ce9a1335128474617b47043355f529a7c55e53b05868994a217084c4262664cb1f18242085c0c4146b0c510bae4848841ac42108420d1068686b0e946d8cc6706698fc0fc09b7a3a3dac0258ed11a2f502837c557b223d157d157d7142e4bd183e484858586318d0d098d05824412cc12e0d133481bc185431b1b1b1b1e18dd1030b4e8b1d102d1d3dad325aefa9b12105f14fc052ba18b85c562fa8f0632e50842165a18d0d60689c0ff00de2910ddca4cac1b651b20d512986261add18c6ce83ecd4548ee92f6d8341dbb86493d3688ef0be258a8907b146f4368a51759a2e73330c63c10882108597963c20d6187cd70b94b0d11fd0d70687863787831b1c8773a9b82d4a4cf6afe0585bea744357c531e2298b7826216113d63c18909612cae2c6f0641a1a11505b847e9528cb97978631e3c8ba3b8c6e0aa6817b47b83d220afa8cd35f14c5a337f8ac27859a517a2f2416566e170f0c63c41a26f22ccf428f2f0f0dba318d8c64344c6d9486a5160bd9b40846cd2162f4e03c9f1a43a2944f144ca5132944fd2791e28989972b2d0f0c7867818e26278bcafa0f2c78795987b610707db3afb47f02c26df51a0882f8d6a8b44d1717d04f9d19478699a21313c212107931b1bc187c1f1ad626fd0797963e2c7863f6f0ac84f68f4a3a1aafa6d10bb45f18c406e09fe0de694a2c5170ec9884c4c741c432944184c42161f43c8de509d476c1684e4f1783c529ba5cbc31e1d18ff00a117a2437b43cc160b13d3d10d1f1ac5d871082a35cd1a62342cccbc39d8a37913c4989884e1461861b1bc2c213142f419bcbc3e0c7863c0c38c883909251653a7b370b0b7d4b82ebe3bb0ec684970585842c268d213c68bc271c2d0a0b284165b0c3c1652c4f2ba15059dfa0f0f8365b9a3c1b1ba360da23c85315c17b360866ebe9bc580be359d0d4d42996f4366e2972b138b10ec518d8db547fd1915c21b63636303c96cf3c68170ab0f34a5c51b1b652e1e74791bc31c6683a1b4c80a0a498bd9b043167a2b8721c1fc6751a14cbd890b9258878161ac318ca0fb3b196df43761bd3c098994636391fa21ef0d24380b0387d09f1be93c31e1947810def0dd8ca906edecde30b1db12d2f4f62bae0f3e2c987c9ac4f410a1a1885983c31442640dab04a88b85ab4f0587461a1524e8e6b84590d8bf98bbc6fd16f83c378ef883ec4d9b110c5a05ec9f42c2df4cd1721a27c531883ce14e14a229d97160989e6970f2a2c2b6b4d06c3c045041a8b6f0e8fa1cdd83b28891718f18b96c6ca52946ca367e0b84c639837851b14db622593d62f64e1613d37d09f1f18c4134d1ac68d6165410b8acb1e1ac54cd2532b1a09c66c49ef1f80f04de64e43a0f3027c9bcdcb18966e46c6c6c312874dd29d1e3ed035087ea4fc678c256dfc53189b134446b8ae2b852b2e1b289e1e0b9af8322b0c490fbc136420965e78c2a1e2e1fa2f0d8de878639862486691690aa05ec7bb0b0b13d266e535c1f424f7c63291fa6ce822bcdca10b0b173b363188de261e1d0a08347f8c613584e72608590b0ab83e346ca37c3a186cf2528b09c62268229ece58e8f4df46fc6f551d3deb845b68f06c28bd16318efe0f0b8ae4fae0b841a2109c031a266f7cc834258421313133bc51b18f2d8d95e294a363e86c6c5c2344acd5345ecbc3d69f426f837a10af7bb892610a5d0ac12e6f0510686d1a1e13ccc25e8d2f348986f0c6b888c9c5613131313c5c3e4f0c6518de1e10fa134889893ca68bd9384317d36175c1a21377dfcccf458c42419088d6161705c2fa286898d619e70cb99c36336161617e94a5c52f0a5cb651bc1b28e852c5a0947b410c5f4cfb135c1b426be359e410d130e656170de56194584b0b170418dc236f8ac21e171a52971acbc3c9b18c6d171d850d31fd4f3b103417b1e87910ce8bd266c7a707d89af8d78a9bc53b65655e4b14629728a51b78ee428a36426f14be85cdc313e74623a61b06f2c6c97d92e43a120b0bd8cb1e4e9e975362b86e3a7c6b12b1dde5213090b1792c37b18b0b3690f232fa49098343468662441052f15c69514b8b9a52bc32e06ce852e594d9c7c27ea4f074108bd94b32f4ba62597d0b617c6b3a9161f669735999d8c63c262c1686f7b1b89b28d898585d6168d8786c5809fa139b18b836318f0f0d9a8a6fb1b43636a57a6dcd8bdf17513875f6f7783a5bedd8cd826ced9aca17795c68c6de5ae060c274d5a11a3452901ba2bf98d5b1be422a2ac5288587e8b18c83c1ad618c648ec3a1178109a95a146f636bd836d0bd63af07f6eb4ad112f70cb04210768e88a513294a5366c6d8c1b26572ae74504ac6c205b4ec20c44e0ea4989362884f1a2e294a4668d8de4f0d8a36366d11b926216cc5b5ec6433a7a8ebc1874f90b31b076220f3b11bcccb6250cb0f92362716065b3784ca5cd13278258b1294a314a535c9b3c8ca52e1924357871f43c3524bf62a19d7d43af1f5f905d101a469ac5e0859a51bc51439bc68a52948260d9fe86b16f85220d63ee1d17827977131b0de170b3e0b9679c1e1e4dc1a83c22b8c9ebd7ed10ce9ec1f63a7c8336209eb07d6689e294a5c37b2c76575c31135742467e03fb4365da1abc12e881f89ac327e636e3ae013e068270849c1b2972f2c3ef0c6f1533ac3c6f15ec0f210cebe93eb95d274f920782d8d130b2b1be0a3c95a10483db20b432366693b15441111f4693fc8ff23fc1fe0683c2e55b82217122cb8b4d0d1386b936361946c0f8b1767e4a651aaf59f479623c9d3d2e822b2c7bf92a46514c6f7acd10b93a6c9fe199ac6649d20c74138604d11835109046c41ee35626846fd9ae8a3dae85889058fc0f0c59a3c3651b1bc31b1f9935888e9835a565f55f479c2ed1d3d2eb8965e0be418c850fb365c2162f24420d70262109e0de31b54888625840ef3155349b21a67e0fb63d9e444282468365c3cb28c652e4c6c6c4f8a3c0f0e727dc5360bfb2f0a5e4de858417a5d702cf417c8cc6cd9b02bfb3784f085c1898b91e5441e186a86fa13b4228c8fc8e81b1aec61b1bc22174208410b286c6f8bc31e1b1b1c7e485c0dc5151bc417a4e25d048414a5294a51b42c7617a5d0efc3ae35f1cd8d06a2fec6590db1cb8a26210b17085979b9636ca46e2c558d646d68730dac1e090964b372cb9b8652ec637838dc973582836fb3a463cf8f30b7e49bb17d82fb88cf5c9b62cd294a5f4075c2be06e1795e0d10b793c88efb1f0dde486b02c2108452e562970c78de68e08c4e845605c01e367b121212c2c2821e1e1947963c31b1b1861e2617350f14428fdb08e9e131f6c43cd10f21e484cc9db9afa23ae05f00dfa9dab3646dd32b6db1bec363c4db2b131098994a5ca652e28c7c1bcb29732c12494ca3466422085088438687863652f03630d8c6c917d1af34528991e68a131bd8b91e14ac6d8994bcef21d712f7efd36cba59d8d989c12904c5d8cb8213109e4859a52e5b2e2083210618b2c6c5e24d852609652c4c2cb65c51b2970de1b1b1b18dfb33a4e68791a5e5fb6582e212e6b8a5f4275c0bdfbf4528be6cd230fab7438f631b13746db0ec78c36099704217048a22946f3e0624ca20c8446a8d3c2130ba29462c2343132a2e0f451b1bc51b2946c7963f449eae719315a2429d8445588c97e49fb14fc8b052946d0dc3ae05f0ea5e491ba3ce083ec7d5c5786b81328989886e2f170f0b8dc53fe6518a3530b82e17298d950da28c7c1bc31970f2bc508ebebaec8868698d0d04d05af27961a7d8e1a2c0123f2214e836f875c0be16c14d27b2decf37a2ecef0ba1e1f1eb8262630b0422ec45cb28f08a537948420d3eb07d0487de5b28b83c52e486b0f92e18fd43a7b258d9b366f38b4869830d914a9a4da2cf5c4994bf05e79ba85a18dd9a294ec2c2188795b2608a262651b04c51362c987ca1304125841a477c5453548427062265b3b19e47878a3636363797e8891d3d743e17858560d437658b13cc0a1f6449f647d8d50e58a5f6f7173483cf0dc6abc8d4ab41b6c1ba9e766bd0cdb1a11041ac2c3c262d1e0a30c262626331d62161318d714844274446aad09d226cf3d62edc3c2e530ca52949361e06c61b2946f0f2c7e811d7d8a1978209c538908d82b351e4b147784d052fb4a5294b96885af22fc8781a43614f90d75825f925328f1b1f17858e837b1b030861084d1745e2c84109512c62fa209a1aa4a311488d03b45e8b20ca3c518c652978b1f24242f714e1729882ec6f45119169e8828d9b0a3de44fd85cdcd294a38c2724dd365266db4fd47dd9436c56262fae362791413c0826513c2c4c4c24423ce484e864e86d6c6931864c2170a7586364f146c65297931f242121bd93f4294a22f24c7a11ec441777ec69714a364084a3081aaa39e64be46898cc210841084cce13132984c4c6c098c513a2c2cbcac68c47fa1b82d8d264948ef23c130851e5e1a1db0e0b863631b1f363e4842f6443f4e979278270d7ec1af06c6a2de478424fb96834b6ced9a65326697d29c10a3d0f0989e41862ca2d8a368a52eca51313d8db2ca98b486d7d8d194837e0d7290ba21e60cbb1ec636878796fd363e65eceb83e339263e2940d417b30424f64bb47da34d061a2cc6342687b358437c90fd3477e134131313161d0628b0ad28d9e465c1a196206829065e30718879e0bbc36418d46c65c51863f458c7c90bdb50f8dc35e93437dfb16c47d898f62f387844a3103c511a83c4e0951af4914b842ec6e90b0fd8a51313c4c3146cb68b83620b052a14191ac56637061f79a7786f0d863796c6ca37e931f32f695d610f82cdc2ca5c93d4f4ef16c4af654544afb1b3f63daac75f9c08689cb6427b1588f2343b70421b8461328ca3c346c5166905430de84cb882e86c6d8d8c51b2e5bf558f8ac10fd997ae27c7b0dec7e9d1a93894c0f01baece97620a87b60d0e6262707e92435899594295448f2b086ce518a51bd89e0b0c2784f0e836098f05c5b1b186f636363294637ea31f24219dfd921fa089eca94a512889dbb16f2368da63281af6cd7c8f62648db1e5f0bebde087c2053910b2682c170a37a29442885c9d14a54378a8a52e170a365cb2fb03e0843f665e978f634a5242fc8fdcfb19f687be99e0a79e924290d647bc6bdcf635943f2109886c0853a144c6f0c4f22e114bc814a30d946378b86fd57e810b07dfb47e85f63461291e707b699f60a6cb320b0e8642908a0cd620d727eccb821e0f4123e284c4c4c4c4289899714bc814b92f0a528de1e1e2facfd02160fd9f8cbf6d4889f21a710d11d9609a78037031ac285486fd39884f4dfa0bd14213131317201b294a528b1734b8b8a3636528fd8b1f3451bf68b92f654524293b1a6d892da890763f0348a3e309e9d2fb4582ecdc3e4989898994a5294bc694a5c5294a51061be2fd89fa17db1fb15c18942979249ec4d566cc5fb1d628f3b2acecd0c86b8bf492f467ae163e74a26513294a52e294a5294b85294a52fca1763f6be70f0a67da3ce8ff00587e084262043868797e92434427b62637a55c10a5c94a5294a5294a52e6fb67f063f64e7937f66c2608844cc1b1b2fb3bee144a8d9c16662f10b85294a52e2f0a5294bed4c6bdf78cbf64cbd94d410678b86f162fbdbead131d3c544ca1661385294a5294a5294a5294bed9bc8bf027eca8585b63b8a3c3f8c46c191d451e57084f76910822139bf98ca12791bc5f8f6c0b62702c2cc213dbc21084f46fc1bd87de17b26c6ca37a1bf94b564784262cc21084f653297a8f1b7f30531fca8861f428f29898b8c21084f4a10842131084f49bc6ddf983f999b58f6e0842e10842109ce138cf59bc6dfc31fb47f2eb32f14f02c420d131084210842108421384e732d8f05bf866dff1a4e08b69ae49e513c420d10842108421084f55b186587f127fc72fa09e146e21313d29e8d18780fe2dd07fc7ac41b5cd31042f1842109e9d1a8c32fe38edf23e3df398b4fb7a144564dc42109e8c1230c3c57e3ded65fc73d2f7ef721b1f4a94589c5c8b8208231658b2fc9f4f64868560d1fce3fa27e33f11f8b2d8f363ad7e43507f4385a5a38c8166a1facfde7eb3f592ed8fb53f59fbcfde7ee3f61f99f81f99f81f816514421084f5138c90577f614a5294a52fcc98bd87ffc4002610010101000300020301010101010101010100111021312041305161405071608170a1d1ffda0008010100013f10ff00819feb78ce32cff1e7cd794bbffdee496596739673965965965965965965967c32cb2c9e121338cb3e7965967ffc2fbf8e7fd47ff8211b64a4a115ff00f1e77c3cd3787c9f8aff00fc6df86cff00cddff899659ffc43cafe7db6db6db7ff00e10f0db3f8f6db6db6db6db6db6db6db6db6db6dff0056ff00c47ff81d97e5bf37859e562c5881fbb166c5b6f236fc77ff00b878d97e3bc6fc96d966bcd1cf0ffdc7f507f76bf70c6b9b6db78db6db6dff00e01ffadbc2f1b6db6f3b0fc5e1e42043fb87ed3b7b60fb9a1dd7abccecdbf4ce30bc4e2db6db6db79db7ff00b37f06cb0c30fc16713c5c76f5db3d0627eec1c8cf681dc32dd910d80b2636acb384ed978649ec2c5df82db6db6db6db6db6dffe536dfcfb6dbf0db6de365b6d96db6635e2286db659e0270890bb6d7b816a293e84d4565664f515aec9c03348a5d6df23c01b28378107ef89ce38084db6de76db6db6db6db7ff00a4db78596d98998cc6788feafe91c2dfeb2cf488de01638ddd551975e048181bd04dd36d50af711d0ccfd6c6d363eaf227114810fe6f1e21d0047ee830798e039e4de4c58e1b6db6dbc6dbf1db4fc4f3bffc36db2f3b2ccb6cb358f0e5627b3db88a1c395e0b22c8b5d883db0758b751158dd65ebf59e9d7524f76fa847bdf1d1e44fb0bcbd0441114104322145600049d701d1f4b63d830626db0f0de0870d6db6df96fe4db7ff8a5f86cb6cb2cb2f0acd783d36cdb658cd2302c6c80b6588b783ed7d984cef56527d8ec3bb024d2f700c27655b0b6900b339b0a3b72c02c83235a436ea7675f71bdbfc6c7688ae09d3710c739021922020423f764fb9c45901959cec3106db7e3b6f043fe83fdaffab6db78587e0b2cb31e2b13b2224760c016c618d7dcef1748d4b4827676c0eb6ce370cdeeeb73ecb95859b2c7596f50100e3c24fb9ed0a9d9177958d3dbb69f4988f7219a13cc5b017b5bcf7b20fa6d3183c3119193ff00703c2c7a67d42b1268af6ec9be5a96f0db0c36dbc6fc37e3b6ff00f11bc6db6dbcacb2c1ca33d7b987bbec324cefb9500308727b64fb8c22cdd82933b6c38bf7a15f6d1de600d62d4f78c6171b1bec7ef767993ec6c8bab6669a33bdacbe830fab299dfdcb769ed8c6cf5d8d3ee3c8da3b2fad5a62de9d6ec789153db593f722c3a784088f3177828f67ea152f442bb858618e778db7ff009678d983c19237ada26c89c8bece4c4a2dac8f8e1e95b51ec37d2ed81254010772d0f62e8bab76d3ad99d77611b156b5cb519dd20777f480eb79f2380feaff00c477d9c5c8bfb64e2c38265dedae6435eb81643ddaf217d67e0c56a4923da34ea4a7632bec4c2060a19b387ecf7c5630d60fb42436da5bf03f19ff00c3af1b2cb2c17642ea930853a9d6ec6d9b65d307891bed0c6bb8e4d30dd77b48507f41fb827669760ed95826369ddf62c9e16d7c26608d85ea0d46fafac9c25ea3bff2c933d845383643a25afb182c5441d76dbf6d993af97476f0b2b109c9b72201e326f6dd637b827698311a9ecb1aad8c53765b63c7cc02055d92b3c21861f89ffc86f3b6dbc8084c6e44dc8d2209c369eed5f18af8cefdec1d15d84868bac5c9d03dbf4cece027d8466fdc309e4a3ecb04ff0025318e318e3647c62396c0725d7781478751004ead9b113e1dc4dca1c4191a31d59ea4076ca368f256d7e3adb13529cdbceaf06ec8c1c931bb17ee28fd22c6c41d12e01861618783e1bffc6ecb6db3c3eab17164b0d65425d8ddc47f369d6126ee17d5637e84397bfeb67a5d219784d9128d81e8f7294d8a87775fb81dedd8d9b84d2a5dac7fc7b1a6093077961fa388b7b633d912412d8b3d75b7477123dbe4b61285fd2179a9c2ed86fbc1fd7446b7adb0c70edea510b10c624ff665182d569c04186d8793ff008c5f832cb2f0087b17de2b1975b9adea67a13b08fa86451ba66ae9b09db63704e12275916b7790f720bb2fbdebf60c9363adb7a6d8eb2c8ecfeaff00c9756e58b497fb1699164106ca5d8e587aad37c96338c2d8cbb7659edb0784281f64660b3d97fbb6e96ce013c10d663c8fd18f06ee0ac0ed4754163196114277216d21e06de07fef3fe0d978594446d75d248650af02afb127cb36edf72e98c8789addfe6483d647c276d8dd0ea53a591fb8f48ec46fb887b74c2539174be8e37196d86d86070269fb848cf78303b047784d4d96264df6c9d170b0e95b5ab25dddb1a7b9c1e0d2d3eb0fb818361944cc427cbc52cb13acaf0ee480d72546c30fff001acf2f0b2cb60598c504cdcc3eac4beb65d6c209c9663b647ffbbb77eef659780db1b3c0a16b6c3dcbdd9dd96ae33a9f8776db6db6a2959b6f07b2f0f0936fb976f6cab04a6008041c64724aec1beb0f476db30ddbb72d2c0a423492e80ec48a6591d25b90f031c6ff00f0ef3b2cb32ba2c0644acd31bba26659d95b6ee0760c3dcb16c246cb6c85606b39296cf530f38f5392f84b5e0ef021cef04fcb385846ac5c0f23f6b6241943b18383a4ae3632c272d0b63122db6a1d1e37623569c272a49796db6202c0620f03cedbff00c36ccf0cdb29e6ba6c307bc92bbc9aed823b6b846e890bbc5b8100dc73ed904824c43f769776ec4b1dcbb7df0dcb678c84bb78d8b0e77e191a887683255eb63fb12dd329f6d6d780b120e19e1f8794316791a71edb78ee7d16ae5833cf4e6c430c5bff00c2bf16596d9725b6e316f849f7a36fa4911f686efdcc25388e9fa8c7b0f7a21605db29ddd4b86414bb4eae8c9b790e387579f11b3c931f2d0e1ac812f7851f90362f6ee1ddae9f739f12eddf044c2337c45c3276c2096b88c2e90830c707fdb7f233336705288cbef09cb226338e8b745f65ada80fb66690f5b9cefc4bb7bf9061bf3eb3f0759f25f881246073d0863ecadb5f84f22f1b3bb8461ddb7c2d412d1187bb5e2be03ff8678666676721dbb782ca1fb5916d5f2fb26437e9e1df99769892bd61d1257b39094e7bbd4fc0177c13d7af3e01a9007c7a92ce33872cba7e1846494baf8efe2d2d8e35e5b24e5d91c348f43b5d771b46c030b07847e47f80ff00a8ccb92cf422f87610fdf51a24030d3b2fad0fdd83b4b6ec1918d6b6ae659ad1580d8fe89cfab3a9746752bfa9cfb257e01d476e4e18f86791d39674ba49f8e6967c0cba867c835913d3f11e7cc62511bfabcc6b3a7944e6919e023b24b266207c0707ff0004f2cf07edfa93919eed50f2c48ba8ee646e0e106ed803013d85af412e11f7147ee477e3c0651fbb380fd97bd77360bc3fafc1a2466269b081ddacf19c62112963933ee2cdb1fd4e19676597ead81d02767f03c0cfc8863a974241b1a376d46fb9606e93e8b7009b34598651c1c1ff0065fc2cf0b2971784b460245fd6f52f76bab3b9615eaf525b84abe21b1bb1d45092391975ee7ad88b3b3845d327107772cb182cb38c1b7b8ed9ecb319891a6ce763dd8739c9f7e61bf918b74bc150d9a4a9e08709eac77270750010447c0fc83ff2dfc6f0ca73b249e176be6e50ad9deb1d668ddc98cf72f73db027d9900f6cd3ad20811ead7ee183397a90b2c823514869e43536ddb235f5c229c126d190b5ba262b1e91d25d774f2516cf1e102ae844f1bd5d7cb21e98cef780588b2ffd5a7933e032864bb82004cece4d38776faa10669123721c382393f1a88ba47fc97f1bc2e43559d1002d6b2bd6cb861ae89f013791bd658470cee3d7ab8610e0cd98d8e3082473a8e3628c0f2334fd3d5ed9d40ea77b253f5e4e5c5d7d71c4a9fd1b023cba787d48495ba929dc9e9917eae927521270bd2738e921bd401367272211f01764ef1bc06b38b5fab18f61c629442ac784e0990c9ba399c4ff0006160b763fe4bf8b6d99e19c82e14e76b6cea45974c2557829980b5f53fb424a8dfd788eee12bb8dbcb191c09d4d9d13e4a3cc1b2282574cc3b2efe906deac01be964393f4c91ee76d9228c43eeceb7e8475f27bf64f76e8f261eacef8eb382d9df875205bf2db77e42e5b137f25b2d0072c07ab130e259c4708a5b1c6fe5749677191ff0025fca671a2dbc7c4917ea6f335aa5e13f52975f25e0c9612f9c9c0318898c1ad82e04617b5e062fd461996462f5b798b6b234b0e99a45b4633647726664c999754d31f52b185fa12bbd947259b79b0e1e2ccb39cb2c8f11031eecb381bc339ce436c7924e8f5132060ec361d3c3183dba59b74a7b1879393f1659ff29fc3bc32caf3390dd2613eb0f40b11b51d703d96023256d908325ee77936c7f51a3cb162b8750223b95c3d211f503c7d8ea1eb23fbbfa5d7ee07d2cd2e2c27b7bf0a1c7a94b1bd91e986587d5f7cbbfc867483678244b77fab3c26ee372cb390ea035af1a1246e4866cf22e27c379252fa9c699d253806ddf0cb673ac80f0bcb81c1c6f07e23fe5bf85e165336c89e8b7230d616f7c63a24f020b784f47c0163ec874c10c18c21405fb9698433e905720420080176933071c5978f277c57f5c519e4ff0032ff0053dfc953c9f0e5e4e5e00f650f5e93eb094fb2ca2ad0ca1849671e23b3634dd0c91bec098921c9cf763fa85b99776649fdad5e58486ba8d004468ce31b018ae9e2444707fdf797829316de9230ab6eb1d33bf03742f5c85613c455df912e1e5b31d418032d1d8c30207eac276786fea5fdb6bed8d0e9b6ef61edbaece2018a4eb336701a793b7ea4b4378851a1687eb85f59d5fb6704b63b3489c0f02ec29e23465465eccfc7616d7ee47115dddc3f74b55e1d1fd9551b9798160f2cf219c0e0e0fc87fd367865c04723db22602e27764c612d9ce4d5f508fa466f97bb5ff96a6002157c91847f0ea3c7eac3f6e4f1d3107d5fb20e17611b8c877c4758e2132418e2e1286e8ecb4fd5dc8e4a943270f44bde357848fbc6fdc92db37c9878579e498cbb7d9c1a9edf44e3bd81ce1f9b03246277383a97328809642012188f81ff00c0b3c1ca0fea63bedd928c7079d9ce1407eceb6405aad6d63ac84011133b65e7b4091cce8bfb4c1b1096e906fdc75c116939776dbb315249664a7c4b12133727a205b5d9746b3d7d5857a9a7774a1b791e2b0db11b0549297f1936cc78249db679abd273ea7c777f2b79e427dea41ed8180ffdb35dbb9db21eb8312618969b100362e08f780e0e4ffaefe06783c3b1ae12839a184e1ec966f6dce720fdb6358f1d5bc08644390a430f6ddef13bfb01f7085df22065b0bffd831beecbcf655df773b6cbeec589b9bf5b65f76bdd3259a06c619d126fed7461c43bfcb5cca9faa67d0b93c037f425d0796cc073904cb5bd9c47bf0d3d9b63d4a5e534c662b61bebcb5fd5d246779962a4109034d8b088f81ff1dfcafc5f8bc3f021b182535d9105f4b1da31db39696cf35e3780ba108c1471da3ac61cb25fddbe0c6371fd4996777d6611f60207f56ed7eaf0bb7d4ff138f02fd0383ba5b8becafd58feaccfab5be40cae1d0edaedc338dea5fe41ddcbcb3c964bae917bb1679a0edc784f0e01b76cef3b6dbc6c3907574cc282f713b2759f4da8cb81f111ff005dfc0f053d666c7b0e1a547ab72f12de1e0e416822008c67992eb0ea77ed80fbbf44769ea06c9609683a213eb1164eeecd085f216b5fe0bff103fae18ec646cf82c87ea19f53c0bf49cfa919e493ea5bd9d51b29fa98e08f9a13f7b1749e426e468b61272cfc4ba8048cd11d6f232b02c47a13c8ec2308f444470707fd97e2ccf22e581d8309756decee7aea3e21c9c74744cc783c2f47bfc935debf50c08e09277c07f48d72444d7c2fbf3bfab0e1d24fec9fdd01f70bdcec61d46f8f02da586c7ea46489eecc89dcc369df21f710cb1911e30f7d44ba483edb12c19c078cf7f3110377253922e184a9b049f471383923fef333c986c864f58ed9fb757b41d6d8b24d3a7b778cbdc43a63b32b220b30463d9e4b3b3b776190bb7ddffa817ddd3d602e113ee79d0e4463af56ceead40c9d116175258fd4b3eadb27b0ecbfcb4fd67071e129fa97f96e7d49fd4fbe4070c3f564941dc51fd5b6f4827a217b6d91d9a1f47b23ac9e10e764fc27240da58f08a098b3ce0470727fd87e4f0f21957f53457b4b09909995ce0ea71e5ab60dbeb7b65f5ab0c406f12dd4108276ebc38105136d176ec5bec806925fc437afb05adac45fda7a7b26efe4f8e5a8fd5dfef7e2665e24fe5d12364e1e9601e5ff00895fd4a7f79283c0659d10b6649b69d229bab16d4fcc7253de13ef9530db0ec6d95faf7c0879383fec3f26679160c22f495d7f76127ae579267cb22759621abde0efee085f76c35ddb3b50319b65da2e042c3859f7b91a3a61ce3d3ea5cc82f5541d1bff000bff0012cdf77eeba6753019180ba95b33cb3f09e068b321fab693f712790f74b76171f2c3ddde575766df71eff01c0f59316c4bb0fb84179670393918ff00adbf278665c34e2fbd9a3ae18199e09b10123e016c9f6c4b0985d0880e5e891c3b8d5895c82c4cc2cfd66f19f461d69fa993f7083ccd7eed6fa817eeefcd92ff00f397678312cbaf1d9e89783bbdf05b743e5d1f5c522bc80d8cc6ed72e9c4b4142dfa8534b27f031ce361b678c6605b0b0a11921df023838383f11ff499e199e70187536f796c0b30e8e4926f2c7b9142f411765723af2192e35fb8658dadaec69d57ea5bbede530e779664eec2c0f72cc86eb650b4df26702d966ead8cc7db287dca444bc9af24d2099d4e489c4b3f64f2ec483137189323b6451efce03e447b322e48d9f4b280db045842223e0707e23fe43f379c99e0de6267c0b65d6b0f28344401de776f21310133db01fa21e8466dd325b2448242b4eac37580fa83fb841c3dba3296dfec76e1a468e8bff36648745a7ea48e8803bbaa5be17f70c13c24fdd99993c3c16ea651b1f64e5fd477c2faee3af2c3a375c7a49ee2ea859b3f253de4e3d4e06cc1860444707c4fc07fc97f23271e9147d6c233479003902f8b6f3db168ee5e1beddcdf73ec6a00ce0008feadfd70076124d1761ec770bfbb37d65d66418f253f767eaefeec83aeeef83d924fe718701399296572db6d965fa921d5a7a4ad3ecb38c8b45f231d16f62c62ee76770f5e23484b1877f1d3097e088d991767c9798e0f91f84f81ff0011fc4f0cb29690038e4a96f15de784f721139c326e90c69600b47767f447a6b1bdc61021fb58a282468f6140eeece49b0fda008b261fa9469ecdefc9c70d2d16db612c2af9772dea576db6596622d269473806c881b05d8c7d1cdb05269e7975225dcf23ecfb2dfc3905ba4a9dc214302222383e07e13e07fc779cf83c3c17017df0cb557d580f597597e0ea6f69d4a75582753a8b4bb07918b7160c6e647511df0278765bdf9033cba32699d9383a2d4e88efb3eac7b5996f5020fd60fdf8ee264f8112da4884436716365b4646e59b71b43724d66e5d274b0f5ba58183376f52d8185d9d7734249f8fa9e4e0ee367f02f3c08e0f89f94ff8efcd9659d8b635fd4bfbce8820606581c2d41f6d81f607bc8006757503097c09ccbab6a1ef86db6d6174b626dd7c25784a9fa8efe966b6047d59af093ed931b3243792ea437efb86d8b45849f098cfea0cdc6d0f19fe0cafb3876ece586f928753920b75219c274ee40fd8bd474c82e2463d401756979561b763c5e1f99c334a42d6bc9111c1f13fea3f2646464e0a5fb61f76f49ed98e85bdf1b6d744862c2fd04934c1bcc3071b5d214873d47ef063636af90313ff0020ee3de361e04cedb4ea4c611b7cb3fa923cb1b811afab66cb0df242497bcb00e897f9c384d8245d6ca6dd6d833961c27af3a807928fb0b4fac6d7fe37dc30e690e3ca1c3c87c0584ea2665bb9bc9c08e0f91f90ff008efcd6652f11a166eff44797eed09e37efead5c3a0b504200b1847199992a0ee059094f63504fb839ef00432097a9da47e8b487f90c5f499186ed94d99d706cfe43089eac8092672593873663259d58d9b33602d2fd05a0c8db085f79276c43b43a78ae6c7878ef246b83d65bafc1ffec66e2d6018dae43fe06ffc152d97818c6bd6403ed3cf2d5fd900a5b2174fc4e3d7b661d8f406278467a3e4095ea383616dcf0f86c70cc6483fb299927937df18b6dd6fabac96c6d251679664e992fe592bf7c23e327eeccf21ff00c66fa5ae69c319deded2db6ec471939fae40f8771fec5eedea4021c08e0f91fe7dff005bcbc3653bc9fee64e1e1b6cf3277ab8b360ac15ae3d99370c9bc29fd2336de49e70063621a830b107236dbacbae35b04387b6cc6da13e9b6dee575791ceafa92e1749b4e19663d272494bf7921fb80fbe282e9bb7d712832cc5bac80ced52cea5806f7c1afbb2403919ce08d3f461bdf5141c8470739c9fe4db6d9ff6b332f38326776f12eb8a0b602c7598f4e036df8951ac4c04403b1d2dcede06da6063a8065a77112ed0f8935cf2defcb48fdd1376c0874ee59e1308380366fb9624b7ae178eaea6433098f64161fa9c2e9e4a4325c99e237a4be1c330e4b3827d01120408e04703f23fd0bfeb5c93fbb4c636f49912798a83237a5db6e67dcc63ea70665ab6917b87f44d332d0d80fdde08f6c08dc942cedfd5aec6ec310e19fabb88cdbb6c10e7130bacf4f6cbc793aba5de61e5a16cbc267b64726f49c272494a48fdced896cc099b632d9a0e30dbb17ae1f8967f782c2b4eb782222383fc47cdf881ff005e90a5bd1dd993f0131b2d14a0dc603804d6d3812b7a0d863bc612dec3ac93e91fd5d33b93de238542843d431b66965bc0909c23a8c84db702430bc2ef56e4fbc84cb67c999ef86725cb3a9e929b6100cb0bf77f7b238c03332d9783593471b1512c579bf0cf87ab62fef1d78222238383fc07e30338ff0082cb33c1bccce309774f12eed35b184cea2dba4e82c32d2b604d8e00fdccd74ff5b0a89f73e43db42d12e823bc30ef2932d9ead21c61efcb5fd4a6f96b7827443df96ff2deb85e118c4b30c4b2b2f51ab600ed8021cd21fddfb5306dd566315ec654269d2deed98d5a45388d8b267070d9f03a870739b5e51ec4470707f80fc0f0059a7a7fc1784921933e9998e0056e89b1593fb2312d863acdd4609edfd4fdf6633767b9d83ea4f98463f71fd6403dbdc35d8d8b0056ebd8435826ddfc973dba7c853971df497ef2ff00cda3b091861af1bf5cb1dda436266da139bbf1d961022c601db2de33f6b90dd8776c7ec16cbbb0404719402c2e7769f73917624c8d16c5e04c8f66384e4853c2018211111c1f23fcab3b9da1067a3fdeb32f0cdae09ee05ff4d853e5b1f80b0ba0870933db17738666dab562c45d3bd97763148dfd109303b861db645838605b1f767665849d32f6168441c046e3be5b0f50123746dd97ab73cb7f720e2bdd6666206204400e5d3ec87d876d90fdd30edc8beeb7d1dbc1dc6a121a2546a71a6f5138931b33f5c611cd8feb86d37566bf0cf387978188efecca8e07038223e47f85e5bd023bbc2d2c3fdcf0d9f20dd75f7d9697b0fafbc823622c2cc41f09b4ceec03afbbf56030bf63deab1366192df73e9f020ee2ff00d6feb27e19457774e4be976ecc18de983cef2c43b47d881630df06125afa5d4204f7f2044c4f8b7ab2eec31c58849c3dbf6d96b7b183b5318fed7f52438640ec6d1d09ee1201d325b7e8e5fa98cf4b1da11c9e3db5c60363a6ca0fb76425dd8e3965add913b871b13ceb12433c9767022223e67f90d81eeed6b0716fdbfdacbf16661102dfe80437e365af22d31e1613e47237ecce81223a02cf8aff00093f0b7fe96035912f48403ac91c190827735bd561ff00ba5f08be8570d92c4230dce106c1b023b16cbcd8c6d2ec612452421c91dac5c8f5dd9d826671e351ed978c7d8f0bdf74b662485a58c4c237a083ed633a7a857763db6c888eed09ef786b3d840b76f7e440c4d8f233f0798728e170220e33e67f81e4999e44b24fe7081fed5e1f83329bcd8c4b025aecf7645844c52cc4cfab328c9cbdb33b633d3a6775d307a17d124dd745ad32c5ededf594ab7886c2f7924f9602dad916e04f6008e8fd4757d593760ec2f10f1c3741e40581c0a89d249d48d97b8ee4691dedb4dbac5b61d9bab48e583f4c9d8e3d7564e4f4cb09bb3e985b31b58461602936fb167b06166ac178bf262162161c1e0447e13fc4cb9216c090443fbb3fd8f0fc199e0f882518368777bbee489116f5e4d8c3ff00ecaef017537b82ea4be079327b939ec83d10c93a4618545632f2fb8c8940ebcde56af71c250a6fd453a279d7b380692c08466790c759e9b7eab625c189e1f5967ac2843934542283656c380109f53bf77584efbbb7f082e3909a4b4ba58329eecb8322f6435b26b325061de4a378cd8ed67ed60f630c6cf35812ee630f9f378b49d84441c9f10ff02f2399ec6aeb7929fd11fec79797853f02016fd5b7fe92f663af76830b238408945a1c9d0ecd8276bb726ba6c7d9c44b3b1038c3fbd9186e9b5bd12baa7f57a8e91bd20e462b37f5368cc1b9e4d336c8f211d3d42fa5818e91bedd071c6f0629de4f4748b161c6669834ec9984a78cbaeeca4f1d43d697db9d345f7233c140f6d9bb1c64e7101e1b25ec56155bbb6c4a5d9631c1dcc649af5753d471987c0802e4e445cefbc8447cf63fc268b2b3f50752c949fa8067fb5f8b3333c35242111eb24014b3d58874913436eb92107535f2f071bf40bef2b1377a37d162dd6ce6a361a7b007b293fb40fd4e60e8c4d8b1e25b5d58c061b6444e0c626721c32c012f5fc88cd6960a11bda2fd700db1bab1b22df20734816a83f088f6451bdb3b9664cb9d965dec6fb13b21b6837a26f5937adf42c0cf31dc945e0f9f01d9208404564208208fc23e07e5fa31e11210099fee78797866484a7de703b48083ece97b1d1642311771ece5b9a020f4ee63d207a587dd9db023034e121843fb9f5d9e937a9f11f69b11ddb585971e336bc1618eccb2904be7bbafd426b9907c4aeb1edbedc961c6c8080658fb90592df1327afb619df17eec0fdcacea5db597286ce68ce9e92266c99ed91e4adead7eadc3e98d980edd8f27c6ee5c98533c854b32752165e4e0447e13fc06adaba8b225f5111fe17f1bf366782024c72579d2ed332498900b37fd481b0d1aec7eae8d8e79743bb58db2e2d3de9bde8594f310a44bdbea586cc57b8f6cba60fd0c279894b64361c98c4e9bb870c67965e7b362a440cbafa642885a00234e1b061e1632c9e3b17a61f5a31dbd12bfff00c90e2d40ad7a49edc03ea9372e0d82cb77b20ef6c7208ee23c51752d6e47a88777d4c7f50dfb66c76d0e96119e724806c00f10c22223f09f999725c0639c26df4440383fc4fe37e2cccf2d8e320796ba2f5e6199feeee7fab21d24c1ea293c4ec23acc2192ee583d6967f48309db56cd321bd72461d176999ff96fd5eb01b276930da781785e996332e9e5badbc3324064bcef82fb37a7ea5be5b6eb0237767adb036040e7790103a385e0ba2f7a421db630c66263b84aafaf12ec94ff00f2c713b84bea6eb37c85c37b9237bf6d57d813ee48fb686e97bb66e06db80238ef6d36c948f72719264744e44db3e038111f80fcaf1d39edf7304f5045c67fa5fc4f0ccccc2ec8c94b325ba1b3d8303ec9ecdfe992a76ca47a988be870b8590145adba1390c084c7eafb12572f719fac61dd6c20b9c718a0deeebee4f0ec3827ea6d1c3bb010b206d89645fbba34dbabdbabdb06bb6189d8916272c3b960297ff2629e37a2305a25847a99a16dcdfadb1fb47d8c574db4d6f2d4d08e6e97ad275a6573bb785bdd92389864cd0ba3c83a61c0c3a9bb8e72c3a4375bb97811c1c1f33f30232bb13826d30707fb1fc2ccccf04e393ed4fa2e6c841b56c3762f47d49fd4ceca9d9ad492176a152c1006617ad20e0c9302ce5663020120ca0713244b28186edb96a40e16c59589a5d560e43bb1d41675c3ebd5fc2c33c89fa8ad3490c5dd7b909bcbbb57dec0057d5b453b86970bf526b384d4ebf4d9c79718dc9727659658059a41f4f65c0dd60de23f464ea30c5bb0bbd8a30b636c963cea182e9584a8e24444739f13f236da75861c081090707fc47866661240c87370b7832c26486c8ab3ea175f6d80da9d9612454a51c3723705d3a8c877b70fb0d106978e4651198d98c21166c014ea4e83605e3108ed8f2b25d5db2c4989c31d407ea618e6d915db3aeec065a6ef876d9f2408ba19087641d2c210bb2561f8648376cb30b12c8f56c6438242cb13b89349842d901fd45c94bdf92bec959951ede5b300b7a91dccd1d84723823e391f97518565c3c2c82f59383f13fe96786786485d568816aceeae48fc77b0d1babb6a2a307e0ddc2aeb22afa88b004f91991a06672158eaa158400d8acc4c6893101ddf69dda0ea459002318e70332f125d523c891eb840bc7186cba6663bf6fd03f7660641edfaadb68d062c71f5a22499840c0b493a4092e77600607184641e4bb702c8fed6626107732c2c9ac3b922015ba4e3f4de22383923e036fe47cbaf3d41870a3fa803fdafe17967866782c8bd1d5d8fdce4cc891388e3c8b1668792ef93e76db5761a46c4894bc4032c8ed27024e006b2700fa22e18437b00f65caa6ad675ac9d88bdd6701bcd8c561432431c88c0d99dc4dc61e5a88a827476dc74df494227b575fb59f4bec30cea20ba64867bc9358c44edbb764d2d8379edd831b56756ed6fb0489225ddf690d6ecf0a5996446dc0d588666cfa2391f03e07e536bb2adb38eaecdf59ff8cfc1e19e4c2b68bedd7b427eb2d3b9dcefead27927eafda413eadebd5b0dd64f56191a226772b359653465e01175da400ac7d9b0d164df654fd204dc38030eac8ba7cba082d1ce6f08c7db41bda50b46d275e17710f32664ef484e96c807e91668f57ac767af6c33320fb31688a7d94edd8d6d5f2fe11d0323326c1d93f717697f0859838c7d2137dd9a918ba2ca43a9082320e822222393e27e25e3eb6ea0f0827a98bf441807fa5fc6f2fc19999bac24255d73f7023f4863b2ff00f2ddfa81fae338be936f92fc2fd086b32cdf203a5e1c819d3743175ba3315a8803a05d1c95003923a59b3a63967c2f0bb6d8f2c62c491010ac845e16d36ea63d4e335e10c622eb6e20864fea13e29b2d6f90e3cc63efd0827afb581485f56c60f3d87be5e3c9fe21ef967f51dfcbc2205ece07f259c1195bb274cda09257f57d74b8eb6cf17748e6cf0e04447231fe0d1fdb6977857fec3fea7f03cbcbf166678755d43f366875b78c84fd5de47e8418f27f625fd4f520fd9c35fd672b93b983d2fa884864c89dcc49cf23f77f458efbeb69f7d5a19adb83285ed98f2ccd804b264343bbb87713311b8476d5e001302328ec58d9cb7685813cead17d45a7d1744c604fe8437c2170781ac84164cef0d25d5da0bb138e5437a5bb25d2d13bbc66d477788888e0ff00174cf0827c903f44007fa9fc0f0fc9f833c84c936fb661cf76d28977fa96b103640fc0ce707c8cb080d97d4fd511c0feb1bf7a87b07ea0ca976790c9d41b194b088c823e70c641d45965d486ea5f7684e7ee72db207a8d6ed19e0964b2b7ad2279b2b31883ee01f7622ad4acb38ef1b1ba2d658c58a103b22a6193a45580c90f14941d84e824f431fe612b1aeaf27764faff00adfc4fe1667825e2472c5fc8d8961e6405d079c169c752317d12ad0bfb59fba0dfa8dfb57fe0c51e8eae93257a584ebc96ba76469f688d8582ead97723676d8d89d5e1772debc3bca1c38788641a5b1b7801cf6cfef044bbcea4aad4de17c363953587aa14b9524f491b77bbf8b18396674b5650474100ecb53ded8047725b622383fc0c4a0632d82431fe67fc6fc599e19f4da8561649fb4f34f4bf92d7f50f51e70b9fde43b8ff001c1b3d43a25e1007c80901062f0e67b015804627ff00e244e46464b9c7eece997dab2e3facbc38912dbce043599a466de63c199e37dc374fdc0f76efe29fad84f22a57ee7a4a0ce036d95fb95c443285c6467a707e9293b6cf6dca9329173073a9303477cb7a0a6c70111fe2178eb512eaef476fe35c3fc0fe0797f0b3332daa91b9d2889839457eaf5991d7a5af0380706cc27af2c2f27c817dc9a1df3c97df9c003bd8092224202ea4de1a41044d817899e6f01ee43acba23e8b10ee3608e361907704175c0d88a7a9496793bd32565a08ac464e00cecb904eff002f1e4eccfa86078c143c50d6547cf7b107926a1e0f7823fc388185e4c58e86000fc7b6ff0081fc0fe46796117f2310b0f77b3dba23f8b7212f9c3485e896f16593c6affc4118c06cc75ddf6722cd9fa9199127830ddbc62db8363ee4fd30ee175cf7bedd5925bea3dc106cc8b2ce06c6b335cf27393fa17f670c43cbb4f27bbb2fd19191601f2566ed8bde04db10b67903e99044cb0021d7122661b00ced93ddf167f814057ea546197436c753b783f0b6e7fc03fe466786fb491d1821904ee1cf236f4489e177832c90b19e5eace044c2c5967bdc081dce4e5c696c7513c32c793bcbc4e4eee6d76738f08e935b5d2072082c6eccb17e8e3e26b1b56fead4cf52afe52ff762cec9264c6ca6139024762039643a9ed64f1d42d7936a08ff001e91fbe0fab290019c1f874193fe241e19e0f4c689244227d4729a3f519fab00f221288fab0b243964cf42de875247f787a71678eb6081d720367ad8c360db9bdb7d78d92a4fee796d0ac2cfec0d8ba463a8fab0b583664a13d75946c6d3a32106a6dd72eccddb96a5eee97abbfa4a2081a43d0a0edf53dcedb740447047e6de13389b559f91dfb06c93fe03f07978f31677a193801f2ec7908176e48925bcb0b0b08cb0924b24d2cceeccbf9c1f7c0f62103ae24e4f7d4c3ec3a913db18af5b64a46c3ef6cef674041dc1048c6263ff00d9def21eab62751ddd6f3c64ec1e2666fed8b24720acbe9675e4d9c5bdb4764dfa88a33bc8f79e0506ef3a20477dd941de704447f83798ece1b703d6ca459f876586afc3c8e1feb7f0bcbc1d2c91a05b78899c4c2c6614b611b1db380bf71c64059d70493821e40cb0fd47b94b631da30378636cdb0ba49b242ea5949ed613ef17446640ef901ec7b09bdc3909fa9d2c78139876eb773bb7b60eca55bd713db74918cb27de8bb3a7d43dff0067e0945ddc7864311116fe7c428eaeaca73c8f2383e2f38e4f76660f93fee67e2d7659634f38e9950ba36f17987bc95851b6cdc8b092038c2c2c0267d8751240e41e1c880820b308436764cbd71ece5f5ef12c9d09831609c72048edb7876191b594dace0e1f25972f1edaa4b9297ae0e5ecfb3fddd8cfd5d2b7522d648b90e2447f83726763c9c36af58fc0bc2e1b353f45840ff53f89f90f9215d25c7c8d489b1c832d861cc83bc119c0dbdec625fad94dcbff0009cb1b03606cc3190cc84863160634ceefb7fea5e1e98c1a5ea74d2190f45a09362d99132f3762cea5495b59524bbcdb54b53249760e33a975798c72cc17c96bdf526cebff00d9e08d9d3374bc7023f1fdfcb79bd2f078b601047cfef8d3bd91db07e77f23f899e1e18fb69b29ea0accd61e09b102433e60eb03191211919975901ef0d8901dddb8081f08134b55877032392716f52b49fddd30becc813685bfd47419c85ce34b7b9ed26ef7027dcbab3b932db2c96c32cde5c95c2c3de4b491b2bcb6d02f5ea0b778b3ccf6f3886223f3e201875741b7fe6a0ce0f93ca8b607f81f93f27f03cbf06fb5a4674d4bf42c6f9696b7823c6ea3ea3b6eaca32fd5b096dfd72c3e5e36c24a023bc5bacb31f7c05d430bb23586f9270eb61ca44baf187530cbf70c80e34ceff76659c3692ebe409cbee52f0beb2592b2eb3d32cb8a3dcf21568ea21ec830a22403c830888e0fce4d2fa964c9a83a8f9bc6cb68439d7f81f93f9de1e1e1bccc5a45a32d9d987d43191c20cd90ec33965bc1791d27a7b048c81619224b674fbe352bd5d48ff70a1c0a76425e9c9f0aed96702e46c91e0565de49ff00ab5037ff0096e4bc6f3a87266f049df2d6d4cd4a63a3b26b2657eef72ea7a5f53ee506a4959710f8b2db18447047c0fc5acc6aac090a1fdb21f89b080047f81f93f95e1e5e1e5a500a4016cce56c12323210f21bd265fd2585abb1b175f701f533abeec320131d124cac70513abb4bced02ce5a58b167ae0cb75db6f115bb9c19a70100c9a9dc6c36b6e4edf5776b14831dcafea6d7d5ab688d9996248bde18b0ba210c2ed9a4478b6dcead396c1fdbc2222393f2600bcde16147911f8170e2701fe17e29f8df93f166ed00dec7d20b75744bd4b840c4818119b78234f61d8ba48fa99f3db1cf6618337ab3257b6f09bc383a20b1fb973dee8e0fb78085d643d8d859593d16077d93d7523f56afa4f8e0d2787646efc925b2cb766d32e858ca597252b75246c07b37544f6380be1fb6502f96e93c911c1f9f7c717d5d851e707e0ddbb2ff6184a70ff008f7f23f079499e475404913894d32ea013026c30f01201c4c58fec6177d8d76b3a1813ad9779ec3af6eaf618267ac14dd4d0bc4b9107de789a99abdbd19ed987768590f1a4b412d27a20e36ee41fddfcdbc738b4eda2d9bdb6eb5377abd5f729389de0aec8c83596c85b03767d08f5677065901f779888e4fc8b8368f879883823e4f0fa6c9bf0587f8dfc8fc5e1e1998f4c45953c1a5d4319b6004b380824f322d1d81d25fd7907ec4bf7e5eb25d875095b6c0db112359fa9c2cdf8625b3edbab767e3ed2cbb789b5e8c457b6c91ec9cd66a644a0eeeb2deb6debbb5ce8877d9c67577fab75c497ab5cbb25fe4bd79393e7524f494e18494d9f78466d8f27bb672da743323431db9dcf91f76db1eb11c1f9f5576763cb112230e08f924cdc8fdd81f86a7fbdf8bc333337a45bb90070099e588c8622332c32102025881045f5b30e82048afa13d75b63f702f2c30eced84c54cbd1342fa0853a9882ff00585f4c9ea2ddd9ea6de095d5fa1200908e44e88ea7520e014b1ec1ba7891248b6f6cbdccff00e4cbdf64a40cb6fb0ec1153ee7aef81f25de206b23465ab83d2ea338174b702223f36198f3279c9f26d16daffec181f00d7fb8cfc1e5e13979b5a84737db03dbbfddb9d6c36b363a4a01680883b684993474439c1e96cba9d84093ef4a49d96df1b2bed755ddb34320f6cfab03de6da801ec1d77c86744c3d9c4dfbb3197d4910ead4e90a13d372dd3c6d4b12dbeb83153c0558c962b252c065a431636109aab00381b1745903bfb337124989f5c0888fcdb6383772c725bf16cf37abf05c2ed07fbdf83cbc3f0497b62ef76eed338182119643dc642206065d6c165b92b723cb396aef81980bd462f53e75c237261cc97661b28123cfa8f681d643129c209ef0376d323b6488410e5d4b43db6fbb4e37fb7d64b3756db31e3a4faf22271fb95df2c4a465b9bc1dadb2d190c60b3a732319ffe4444707e57a16d96f7c0608fc0d96ae4307c705ff035f93c3f0498181fdd89628ccbab462511ec30c98df76d6df3b9fe89fd938ceed27b2895b7d17ee3ec8ed9bcb28f6f2d7ea39f7cbaceacbe91e4440dd3cbd0ce8bdcb975767cb37cdd008726c3888ec74f18d976c666c85b91fd96596d36d2ce4b0426b2426da63227abeaf0f173b9658493940c7f5c8e0fcab20ef58e6b7a8580b7f032c1964581f866cfddf59f5fee410113a70fc1e59e3ef1bff4b0ce316996978e08ef8e90e30b3cb5cf617336e9e37a37278deafd27d58c63b9d91963b3cc12197ac92bf6b3fa8cd8fa70428c2043775b7d2d30fddef13bed80b4cf12f6e13c1db0eb2eacd17c9000b129b7568f84b332e3d36e9e4a6f92f4992630b2408f27ed3d275f520dea41623e200188f81f91e2e0790d83c23f0e0a1bb1e72cdfdb8e0ff1bf07e44cadd3072d3a32f4bcbdf94b4e5e1e4f2faf89865e329b22250c65a69c8ccb3ab797a31b63781f73969975b016fd575bbc61c813837247b91ea6b79e48e7969d32666041ece0add3746599f56f8b5b1e5d25bea76326659e752932cf0e04a392922416bd0b635942d8b2126209b1d985564a1c1f023f1af105e105e07e1ca761beb9c94b4fe47cff001bf8583d53a88c2eddd97d20b121fb90f5beede5f81ad82b7ecf01feac68edb9c066c26c0dd8f2cbee33f761fb8ebc613251242c8c24422d37d9618657638341a96f5d5d911d732fd363260dbebc427c87be4198648ef57847918ea6cf2c5f2ce19ed3254b2c36d98d49c99137a94cfb461280b7722f5029d0bd9091e9060447c0fc9a51c7d1e0e4f9fd59e766d9c3fc0fe541b3bca17cb0fd59c3cbcbb5d7763675eec66ec248190c1db11ed96337db48cfdc3fbc6e4b1f4b4b6585b57eedb7bb32121910f48c1e6b6e41dd8dff00ccf4b3c9533020820cfa83517f5683a6431e1240cbbc8021e74cb0b7abd4c6d94b13165e0ce30de2e8bad942eed92ac5b764878687511f9b65e99eb79721c1c9f1664964396cafb63fc0fe37e5bf15e19993b8f57940d8223643a8e0c8c21936ff006d79103fbbc9fb6d91097f51bed0ea0c83844bb3d246c1297e9947b2d94b6aeaed81f567dbbe1af0d6d902618533586c99666e65eecf528b2cb72c24426c3ee064122221adb0db1330932bbe6c853a750061c0f23f1edbcac70eae0b586731f35832e88e0e572440591ff0bf3787859f9bcbc33330b5528b7c9c203f701c5a4f9310bab2107be1d278c413d2c7d8fea3a4631d12ee60d22e58e6c06273ab35813c2eccfe85d3166592eccc6f1a4c279087a488eedf32f10f50d3a2d0ef8eb6725ee5253a98bbb1623ec161e3c2f6f7c04b44176111082b81c08f86fe278a3dc59a4860e4f932c57763d70fb38dd42383fc2fe1787f03c3cbc33c0e5b037c6315db0de0333af6ca11ec76875f385e06f53bfb93a5df35eac43bdcadb7359fdd3e8ed13eee8c86bbbee2e8784066cf749ea74b311483ad93abd2f11edac3b0f65818da3f9bd5a6ccebd94927063766c66e9c9262ae817696dcd96b27c9d28d480afdf525ab0c109a0a8e32d21887f33ce51a61c9f2673b26f16f0f15dd8e1fec7f0270f2f0cf01aa0b63a581eda7eed84c8618cbf862cee440e5897d25f5b0ee1d91d4992c923db009b2164fda953176fa4c6859d3594b54e90858706e43f6dab2990617dde16f56ba404e8f23a0bcec86dbebd9558da0bc4f44acadb5e27d4ee825b2f510366fbe25a9e2215fdc61eb869641ac765db381fc6b6c4fa213d47531c9f353ec8e5e386b63fca0ee2fea5f0ffe933e49f83785e5999e06cc360ade86e849e4f14c21cfb9bb691bfb8658593778dafbb2ac1d6c7c652bb33f732eed60fa83b63b71755bd9626e3f717703ff0013ee6d804425d4b5eb04ea33f71ec40ee1825273699be374876c16f56da2584a65d64e3605fa4825637dbd3054c80ddbad9d9753318865934dd4ee2fab43b3b1cda3b45e218f81f84ba0e2c1d6393e6e3d2f39c143effcd816b1d00ce1f83f89f83c330bb5857a93a6b746587708f0c616ecd4f6d7db021db866e181eda6d4fd49d097a6debddde6083ab5b7f4e113d8f5c826445ac85dca74dd85a05d3fddb1d4206d7ee5fb49f6999ac18d640c24311681220648bb32d32dc9eb040ca48199db296e642488322360723046cb4db671e823111c0f1bf8569e1e61f01f35dc30fc3287abfe778787e5936fc19e19e1992c3c9346f6d82facf6b567577c379967d207ae0c3ac32ce4837708dfbbefdbd2f169fbb44ebeed0fb217ec48c165c019d76dd5ac938383e4e93565fb439db7b378fc2204f67cf5c8ce406c5adbe4bc2def777392ec7d4eb646f76365ee642b6871f4b020c6d9e07ee0dec431f1d86df83c2edc1f579f2707c19f26208f5f82d0861ff2bf89e1f8b3f16666dd4ee4ddb780dfecd3c918218c8e0781ae2691af5129fb94fbb52380ad3c277f19a267a788f51e8f657d4b09722490f6c840b3b5e0e1eeeca6db1466c3d826446961d7510c8587b6c32e9dee59c8e0f65d9e8e08f627f52c3d9782cb0b72fbb21d9693fbbdc1b03b43b3e9664430c3c0fc75b5b78de49de7c9c1f17c67a6f072cb410c3fe57e4f0ccf0ddf2fc1e59666f16166c58b06ad13d870f6f161eb0c0e1abc42ef018d94f7d84b924b6c9797edbbcf5b11b5a30bac583d11fe4c6497a47d6485ee6d998d776fab6ec00eb131b9766a6ce9d92b803848762c9226d18c620ec5837d5bb18b74169fbb28df8ca0f65bacd94b3764d752cec0ba3d9d6425a6c4533d9c310763c7ea21861b61fc4e3c0d6979fc8f87b5bb7cf2f9760bcbfc6fe267e0f2fc1e59999f20773b2528137b2c8a1bd49d2fab798c74dda5a0c88fea4d8d9378f74829d917a10cf2d7ea0cf50fafc8cb81986cf67fe4405eee845b835651c3a32d01c87b05eac5d8ea42e4c5986333b8cd9d91ea048135c9404fd528f21ecc4f3cf775444cbabef1b2d83b3d92727025961bec94c94c3cb125aac705af0cfab0e30b57a4b3db6186186df8ef2bb4710f1753c9f3793bfc35d4e7c9fe27f1bcbf153e6f0ccc02fe5f533643331bfb3da5d4236fa8db1e10dc8fdc94f1b89d6752baea5fd4f68cfd5885adee08ed5bc4613d30d93ecfede01daff6510ecc092883a669a23c0c89d178aec805b289d1ead6f49c6e7eec198ead5ec80cc2eb751090dc84276b31964bab3267ae4a5eb87116b767b33ce4f479321e1189e99d7776166308d01f2186186de36db6db6d9f687b432a5d21e0f9aef0d7799e1e10ecf27fb59e5e36538df8af0b332e0d86c1a7d960c1b7f72ea596b098dc8d9d985bb1f0ec2196c5b97567d3b010332216f5a45d93c1bd7b0ecfd46e1fc6721a2df4877fd0bc0df760af8588c727f5622a2c9d5ede27ee71238c7b10d5afd5a5040c97602598da5ea4706138bccd97876d897b4f5f86f171871e00b392772169064305f1861878136db6db6c9cbb61bca7d16c316c3f178e3ab82f0bb5ef2e8e37e4fe27f02fc1e17e2f2b6cb6cbc2cb2ce1033ec2551b1d39331ec3fd90fb860f00b7858db374eaeaf09e05adb02f1bc641750d1b863acf58db8c52d3e9f535af3482903d81c0f7323d0748011eafbc83733880f1fd5fbff531d9fa90514b4750cc731ddb720f646ef7d919bc86cbc3e485f673839f798e9ba79de7d47482cee0b00339ae4009938db044597f7777b07f7c87c03bb3eedea7d67d10c30db6db6db6cbbd9d472bbcb55e4fc0ff0091e579df9ecb2cb2c0463dbf7a09d82230f2ec87adb5ef6ec67029b88777782bc155c8e790787c96cf8caf159f210bc8c66c01afb6df5bd586bb1ebb3f5b1fa9dbe750c8fe8b6d3210b448195855f2da0c831bb2ee41c9d271ec285ab74662db3d325378272616712b5e439ce1dcb7167574765acad3d0478b04c8cfdc20dc80b17f492e413c6de163bd437567d10dbc8723787daf4c71b2ed7a4ba3f03f836db7f2b6924b1c36d96db662db6c67b18ec7108dd09e7298edc696f77564b5f625b0ef82ea33c34bad9c3df9319ada0e2eca2d97246b0503c80c893d9fb89d592cf2feacc5233de076349fa86ccc8bee58242627968f01ea531764bd6edbb2c9992fb208aeeba2eebd71a0e4c59897ddbc3dc5e6592eb6eed14ee8ba80098400b7b78ddaf45ad2183ebb486ec50cfacba2db6db61e1b6db38a196d9f7977ff005b6597859665b238de56d96db48b58d4316e86673888cc1ab7fb930662d98c623427ddd849135769dea248dce9e08b827724dd7c3259fdac990c9efed87dd98c7b67ea94f90b6a362752fd62e6e4094ff4e001cc56f523390ec940b465e419c8aba272dea75c131c3c73a2dd9e07a92484b1ea5b780cf7bc9343b9f93bb2c50e460eeead904700db0db6dbc1c50cb6cfb5ebc37fcdb6bcbc2cbc3ee7e0b6cb6cb016314b3e4ec2d786e10f722b7ee6fa1084bac6db8d49d4ba87bbb36f5d91de0ef2022eab2f031613610e1e3ce0665210bdacf1df72ecee21a10632406587761331941d16cfbf38d022b0b6bb382ea91b7ab487736d0fbf81eb8170781e0e565e78df88e4c353d797dfc052e8056ad59741cb38d088bb9dd9c2030220c426db28a1b6dbd67de56dbfe3df86dbc2cb2cad9e3785b6eafb4960c864eacd1226a1dd66cac2d119db2c904e9d5a6c0813326852dfb974770efdb7bbb6db3b29dca0969399bfd2586dc9defb53a19100759673cb0f4810f7ac9f44823b498cc9fed60e0ac6f919612ec12ee08ec90f231903914bdf01b32385cb2cef1c4b3e041ddd1793e47bc06cb6c1b3324818cb72c730684f6832a69d0bce303e88f829ec7c42f6436db2ef2ef2b6dfcfbf25b6db65b65965e19785e13ad85c9aa12cfa6326d827d64af464ee4cbbb437a96a0584b47366e72eb0d93246c65d36e16bf51d7d4f7c9782f14ea6d2dc616bd437af3a9227f203d91e1d5ab8ceadd380da4aaf0022dc2ed0bb6c047358bdbf882b2c97bb6de059ca62de3893d78ebe171cf98367a3918749619009d94b6a177c2796fdd9f8211f94acbaf218d7648a429dcb3b269c1f784836f0f1cf6ab7f1edb6db6f0b6cb6db2db6cb2cb2cb2db6cbca06ac5bb27b624f7a5d8c657dc9fd857d96359eee99c0bb2c77c0b6ea8ad0ba96b2ddad2c917dddf8eb620f92e53b3cb6b095ea0413b9d1c81bdc1fd5f615ace8ea2c98bdd8661bfa90efb8026760608dc9d9436203b6dfc303ee3b0cea5969b3f76f70ca62ce52f72f5f863d3f03b2afc9834912d6d4eb662d0ddad8458618cc950a3c453eb158f6c318e2593d096d9779f7fc51b6db6f1b6db6f1b2db6cb6db2cb2cb2db6cbc2c41610cb21fef3354ddc510a83c3cfb976cbbbd416043539b796c85d47c428cb7d64e95bbc45dcacbb1857ce2d8ede41d406c27cba3670847bba7896200f70576003d9ed907bc919d30fd8dda4c622fa965d5ab3ba91a3b29041012a267b32c2527e2845d86f3f80380e0f91f854b80bcbc4bb0e4f6c2ec5b43190d9a274338067a8864ece0eb2d82e4d5cbb1f04d2d2db6db6db78db6de36d96d96d96d9782cc5b6713fb899cc6ccfd646f6385536f64cad76d1d38ed8bbb909cad992c1e06c191872d3a66a8d68b8966e36bec3b0c31f27d47ef2147bb2b0f06591edd87014f6ca6c809f737549e80c38870c3f4ea6aa011a45c720678427ea5ce70cf5b229a8dacd7a91b388c49b6b1cfb405dbc2d780b2e349fcf9c5b797cb7f0937b964a61ead488fe06b6b10c9ae9869dc27aec426f56c5767e31d5744a40c48c620be2fcf6db65b6db65e0f0359b2df7512e08889955960741fab5c8b2490d645ebb96eac3886f535b5234db0e036ecb5e5eaef426d4e49fd65bc1dceaebeb3207881e24a770ed9dc00d885b63204422f2c293ac7bbcbae30875f51d89f577ee4e8fa9072c16103119ce71b7d5d274ce584cba7dc89cb90b5d95365c1c4c7864e5a48f9fd717feef167f809ee48e5d417d9c59e0cc8e968818b6126ecc712c955e109e17a61c030a690db6db6dbcedb6db2db6ccdb662cbc1e400d632e33a4daab77a7acfadee8efb9643edacd04f652db6b6b6b96af3b6f24360713f060457eb98cb67b83ac2ffc5e577e1c70cd60c8692233206c190e8cb0b398c012870cc7a826b726e07188b27ee3d6eb220c2596a093b9bf49f5ddec11907828bbb397a9e0298f16db692dbf81f51f852dbf9763dba16b0e4f2445f531096095b56f197861eacb85a5cf030d40fcd78db6d9785b6d98c598c12fed77149f39f0c8dd609046aa0db19ed84dd91b6204981b3fb24c19161f20f36c8890597263313fc13f38dbe45d33819b1cd9eb212c392c0048db04d9211ef76d7d28b0ec0077749bd96c2d973bf776af65fba5e85d8b08690888a4d8e9bb08c60f11e8cb4620db65fa9f5c0b8136b6dbf9555ebf33f06b97e3b85bc688ba44cf1841ccb7436c049d3379db6db795b6d96d9662db6c2443db5f63dccc101316eb498950deacc2dbd4b6ba4ede9ec87432f36761c26bc3595b58e17922f4490cb586cae1b147c03bc2c974463cb41d5d9f6dd842d2c7eecf4927ac81e033b30bc63c36608d3643d618437ab6e879963dd84ffd47b461bdda404c6bdbd84ec987503a6f7616ed8cd9a7b2eee8bbb0753a5df2cb2f196596449f80f5660eaf7f99e5632e9c01f184e8b138cd93933f12c7ee458cbe5b2dbc2cb2cb2cb2db6c6b6382dc309151590d62ca699db5818417a36c458a675677d87307849e06031c7e39c075658e58dea7e26f67c8159a074c85d3ecfd58fac7072ec4c2dfd41a6109b7644eb3a214875b630edd9610ba1923a94464bd0835a0dd988083a9609208a6ed8585d961bb20c385f72edba174707f9c3cc58e5eacb3f39ec1d4debe23610da419d43938d9c2f5f1d50c04e378db65b65b6d965965965b1277b1f854d74163476dfbac3478196902ecce3d711bc70b6b0cc381b5e32265e16702a909a09c6427765a9431510e57dd2648c00f6072fbeaeb6166c0983dc639c787d2c1195d858a5eda5a0430de81b6080ee4132cc336ff00dd98f67a320f21cb3bab17d328329747037497e6cfcc084197abd4f0fc8fc07b768dea0659cac6781136a578d49e036c821d3931b6db6db65b6db662db2cb616944c9a89e64cf11761dcd315919ded889f27163b6612b66963118c61767e01313c92259c28726a763188702253b348f2065bd72a0cd90bdcfe964d863b5b1c76ce18190e1b925ddba32c2d0ce368d997a9d3ecb269002eb86d058f73da597816597e0c59659270f5f335c3df2fe77d4f1bd7c779d91b637ab2725d5e0ead91eb81971b6db65b785b65b6497ed4fee9dbdb06c46c6cbae2f7b3def7ac698b65353d8389d4090673c74426c33eed6f78db0938de3660fa6c9cc5ba409f78532c7c22a86766de10b1c56ff32313bde60b3bb78291840f50a6939b4367e64bae0cf91ed9d196502dd16d3a38170712e059793e3933bd459c10467296f27fc13f8333dbe1bf0df87d5b6f1b2e4c63537dd47aee4e966c19b2e49a765e8b325eccb61c237c219ebca8b761494f0db2bc6fcc9617c110ce4638019ab6f232e2c7c2f341171b3c47a93c0700dc61bbf5b39a06cf975c868b6d020a43660937376492119e0b36d244d5b7e070472f07d8f928cba5ef97f3fb934e0f387e277f95b6db6cf0242031cc13a26fb2dea25ad61d965d1ac3788ab6da5977d42bdbaf8c4e0ceac39c91e70b2cf8e599f32326367267a24c93e0b81d8a7206ee82431c538f8cb8f3675e06824d9d9e2c2d8e18038037d8522bed392de1bc1bf33e67df0f0723e4a7bfe20e32f47027e1b6fe76cb2cc00f66cac42036742bb18dd4e36b6158d77f6017b2b32df0b61d2596fed269d3020fab38d2625c6b3d91e72cb2ce72cf9246759e5b86ed36e7c09734e3c2ecf5f60421bd4a67022b621db8189ad3acc26c32dd198f5f7995b2b666fcc39cf83d4f0f05bc5f0f5fe3dd1c667c07f836d9661060d01b2859a459e97752790fb4188a7ac2384f4db4d823d886cc5aefb175292f39c1a830edb0cccb2c9b7e259f8eb3c85f54dec9ce44be32c05b25ea7e2374876a4b2a70d61e0519cb6eb2398663652cb2dbc9c67c31b19e6fe6a3193dbfe3ee72f2b93f2ecb389d6b290102141abdb38088b0f79df6ac5dce4c18bbb3b7591dc91b9cfdd84f09f1d25956ad5b6d6df86fc1f86dbcaee64c283c218a7c4f8881483238bb4b2f0310c4d66c4691ad00e2486d965964bf020b380b20b38493932c9f81c17fc9eaf5c6693c13f909cac80dd8a720088e2580b9013c44e5a5eac6aa6d65d4e4f6ecd8fdc1fb4e6f09fde007cb7e0139bf1ce0e19f30e4bc6c7d25b712fcd21c53913881c3781313498b3c13c5e26ba65b6596597920b22cb2c8b3e0bc1f6fb9ff005b9ef83c9e09f993f0de4d4806cd065457536e310bdd9f2273d8164b05edbf4d894188e572fc1e0205f6c3ab5c1e73e1930ecd9f80959cba1b6e292631c11c25ac538050f21f0e66b95f806dbc172db496d9e7220b2c82cb2cf83632539c3c84fe3c7f21ef039313f9dd4dc8cdf4f6cafb8f4b326431800ed975cd8071e1625ea5b632d257e19644e5b0db6b6c295e73e01dcfc33e07c563c640ca3c945c6c3c0f2c9e421c6709c218a4cd8b4b12db6962458e3896d965e08820b2c82cb2ce599010db0e1e4fcbbf91ecf07c0fe756a620b0356319b6f779f61335613cba16acef81eac9b6db6db6d96df96dbf1573e03c14ce372df8edb6db10720b190191eee582f1b294324c63c0b108709f0b2e6cfc799b6db6dbc8590410590416729c6d816ec4633fec3b5c0fc0f9f33e26729792435664f644e3b69bc5a4be2ff8f6de4f9ecfe05622727511d16bb0c781943c24d7b5967191c1f2db6db6dfc01070108221039fae565d884b6db6dbceff00a5e89fce0bd3fc48f46c99938b1c5a93f919f2df8e7cc2d2de33f2e09679b675610e0650f0249ad5167c078db6db6db6db6d87e19659148421032cf9320200c25dff0082b04782ff000e5941f6c648befc2b7b24c7f977e6f27e61c4e10cf1f4f125c0a20e0d631fcc2c82062659c01104167705d5d72dd2c84917fe10f776c781c667fc08dafaf029946c2709f3f369fe5de078c9fc0b2340db0fc14e49445921227891312cf96591084210991084083a8e73d999738311996bff0010efe07fc27a965e36db7f06f2fc5fcfb3f819fc0831cc230c5c939ca38426318c78324b2c820880b20820899610701c1c6bc2b3a4adfd24257fe2bf4862ff008d495bc2fe6cb3fc7967cf7f12c60c2e938739de10941039ac498c63ce21c8210e01644cb2060ea0b18e83bc3efb00d9fdf06fff001b031eff00c6cf0ffd67e5413bf86c85843fb81bf56268ef2b33cfbe1ab51320822c8e42cb5b5c3830e7dd657fe39760fc1fcecbf07f3a7c3794cfc87f9352f76fc08527380baee0bf718cf0270c92ce338cb181b51c03665b6c2f2c4b23de1565ff0094f517478fa9fcecff0080b3e09f1df8675f323fca7b0987b339f4fc8787fbcffb8eb1277658dab76f972c9d2eeceac6eeeecd92e900f789dfbb4977fe63c7e027e33e1b6fc32ce33e67c33af867e0c5fc03f19c67e03d980dba13a1bbf318c5845fb8f1dc0fdc7f70ef8c288b876322306d9231b7769963f723f71e7b7f597f72bf76bfe70e30018b21f8cf86addddc71bfe90d65d5f33e5f5f8364f9e5e02d9c879a4c9fe11b51459a58c9de44059b0b653c1348e24fa94b5ff4dee2fbe1b2cfca123f453f78fd152f23e9704b592bf4c361bce08ede9a73a93b720fef913710bf58770331898217834fef21f7bdb7266fc1d8ddba297ad776563c4e9b8d6348fde17ed767a91355756eafe2dfcb837cecd5965964967c49812df3a61a5f71af3965967e1db56addbb76edfeed4bff005dc7833c659f809e3fffd9	image/jpeg	2026-04-16 09:42:04.384842
35	3548075	Eli	Mamani	Quispe	1976-12-18	Femenino	Divorciada 	Estudiante		Chancadora	73319186	\N	\N	2026-04-21 15:02:22.60031
34	7358858	Mishel Nataly	Mamani	Santos	2004-09-10	Femenino	Soltera	Estudiante 	Oruro 		72318546	\N	\N	2026-04-16 12:46:55.313752
\.


--
-- TOC entry 5029 (class 0 OID 16461)
-- Dependencies: 226
-- Data for Name: pacientes_dietas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pacientes_dietas (id, paciente_id, dieta_id, fecha_asignacion) FROM stdin;
2	33	7	2026-05-15 08:40:55.221721
8	33	13	2026-05-24 19:03:34.421651
9	33	14	2026-05-24 19:25:36.907189
\.


--
-- TOC entry 5032 (class 0 OID 16470)
-- Dependencies: 229
-- Data for Name: tiempos_alimentacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tiempos_alimentacion (id, tipo, hora, descripcion, fecha_creacion) FROM stdin;
18	Desayuno	08:00:00	pan y café	2026-05-13 19:58:16.565215
19	Desayuno	08:00:00	Café con pan	2026-05-16 13:24:40.771794
21	Cena	20:00:00	Api y pastel	2026-05-16 13:28:52.74894
23	Desayuno	08:00:00	Cafe con empanada	2026-05-24 19:06:38.951526
20	Segundo	12:00:00	Pollo con arroz	2026-05-16 13:26:37.510705
24	Segundo	12:00:00	Fideo y pollo	2026-05-24 19:10:45.423812
25	Cena	19:00:00	charque con papa	2026-05-24 19:12:12.198987
26	Desayuno	08:00:00	Cafe con pan	2026-05-24 19:26:12.98453
27	Segundo	12:00:00	pollo con arroz	2026-05-24 19:27:39.048102
28	Cena	20:00:00	Cafe con pan	2026-05-24 19:29:01.736268
\.


--
-- TOC entry 5033 (class 0 OID 16480)
-- Dependencies: 230
-- Data for Name: tiempos_alimentacion_alimentos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tiempos_alimentacion_alimentos (id, tiempo_alimentacion_id, alimento_id, cantidad_g, fecha_asignacion) FROM stdin;
5	18	863	100.00	2026-05-13 19:58:37.404726
6	18	872	10.00	2026-05-13 19:58:51.490376
7	19	861	100.00	2026-05-16 13:25:17.237308
8	19	872	15.00	2026-05-16 13:25:51.01752
9	20	547	300.00	2026-05-16 13:27:20.581167
10	20	5	300.00	2026-05-16 13:27:49.744092
11	21	916	50.00	2026-05-16 13:29:30.452377
12	21	927	100.00	2026-05-16 13:30:17.659319
13	23	872	15.00	2026-05-24 19:07:07.506047
14	23	921	100.00	2026-05-24 19:07:35.751
15	24	45	300.00	2026-05-24 19:11:12.216686
18	25	979	500.00	2026-05-24 19:14:49.352718
19	24	547	300.00	2026-05-24 19:19:44.977066
20	26	872	15.00	2026-05-24 19:26:21.805652
21	26	861	100.00	2026-05-24 19:26:42.669864
22	27	5	300.00	2026-05-24 19:28:12.964889
23	27	547	200.00	2026-05-24 19:28:33.687899
25	28	861	100.00	2026-05-28 18:03:32.269036
26	28	872	150.00	2026-05-28 18:04:38.648745
28	26	992	100.00	2026-06-02 11:36:21.396962
\.


--
-- TOC entry 5036 (class 0 OID 16491)
-- Dependencies: 233
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (id, nombre, apellido_paterno, apellido_materno, username, password_hash, rol, created_at) FROM stdin;
39	sonia	aguayo		sonia	$2b$10$/FC6ELYuAkUSsyUweRhfEOHNbDwreDDX3RVc76Mu5VWsRCViBILBu	usuario	2026-04-16 09:38:40.47012
2	hugo	veizaga	taquichiri	admin	$2b$10$nji/HHwFI1xnpzuz5f8F8OZ/a6wYwVVnxD9RqoeFj6mgGZKzHksxq	admin	2026-03-04 09:58:26.005547
40	Mishel	Mamani		mishel	$2b$10$YQlMTNYLoZOo2WzhZIyvf.3V/80bV1NxCDkLGIBuuFCV5hugOJSoa	usuario	2026-04-16 12:44:14.865571
\.


--
-- TOC entry 5038 (class 0 OID 16507)
-- Dependencies: 235
-- Data for Name: usuarios_pacientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios_pacientes (id, usuario_id, paciente_id, fecha_asignacion) FROM stdin;
25	39	33	2026-04-16 09:42:04.39162
26	40	34	2026-04-16 12:46:55.550287
27	40	35	2026-04-21 15:02:22.918131
\.


--
-- TOC entry 5054 (class 0 OID 0)
-- Dependencies: 220
-- Name: alimentos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.alimentos_id_seq', 1040, true);


--
-- TOC entry 5055 (class 0 OID 0)
-- Dependencies: 222
-- Name: dietas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dietas_id_seq', 14, true);


--
-- TOC entry 5056 (class 0 OID 0)
-- Dependencies: 224
-- Name: dietas_tiempos_alimentacion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dietas_tiempos_alimentacion_id_seq', 11, true);


--
-- TOC entry 5057 (class 0 OID 0)
-- Dependencies: 227
-- Name: pacientes_dietas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pacientes_dietas_id_seq', 9, true);


--
-- TOC entry 5058 (class 0 OID 0)
-- Dependencies: 228
-- Name: pacientes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pacientes_id_seq', 35, true);


--
-- TOC entry 5059 (class 0 OID 0)
-- Dependencies: 231
-- Name: tiempos_alimentacion_alimentos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tiempos_alimentacion_alimentos_id_seq', 28, true);


--
-- TOC entry 5060 (class 0 OID 0)
-- Dependencies: 232
-- Name: tiempos_alimentacion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tiempos_alimentacion_id_seq', 28, true);


--
-- TOC entry 5061 (class 0 OID 0)
-- Dependencies: 234
-- Name: usuarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_id_seq', 42, true);


--
-- TOC entry 5062 (class 0 OID 0)
-- Dependencies: 236
-- Name: usuarios_pacientes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_pacientes_id_seq', 27, true);


--
-- TOC entry 4836 (class 2606 OID 16526)
-- Name: alimentos alimentos_nombre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alimentos
    ADD CONSTRAINT alimentos_nombre_key UNIQUE (nombre);


--
-- TOC entry 4838 (class 2606 OID 16528)
-- Name: alimentos alimentos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alimentos
    ADD CONSTRAINT alimentos_pkey PRIMARY KEY (id);


--
-- TOC entry 4840 (class 2606 OID 16530)
-- Name: dietas dietas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dietas
    ADD CONSTRAINT dietas_pkey PRIMARY KEY (id);


--
-- TOC entry 4842 (class 2606 OID 16532)
-- Name: dietas_tiempos_alimentacion dietas_tiempos_alimentacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dietas_tiempos_alimentacion
    ADD CONSTRAINT dietas_tiempos_alimentacion_pkey PRIMARY KEY (id);


--
-- TOC entry 4850 (class 2606 OID 16534)
-- Name: pacientes_dietas pacientes_dietas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes_dietas
    ADD CONSTRAINT pacientes_dietas_pkey PRIMARY KEY (id);


--
-- TOC entry 4846 (class 2606 OID 16536)
-- Name: pacientes pacientes_numero_carnet_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_numero_carnet_key UNIQUE (numero_carnet);


--
-- TOC entry 4848 (class 2606 OID 16538)
-- Name: pacientes pacientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_pkey PRIMARY KEY (id);


--
-- TOC entry 4856 (class 2606 OID 16540)
-- Name: tiempos_alimentacion_alimentos tiempos_alimentacion_alimentos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_alimentacion_alimentos
    ADD CONSTRAINT tiempos_alimentacion_alimentos_pkey PRIMARY KEY (id);


--
-- TOC entry 4854 (class 2606 OID 16542)
-- Name: tiempos_alimentacion tiempos_alimentacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_alimentacion
    ADD CONSTRAINT tiempos_alimentacion_pkey PRIMARY KEY (id);


--
-- TOC entry 4844 (class 2606 OID 16544)
-- Name: dietas_tiempos_alimentacion unico_dieta_tiempo; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dietas_tiempos_alimentacion
    ADD CONSTRAINT unico_dieta_tiempo UNIQUE (dieta_id, tiempo_alimentacion_id);


--
-- TOC entry 4852 (class 2606 OID 16546)
-- Name: pacientes_dietas unico_paciente_dieta; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes_dietas
    ADD CONSTRAINT unico_paciente_dieta UNIQUE (paciente_id, dieta_id);


--
-- TOC entry 4858 (class 2606 OID 16548)
-- Name: tiempos_alimentacion_alimentos unico_tiempo_alimento; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_alimentacion_alimentos
    ADD CONSTRAINT unico_tiempo_alimento UNIQUE (tiempo_alimentacion_id, alimento_id);


--
-- TOC entry 4864 (class 2606 OID 16550)
-- Name: usuarios_pacientes uq_usuario_paciente; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios_pacientes
    ADD CONSTRAINT uq_usuario_paciente UNIQUE (usuario_id, paciente_id);


--
-- TOC entry 4866 (class 2606 OID 16552)
-- Name: usuarios_pacientes usuarios_pacientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios_pacientes
    ADD CONSTRAINT usuarios_pacientes_pkey PRIMARY KEY (id);


--
-- TOC entry 4860 (class 2606 OID 16554)
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- TOC entry 4862 (class 2606 OID 16556)
-- Name: usuarios usuarios_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_username_key UNIQUE (username);


--
-- TOC entry 4871 (class 2606 OID 16557)
-- Name: tiempos_alimentacion_alimentos fk_alimento; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_alimentacion_alimentos
    ADD CONSTRAINT fk_alimento FOREIGN KEY (alimento_id) REFERENCES public.alimentos(id) ON DELETE CASCADE;


--
-- TOC entry 4867 (class 2606 OID 16567)
-- Name: dietas_tiempos_alimentacion fk_dieta; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dietas_tiempos_alimentacion
    ADD CONSTRAINT fk_dieta FOREIGN KEY (dieta_id) REFERENCES public.dietas(id) ON DELETE CASCADE;


--
-- TOC entry 4869 (class 2606 OID 16562)
-- Name: pacientes_dietas fk_dieta; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes_dietas
    ADD CONSTRAINT fk_dieta FOREIGN KEY (dieta_id) REFERENCES public.dietas(id) ON DELETE CASCADE;


--
-- TOC entry 4870 (class 2606 OID 16577)
-- Name: pacientes_dietas fk_paciente; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes_dietas
    ADD CONSTRAINT fk_paciente FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id) ON DELETE CASCADE;


--
-- TOC entry 4873 (class 2606 OID 16572)
-- Name: usuarios_pacientes fk_paciente; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios_pacientes
    ADD CONSTRAINT fk_paciente FOREIGN KEY (paciente_id) REFERENCES public.pacientes(id) ON DELETE CASCADE;


--
-- TOC entry 4868 (class 2606 OID 16587)
-- Name: dietas_tiempos_alimentacion fk_tiempo_alimentacion; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dietas_tiempos_alimentacion
    ADD CONSTRAINT fk_tiempo_alimentacion FOREIGN KEY (tiempo_alimentacion_id) REFERENCES public.tiempos_alimentacion(id) ON DELETE CASCADE;


--
-- TOC entry 4872 (class 2606 OID 16582)
-- Name: tiempos_alimentacion_alimentos fk_tiempo_alimentacion; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_alimentacion_alimentos
    ADD CONSTRAINT fk_tiempo_alimentacion FOREIGN KEY (tiempo_alimentacion_id) REFERENCES public.tiempos_alimentacion(id) ON DELETE CASCADE;


--
-- TOC entry 4874 (class 2606 OID 16592)
-- Name: usuarios_pacientes fk_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios_pacientes
    ADD CONSTRAINT fk_usuario FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


-- Completed on 2026-06-16 17:44:27

--
-- PostgreSQL database dump complete
--

\unrestrict hDX2XIvx3yCtGbhIPa92zbIKkqPblTnOrOX9vHo1dlf4fwwpV3jkemWyuKeNaQu


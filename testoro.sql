--
-- PostgreSQL database dump
--

\restrict Qyya4dUKc42Q3814Mw1RpIEfL3e6ToPfKqYsvgnDAPUbLu6lxTTjXh1CjkMZRMr

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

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
-- Name: dept; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dept (
    id bigint NOT NULL,
    depno integer NOT NULL,
    name character varying(255)
);


ALTER TABLE public.dept OWNER TO postgres;

--
-- Name: dept_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dept_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dept_id_seq OWNER TO postgres;

--
-- Name: dept_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dept_id_seq OWNED BY public.dept.id;


--
-- Name: emp; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.emp (
    id bigint NOT NULL,
    emp_name character varying(255),
    emp_salary integer NOT NULL
);


ALTER TABLE public.emp OWNER TO postgres;

--
-- Name: emp_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.emp_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.emp_id_seq OWNER TO postgres;

--
-- Name: emp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.emp_id_seq OWNED BY public.emp.id;


--
-- Name: empprofilo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.empprofilo (
    id bigint NOT NULL,
    profile_name character varying(255),
    profnum integer NOT NULL
);


ALTER TABLE public.empprofilo OWNER TO postgres;

--
-- Name: empprofilo_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.empprofilo_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.empprofilo_id_seq OWNER TO postgres;

--
-- Name: empprofilo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.empprofilo_id_seq OWNED BY public.empprofilo.id;


--
-- Name: empskillo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.empskillo (
    id bigint NOT NULL,
    emp_skill_name character varying(255),
    skill_level integer NOT NULL
);


ALTER TABLE public.empskillo OWNER TO postgres;

--
-- Name: empskillo_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.empskillo_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.empskillo_id_seq OWNER TO postgres;

--
-- Name: empskillo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.empskillo_id_seq OWNED BY public.empskillo.id;


--
-- Name: por; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.por (
    id bigint NOT NULL,
    name2 character varying(50) NOT NULL,
    salary integer NOT NULL
);


ALTER TABLE public.por OWNER TO postgres;

--
-- Name: por_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.por_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.por_id_seq OWNER TO postgres;

--
-- Name: por_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.por_id_seq OWNED BY public.por.id;


--
-- Name: skillo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.skillo (
    id bigint NOT NULL,
    skill_name character varying(255)
);


ALTER TABLE public.skillo OWNER TO postgres;

--
-- Name: skillo_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.skillo_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.skillo_id_seq OWNER TO postgres;

--
-- Name: skillo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.skillo_id_seq OWNED BY public.skillo.id;


--
-- Name: dept id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dept ALTER COLUMN id SET DEFAULT nextval('public.dept_id_seq'::regclass);


--
-- Name: emp id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emp ALTER COLUMN id SET DEFAULT nextval('public.emp_id_seq'::regclass);


--
-- Name: empprofilo id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empprofilo ALTER COLUMN id SET DEFAULT nextval('public.empprofilo_id_seq'::regclass);


--
-- Name: empskillo id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empskillo ALTER COLUMN id SET DEFAULT nextval('public.empskillo_id_seq'::regclass);


--
-- Name: por id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.por ALTER COLUMN id SET DEFAULT nextval('public.por_id_seq'::regclass);


--
-- Name: skillo id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skillo ALTER COLUMN id SET DEFAULT nextval('public.skillo_id_seq'::regclass);


--
-- Data for Name: dept; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dept (id, depno, name) FROM stdin;
1	6	Human resources
2	6	Human resources
3	6	Human resources
4	1	 Information Technology
5	2	Finance
6	3	Marketing
7	4	Sales
8	5	Call Center
9	6	Human resources
10	1	 Information Technology
11	2	Finance
12	3	Marketing
13	4	Sales
14	5	Call Center
15	6	Human resources
16	1	 Information Technology
17	2	Finance
18	3	Marketing
19	4	Sales
20	5	Call Center
\.


--
-- Data for Name: emp; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.emp (id, emp_name, emp_salary) FROM stdin;
1	omar	5000
2	omar	5000
3	Omar Magdy	5000
4	Ahmed Mohamed 	6000
5	Ali Ahmed 	10000
6	Sara Hassan 	10000
7	Mona Ibrahim	12000
8	Omar Magdy	5000
9	Ahmed Mohamed 	6000
10	Ali Ahmed 	10000
11	Sara Hassan 	10000
12	Mona Ibrahim	12000
13	Omar Magdy	5000
14	Ahmed Mohamed 	6000
15	Ali Ahmed 	10000
16	Sara Hassan 	10000
17	Mona Ibrahim	12000
\.


--
-- Data for Name: empprofilo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.empprofilo (id, profile_name, profnum) FROM stdin;
1	omarkaramallah	2
2	omarkaramallah	2
3	omarkaramallah	2
4	ahmed_mo	2
5	lol	2
6	sara_hssona	2
7	mona_ibo	2
8	omarkaramallah	2
9	ahmed_mo	2
10	lol	2
11	sara_hssona	2
12	mona_ibo	2
13	omarkaramallah	2
14	ahmed_mo	1
15	lol	3
16	sara_hssona	4
17	mona_ibo	5
\.


--
-- Data for Name: empskillo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.empskillo (id, emp_skill_name, skill_level) FROM stdin;
1	fast writing	5
2	fast writing	5
3	git hub	5
4	fast writing	1
5	java programming	2
6	Data analysis	3
7	sql	4
8	git hub	5
9	fast writing	1
10	java programming	2
11	Data analysis	3
12	sql	4
13	git hub	5
14	fast writing	1
15	java programming	2
16	Data analysis	3
17	sql	4
\.


--
-- Data for Name: por; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.por (id, name2, salary) FROM stdin;
\.


--
-- Data for Name: skillo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.skillo (id, skill_name) FROM stdin;
1	fast writing
2	git hub
3	java programming
4	Data analysis
5	Spring boot
6	sql
7	time management
8	communication skill
9	problem solving
10	fast writing
11	git hub
12	java programming
13	Data analysis
14	Spring boot
15	sql
16	time management
17	communication skill
18	problem solving
\.


--
-- Name: dept_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dept_id_seq', 20, true);


--
-- Name: emp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.emp_id_seq', 17, true);


--
-- Name: empprofilo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.empprofilo_id_seq', 17, true);


--
-- Name: empskillo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.empskillo_id_seq', 17, true);


--
-- Name: por_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.por_id_seq', 1, false);


--
-- Name: skillo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.skillo_id_seq', 18, true);


--
-- Name: dept dept_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dept
    ADD CONSTRAINT dept_pkey PRIMARY KEY (id);


--
-- Name: emp emp_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emp
    ADD CONSTRAINT emp_pkey PRIMARY KEY (id);


--
-- Name: empprofilo empprofilo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empprofilo
    ADD CONSTRAINT empprofilo_pkey PRIMARY KEY (id);


--
-- Name: empskillo empskillo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empskillo
    ADD CONSTRAINT empskillo_pkey PRIMARY KEY (id);


--
-- Name: por por_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.por
    ADD CONSTRAINT por_pkey PRIMARY KEY (id);


--
-- Name: skillo skillo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skillo
    ADD CONSTRAINT skillo_pkey PRIMARY KEY (id);


--
-- Name: por uk_o0rlmgf67i4gx5wnh2em9lo8j; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.por
    ADD CONSTRAINT uk_o0rlmgf67i4gx5wnh2em9lo8j UNIQUE (name2);


--
-- PostgreSQL database dump complete
--

\unrestrict Qyya4dUKc42Q3814Mw1RpIEfL3e6ToPfKqYsvgnDAPUbLu6lxTTjXh1CjkMZRMr


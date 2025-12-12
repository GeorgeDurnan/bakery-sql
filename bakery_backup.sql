--
-- PostgreSQL database dump
--

\restrict r5bziRDac6omEGQsaY4FwpB4wIuUgzQUezlUgxBmQ90jhCtbx9O4pEcw7yspown

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2025-12-12 13:48:28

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
-- TOC entry 222 (class 1259 OID 17152)
-- Name: cake; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cake (
    id integer NOT NULL,
    name character varying(30),
    description text,
    cook_time_minutes integer,
    refrigeration boolean,
    allergens text
);


ALTER TABLE public.cake OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17151)
-- Name: cake_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cake_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cake_id_seq OWNER TO postgres;

--
-- TOC entry 5116 (class 0 OID 0)
-- Dependencies: 221
-- Name: cake_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cake_id_seq OWNED BY public.cake.id;


--
-- TOC entry 237 (class 1259 OID 17273)
-- Name: cake_ingredient; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cake_ingredient (
    cake_id integer NOT NULL,
    ingredient_id integer NOT NULL,
    quantity integer
);


ALTER TABLE public.cake_ingredient OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 17144)
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    id integer NOT NULL,
    name character varying(50),
    email character varying(50),
    birthday date,
    phone character varying(10)
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17143)
-- Name: customer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customer_id_seq OWNER TO postgres;

--
-- TOC entry 5117 (class 0 OID 0)
-- Dependencies: 219
-- Name: customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customer_id_seq OWNED BY public.customer.id;


--
-- TOC entry 224 (class 1259 OID 17162)
-- Name: employee; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employee (
    id integer NOT NULL,
    name character varying(30),
    title character varying(20),
    salary integer,
    year_started integer,
    phone character varying(10)
);


ALTER TABLE public.employee OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17161)
-- Name: employee_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.employee_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.employee_id_seq OWNER TO postgres;

--
-- TOC entry 5118 (class 0 OID 0)
-- Dependencies: 223
-- Name: employee_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.employee_id_seq OWNED BY public.employee.id;


--
-- TOC entry 233 (class 1259 OID 17217)
-- Name: event_employee; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.event_employee (
    event_id integer NOT NULL,
    employee_id integer NOT NULL,
    role text
);


ALTER TABLE public.event_employee OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 17170)
-- Name: events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.events (
    id integer NOT NULL,
    name character varying(50),
    description text,
    address character varying(100),
    attendants integer,
    phone character varying(10)
);


ALTER TABLE public.events OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17169)
-- Name: events_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.events_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.events_id_seq OWNER TO postgres;

--
-- TOC entry 5119 (class 0 OID 0)
-- Dependencies: 225
-- Name: events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.events_id_seq OWNED BY public.events.id;


--
-- TOC entry 230 (class 1259 OID 17188)
-- Name: ingredient; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ingredient (
    id integer NOT NULL,
    name character varying(50),
    supplier_id integer,
    allergin text
);


ALTER TABLE public.ingredient OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17187)
-- Name: ingredient_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ingredient_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ingredient_id_seq OWNER TO postgres;

--
-- TOC entry 5120 (class 0 OID 0)
-- Dependencies: 229
-- Name: ingredient_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ingredient_id_seq OWNED BY public.ingredient.id;


--
-- TOC entry 236 (class 1259 OID 17256)
-- Name: inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory (
    id integer NOT NULL,
    ingredient_id integer,
    supplier_id integer,
    stock integer,
    expiry date,
    next_delivery date
);


ALTER TABLE public.inventory OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 17255)
-- Name: inventory_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inventory_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inventory_id_seq OWNER TO postgres;

--
-- TOC entry 5121 (class 0 OID 0)
-- Dependencies: 235
-- Name: inventory_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inventory_id_seq OWNED BY public.inventory.id;


--
-- TOC entry 234 (class 1259 OID 17236)
-- Name: order_item; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_item (
    order_id integer NOT NULL,
    cake_id integer NOT NULL,
    quantity integer,
    allergin text
);


ALTER TABLE public.order_item OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 17203)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    customer_id integer,
    address character varying(100),
    delivery_date date,
    order_status boolean DEFAULT false,
    payment_status boolean DEFAULT false
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17202)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO postgres;

--
-- TOC entry 5122 (class 0 OID 0)
-- Dependencies: 231
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 228 (class 1259 OID 17180)
-- Name: supplier; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.supplier (
    id integer NOT NULL,
    name character varying(50),
    phone character varying(10),
    address character varying(100),
    email character varying(30)
);


ALTER TABLE public.supplier OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17179)
-- Name: supplier_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.supplier_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.supplier_id_seq OWNER TO postgres;

--
-- TOC entry 5123 (class 0 OID 0)
-- Dependencies: 227
-- Name: supplier_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.supplier_id_seq OWNED BY public.supplier.id;


--
-- TOC entry 4904 (class 2604 OID 17155)
-- Name: cake id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cake ALTER COLUMN id SET DEFAULT nextval('public.cake_id_seq'::regclass);


--
-- TOC entry 4903 (class 2604 OID 17147)
-- Name: customer id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer ALTER COLUMN id SET DEFAULT nextval('public.customer_id_seq'::regclass);


--
-- TOC entry 4905 (class 2604 OID 17165)
-- Name: employee id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employee ALTER COLUMN id SET DEFAULT nextval('public.employee_id_seq'::regclass);


--
-- TOC entry 4906 (class 2604 OID 17173)
-- Name: events id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events ALTER COLUMN id SET DEFAULT nextval('public.events_id_seq'::regclass);


--
-- TOC entry 4908 (class 2604 OID 17191)
-- Name: ingredient id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredient ALTER COLUMN id SET DEFAULT nextval('public.ingredient_id_seq'::regclass);


--
-- TOC entry 4912 (class 2604 OID 17259)
-- Name: inventory id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory ALTER COLUMN id SET DEFAULT nextval('public.inventory_id_seq'::regclass);


--
-- TOC entry 4909 (class 2604 OID 17206)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 4907 (class 2604 OID 17183)
-- Name: supplier id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supplier ALTER COLUMN id SET DEFAULT nextval('public.supplier_id_seq'::regclass);


--
-- TOC entry 5095 (class 0 OID 17152)
-- Dependencies: 222
-- Data for Name: cake; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cake (id, name, description, cook_time_minutes, refrigeration, allergens) FROM stdin;
29	Persian Love Cake	A soft, fragrant Persian-inspired cake with rosewater and cardamom	60	f	nuts, eggs
30	Chocolate Fudge Delight	Rich chocolate cake with fudge layers	50	t	milk, eggs, gluten
31	Classic Victoria Sponge	Traditional British sponge with cream and jam	45	t	milk, eggs, gluten
32	Saffron Almond Cake	Moist almond cake flavored with saffron	70	f	nuts, eggs
\.


--
-- TOC entry 5110 (class 0 OID 17273)
-- Dependencies: 237
-- Data for Name: cake_ingredient; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cake_ingredient (cake_id, ingredient_id, quantity) FROM stdin;
\.


--
-- TOC entry 5093 (class 0 OID 17144)
-- Dependencies: 220
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (id, name, email, birthday, phone) FROM stdin;
\.


--
-- TOC entry 5097 (class 0 OID 17162)
-- Dependencies: 224
-- Data for Name: employee; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employee (id, name, title, salary, year_started, phone) FROM stdin;
25	Parmida	Baker	25000	2021	1612345678
26	George	Cashier	20000	2022	1612345679
27	Ryan	Delivery	22000	2023	1612345680
28	Elham	Manager	30000	2020	1612345681
45	Ehsan	Owner	0	2018	1611000001
46	Alireza	Owner	0	2018	1611000002
47	Romina	Owner	0	2018	1611000003
48	Pantea	Owner	0	2018	1611000004
\.


--
-- TOC entry 5106 (class 0 OID 17217)
-- Dependencies: 233
-- Data for Name: event_employee; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.event_employee (event_id, employee_id, role) FROM stdin;
\.


--
-- TOC entry 5099 (class 0 OID 17170)
-- Dependencies: 226
-- Data for Name: events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.events (id, name, description, address, attendants, phone) FROM stdin;
\.


--
-- TOC entry 5103 (class 0 OID 17188)
-- Dependencies: 230
-- Data for Name: ingredient; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ingredient (id, name, supplier_id, allergin) FROM stdin;
21	Flour	10	gluten
22	Milk	12	milk
23	Sugar	11	\N
24	Almonds	11	nuts
25	Eggs	12	eggs
\.


--
-- TOC entry 5109 (class 0 OID 17256)
-- Dependencies: 236
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory (id, ingredient_id, supplier_id, stock, expiry, next_delivery) FROM stdin;
21	21	10	100	2025-01-01	2024-12-15
22	22	12	50	2024-11-20	2024-12-10
23	23	11	200	2025-06-01	2025-01-10
24	24	11	30	2024-12-31	2025-01-05
25	25	12	60	2025-02-15	2024-12-20
\.


--
-- TOC entry 5107 (class 0 OID 17236)
-- Dependencies: 234
-- Data for Name: order_item; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_item (order_id, cake_id, quantity, allergin) FROM stdin;
\.


--
-- TOC entry 5105 (class 0 OID 17203)
-- Dependencies: 232
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (id, customer_id, address, delivery_date, order_status, payment_status) FROM stdin;
\.


--
-- TOC entry 5101 (class 0 OID 17180)
-- Dependencies: 228
-- Data for Name: supplier; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.supplier (id, name, phone, address, email) FROM stdin;
10	Manchester Flour Co.	1611234567	12 Baker Street, Manchester, UK	contact@manchesterflour.co.uk
11	Northern Dairy Ltd	1611234568	45 Milk Lane, Manchester, UK	sales@northerndairy.co.uk
12	Sugar & Spice UK	1611234569	78 Sweet Ave, Manchester, UK	info@sugarandspice.co.uk
\.


--
-- TOC entry 5124 (class 0 OID 0)
-- Dependencies: 221
-- Name: cake_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cake_id_seq', 32, true);


--
-- TOC entry 5125 (class 0 OID 0)
-- Dependencies: 219
-- Name: customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customer_id_seq', 1, false);


--
-- TOC entry 5126 (class 0 OID 0)
-- Dependencies: 223
-- Name: employee_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_id_seq', 48, true);


--
-- TOC entry 5127 (class 0 OID 0)
-- Dependencies: 225
-- Name: events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.events_id_seq', 1, false);


--
-- TOC entry 5128 (class 0 OID 0)
-- Dependencies: 229
-- Name: ingredient_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ingredient_id_seq', 25, true);


--
-- TOC entry 5129 (class 0 OID 0)
-- Dependencies: 235
-- Name: inventory_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inventory_id_seq', 25, true);


--
-- TOC entry 5130 (class 0 OID 0)
-- Dependencies: 231
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_seq', 1, false);


--
-- TOC entry 5131 (class 0 OID 0)
-- Dependencies: 227
-- Name: supplier_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.supplier_id_seq', 12, true);


--
-- TOC entry 4934 (class 2606 OID 17279)
-- Name: cake_ingredient cake_ingredient_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cake_ingredient
    ADD CONSTRAINT cake_ingredient_pkey PRIMARY KEY (cake_id, ingredient_id);


--
-- TOC entry 4916 (class 2606 OID 17160)
-- Name: cake cake_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cake
    ADD CONSTRAINT cake_pkey PRIMARY KEY (id);


--
-- TOC entry 4914 (class 2606 OID 17150)
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (id);


--
-- TOC entry 4918 (class 2606 OID 17168)
-- Name: employee employee_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employee
    ADD CONSTRAINT employee_pkey PRIMARY KEY (id);


--
-- TOC entry 4928 (class 2606 OID 17225)
-- Name: event_employee event_employee_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_employee
    ADD CONSTRAINT event_employee_pkey PRIMARY KEY (event_id, employee_id);


--
-- TOC entry 4920 (class 2606 OID 17178)
-- Name: events events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_pkey PRIMARY KEY (id);


--
-- TOC entry 4924 (class 2606 OID 17196)
-- Name: ingredient ingredient_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredient
    ADD CONSTRAINT ingredient_pkey PRIMARY KEY (id);


--
-- TOC entry 4932 (class 2606 OID 17262)
-- Name: inventory inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_pkey PRIMARY KEY (id);


--
-- TOC entry 4930 (class 2606 OID 17244)
-- Name: order_item order_item_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT order_item_pkey PRIMARY KEY (order_id, cake_id);


--
-- TOC entry 4926 (class 2606 OID 17211)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 4922 (class 2606 OID 17186)
-- Name: supplier supplier_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supplier
    ADD CONSTRAINT supplier_pkey PRIMARY KEY (id);


--
-- TOC entry 4943 (class 2606 OID 17280)
-- Name: cake_ingredient cake_ingredient_cake_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cake_ingredient
    ADD CONSTRAINT cake_ingredient_cake_id_fkey FOREIGN KEY (cake_id) REFERENCES public.cake(id);


--
-- TOC entry 4944 (class 2606 OID 17285)
-- Name: cake_ingredient cake_ingredient_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cake_ingredient
    ADD CONSTRAINT cake_ingredient_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredient(id);


--
-- TOC entry 4937 (class 2606 OID 17231)
-- Name: event_employee event_employee_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_employee
    ADD CONSTRAINT event_employee_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employee(id);


--
-- TOC entry 4938 (class 2606 OID 17226)
-- Name: event_employee event_employee_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_employee
    ADD CONSTRAINT event_employee_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id);


--
-- TOC entry 4935 (class 2606 OID 17197)
-- Name: ingredient ingredient_supplier_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredient
    ADD CONSTRAINT ingredient_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES public.supplier(id);


--
-- TOC entry 4941 (class 2606 OID 17263)
-- Name: inventory inventory_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredient(id);


--
-- TOC entry 4942 (class 2606 OID 17268)
-- Name: inventory inventory_supplier_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES public.supplier(id);


--
-- TOC entry 4939 (class 2606 OID 17250)
-- Name: order_item order_item_cake_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT order_item_cake_id_fkey FOREIGN KEY (cake_id) REFERENCES public.cake(id);


--
-- TOC entry 4940 (class 2606 OID 17245)
-- Name: order_item order_item_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT order_item_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- TOC entry 4936 (class 2606 OID 17212)
-- Name: orders orders_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customer(id);


-- Completed on 2025-12-12 13:48:32

--
-- PostgreSQL database dump complete
--

\unrestrict r5bziRDac6omEGQsaY4FwpB4wIuUgzQUezlUgxBmQ90jhCtbx9O4pEcw7yspown


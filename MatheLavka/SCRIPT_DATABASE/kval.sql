--
-- PostgreSQL database dump
--

\restrict 5ZYeONzIGfpiFpKrwEoaIQ9LP8WWoMOh1BzTpPy7egwDUpOQ6LBPHRf1aHY9CMV

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2026-04-19 09:44:44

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

--
-- TOC entry 231 (class 1255 OID 33023)
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_updated_at_column() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 228 (class 1259 OID 33026)
-- Name: appointments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.appointments (
    id integer NOT NULL,
    user_id integer NOT NULL,
    service_id integer NOT NULL,
    master_id integer NOT NULL,
    appointment_time timestamp without time zone NOT NULL,
    queue_number integer NOT NULL,
    status character varying(20) DEFAULT 'ожидает'::character varying,
    CONSTRAINT appointments_status_check CHECK (((status)::text = ANY ((ARRAY['ожидает'::character varying, 'выполняется'::character varying, 'завершена'::character varying, 'отменена'::character varying])::text[])))
);


ALTER TABLE public.appointments OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 33025)
-- Name: appointments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.appointments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.appointments_id_seq OWNER TO postgres;

--
-- TOC entry 4992 (class 0 OID 0)
-- Dependencies: 227
-- Name: appointments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.appointments_id_seq OWNED BY public.appointments.id;


--
-- TOC entry 224 (class 1259 OID 32991)
-- Name: masters; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.masters (
    id integer NOT NULL,
    user_id integer NOT NULL,
    qualification character varying(50) NOT NULL,
    is_active boolean DEFAULT true
);


ALTER TABLE public.masters OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 32990)
-- Name: masters_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.masters_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.masters_id_seq OWNER TO postgres;

--
-- TOC entry 4993 (class 0 OID 0)
-- Dependencies: 223
-- Name: masters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.masters_id_seq OWNED BY public.masters.id;


--
-- TOC entry 230 (class 1259 OID 33056)
-- Name: reviews; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reviews (
    id integer NOT NULL,
    user_id integer NOT NULL,
    target_type character varying(20) NOT NULL,
    target_id integer NOT NULL,
    rating integer NOT NULL,
    comment text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT reviews_rating_check CHECK (((rating >= 1) AND (rating <= 5))),
    CONSTRAINT reviews_target_type_check CHECK (((target_type)::text = ANY ((ARRAY['service'::character varying, 'master'::character varying])::text[])))
);


ALTER TABLE public.reviews OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 33055)
-- Name: reviews_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reviews_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reviews_id_seq OWNER TO postgres;

--
-- TOC entry 4994 (class 0 OID 0)
-- Dependencies: 229
-- Name: reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reviews_id_seq OWNED BY public.reviews.id;


--
-- TOC entry 220 (class 1259 OID 32959)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 32958)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO postgres;

--
-- TOC entry 4995 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 226 (class 1259 OID 33009)
-- Name: services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.services (
    id integer NOT NULL,
    name character varying(200) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    collection character varying(50) NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT services_price_check CHECK ((price >= (0)::numeric))
);


ALTER TABLE public.services OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 33008)
-- Name: services_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.services_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.services_id_seq OWNER TO postgres;

--
-- TOC entry 4996 (class 0 OID 0)
-- Dependencies: 225
-- Name: services_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.services_id_seq OWNED BY public.services.id;


--
-- TOC entry 222 (class 1259 OID 32970)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    full_name character varying(100) NOT NULL,
    phone character varying(20),
    email character varying(100),
    balance numeric(10,2) DEFAULT 0.00,
    role_id integer NOT NULL,
    CONSTRAINT users_balance_check CHECK ((balance >= (0)::numeric))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 32969)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 4997 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4788 (class 2604 OID 33029)
-- Name: appointments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointments ALTER COLUMN id SET DEFAULT nextval('public.appointments_id_seq'::regclass);


--
-- TOC entry 4784 (class 2604 OID 32994)
-- Name: masters id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.masters ALTER COLUMN id SET DEFAULT nextval('public.masters_id_seq'::regclass);


--
-- TOC entry 4790 (class 2604 OID 33059)
-- Name: reviews id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews ALTER COLUMN id SET DEFAULT nextval('public.reviews_id_seq'::regclass);


--
-- TOC entry 4781 (class 2604 OID 32962)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 4786 (class 2604 OID 33012)
-- Name: services id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.services ALTER COLUMN id SET DEFAULT nextval('public.services_id_seq'::regclass);


--
-- TOC entry 4782 (class 2604 OID 32973)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4984 (class 0 OID 33026)
-- Dependencies: 228
-- Data for Name: appointments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.appointments (id, user_id, service_id, master_id, appointment_time, queue_number, status) FROM stdin;
1	1	1	1	2026-05-20 10:00:00	1	ожидает
2	2	3	3	2026-05-20 11:30:00	2	ожидает
3	3	2	2	2026-05-21 14:00:00	1	выполняется
4	4	5	1	2026-05-21 16:30:00	3	ожидает
5	5	7	3	2026-05-22 09:00:00	1	завершена
6	6	9	2	2026-05-22 12:00:00	2	ожидает
7	7	4	1	2026-05-23 15:00:00	1	ожидает
8	8	6	3	2026-05-23 17:30:00	4	отменена
9	9	8	2	2026-05-24 10:30:00	1	ожидает
10	10	10	1	2026-05-24 13:00:00	2	ожидает
11	1	11	3	2026-05-25 11:00:00	1	ожидает
12	2	12	2	2026-05-25 14:00:00	3	ожидает
13	3	13	4	2026-05-26 09:30:00	1	ожидает
14	4	14	5	2026-05-26 16:00:00	2	выполняется
15	5	15	4	2026-05-27 13:00:00	1	ожидает
\.


--
-- TOC entry 4980 (class 0 OID 32991)
-- Dependencies: 224
-- Data for Name: masters; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.masters (id, user_id, qualification, is_active) FROM stdin;
1	13	Специалист по аниме-образам	t
2	14	Эксперт по косплею и кастомизации	t
3	15	Универсальный мастер	t
4	16	Мастер по Хэллоуину	t
5	17	Мастер по киберпанку	t
\.


--
-- TOC entry 4986 (class 0 OID 33056)
-- Dependencies: 230
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reviews (id, user_id, target_type, target_id, rating, comment, created_at) FROM stdin;
1	1	service	1	5	Отличный макияж, очень похож на персонажа!	2026-04-19 09:42:06.459558
2	2	master	3	4	Мастер хороший, но немного опоздал.	2026-04-19 09:42:06.459558
3	3	service	2	5	Костюм сшили идеально, спасибо!	2026-04-19 09:42:06.459558
4	4	master	1	5	Настоящий профессионал аниме-стиля.	2026-04-19 09:42:06.459558
5	5	service	7	4	Киберпанк-образ вышел крутым, но дороговато.	2026-04-19 09:42:06.459558
6	6	master	2	5	Косплей-мастер просто волшебник!	2026-04-19 09:42:06.459558
7	7	service	4	3	Образ Снегурочки средний, ожидала большего.	2026-04-19 09:42:06.459558
8	8	service	5	5	Грим зомби — все испугались! Супер!	2026-04-19 09:42:06.459558
9	9	master	3	4	Приятный мастер, аккуратная работа.	2026-04-19 09:42:06.459558
10	10	service	10	5	Шляпа отличная, очень атмосферно.	2026-04-19 09:42:06.459558
11	1	master	2	5	Рекомендую всем любителям косплея!	2026-04-19 09:42:06.459558
12	2	service	9	4	Нуар-образ удался, но хотелось бы больше деталей.	2026-04-19 09:42:06.459558
\.


--
-- TOC entry 4976 (class 0 OID 32959)
-- Dependencies: 220
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (id, name) FROM stdin;
1	Пользователь
2	Модератор
3	Администратор
4	Мастер
\.


--
-- TOC entry 4982 (class 0 OID 33009)
-- Dependencies: 226
-- Data for Name: services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.services (id, name, description, price, collection, updated_at) FROM stdin;
1	Аниме-макияж	Макияж в стиле аниме-персонажа	2500.00	Аниме	2026-04-19 09:42:06.459558
2	Косплей-костюм (пошив)	Индивидуальный пошив костюма для косплея	15000.00	Аниме	2026-04-19 09:42:06.459558
3	Новогодний образ Деда Мороза	Полный образ с костюмом и гримом	5000.00	Новый год	2026-04-19 09:42:06.459558
4	Новогодний образ Снегурочки	Костюм, макияж и аксессуары	4500.00	Новый год	2026-04-19 09:42:06.459558
5	Хэллоуинский грим (зомби)	Реалистичный грим зомби	3000.00	Хэллоуин	2026-04-19 09:42:06.459558
6	Хэллоуинский грим (вампир)	Вампирский образ с линзами	3500.00	Хэллоуин	2026-04-19 09:42:06.459558
7	Киберпанк-импланты (накладные)	Накладные кибер-импланты и грим	4000.00	Киберпанк	2026-04-19 09:42:06.459558
8	Киберпанк-прическа	Футуристическая укладка и окрашивание	2800.00	Киберпанк	2026-04-19 09:42:06.459558
9	Нуар-детективный образ	Стилизация под 40-е годы: прическа, макияж	3200.00	Нуар	2026-04-19 09:42:06.459558
10	Нуар-шляпа и аксессуары	Прокат шляпы и аксессуаров в стиле нуар	1500.00	Нуар	2026-04-19 09:42:06.459558
11	Экспресс-стрижка	Быстрая стрижка любой сложности	1200.00	Аниме	2026-04-19 09:42:06.459558
12	Праздничный макияж	Универсальный яркий макияж	2000.00	Новый год	2026-04-19 09:42:06.459558
13	Карнавальный костюм	Прокат карнавального костюма	3500.00	Новый год	2026-04-19 09:42:06.459558
14	Грим "Сахарный череп"	Мексиканский грим на Хэллоуин	2800.00	Хэллоуин	2026-04-19 09:42:06.459558
15	Косплей-парик	Стилизация парика под персонажа	1800.00	Аниме	2026-04-19 09:42:06.459558
16	Киберпанк-очки	Светодиодные очки в стиле киберпанк	2200.00	Киберпанк	2026-04-19 09:42:06.459558
17	Нуар-плащ	Прокат классического плаща	2500.00	Нуар	2026-04-19 09:42:06.459558
18	Аниме-линзы	Цветные линзы для косплея	1500.00	Аниме	2026-04-19 09:42:06.459558
19	Новогодний аквагрим	Аквагрим для детей	800.00	Новый год	2026-04-19 09:42:06.459558
20	Хэллоуинский реквизит	Набор искусственной крови и шрамов	1200.00	Хэллоуин	2026-04-19 09:42:06.459558
21	Киберпанк-перчатки	Перчатки с неоновой подсветкой	3000.00	Киберпанк	2026-04-19 09:42:06.459558
\.


--
-- TOC entry 4978 (class 0 OID 32970)
-- Dependencies: 222
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, full_name, phone, email, balance, role_id) FROM stdin;
1	Иван Петров	+79001234567	ivan@mail.ru	5000.00	1
2	Мария Смирнова	+79007654321	maria@mail.ru	2500.50	1
3	Алексей Иванов	+79161234567	alex@mail.ru	1200.00	1
4	Ольга Кузнецова	+79261234567	olga@mail.ru	0.00	1
5	Дмитрий Соколов	+79361234567	dmitry@mail.ru	8500.00	1
6	Елена Попова	+79461234567	elena@mail.ru	3400.00	1
7	Сергей Лебедев	+79561234567	sergey@mail.ru	150.75	1
8	Анна Козлова	+79661234567	anna@mail.ru	9200.00	1
9	Павел Морозов	+79761234567	pavel@mail.ru	0.00	1
10	Татьяна Волкова	+79861234567	tatiana@mail.ru	6700.00	1
11	Модератор Модест	+79991234567	moder@mathe.ru	0.00	2
12	Админ Главный	+79998887766	admin@mathe.ru	0.00	3
13	Мастер Аниме	+79001112233	master1@mathe.ru	0.00	4
14	Мастер Косплей	+79002223344	master2@mathe.ru	0.00	4
15	Мастер Универсал	+79003334455	master3@mathe.ru	0.00	4
16	Евгений Косплей	+79004445566	master4@mathe.ru	0.00	4
17	Виктория Аниме	+79005556677	master5@mathe.ru	0.00	4
\.


--
-- TOC entry 4998 (class 0 OID 0)
-- Dependencies: 227
-- Name: appointments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.appointments_id_seq', 15, true);


--
-- TOC entry 4999 (class 0 OID 0)
-- Dependencies: 223
-- Name: masters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.masters_id_seq', 5, true);


--
-- TOC entry 5000 (class 0 OID 0)
-- Dependencies: 229
-- Name: reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reviews_id_seq', 12, true);


--
-- TOC entry 5001 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 4, true);


--
-- TOC entry 5002 (class 0 OID 0)
-- Dependencies: 225
-- Name: services_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.services_id_seq', 21, true);


--
-- TOC entry 5003 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 17, true);


--
-- TOC entry 4814 (class 2606 OID 33039)
-- Name: appointments appointments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT appointments_pkey PRIMARY KEY (id);


--
-- TOC entry 4808 (class 2606 OID 33000)
-- Name: masters masters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.masters
    ADD CONSTRAINT masters_pkey PRIMARY KEY (id);


--
-- TOC entry 4810 (class 2606 OID 33002)
-- Name: masters masters_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.masters
    ADD CONSTRAINT masters_user_id_key UNIQUE (user_id);


--
-- TOC entry 4820 (class 2606 OID 33071)
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (id);


--
-- TOC entry 4798 (class 2606 OID 32968)
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- TOC entry 4800 (class 2606 OID 32966)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 4812 (class 2606 OID 33022)
-- Name: services services_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.services
    ADD CONSTRAINT services_pkey PRIMARY KEY (id);


--
-- TOC entry 4802 (class 2606 OID 32984)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4804 (class 2606 OID 32982)
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- TOC entry 4806 (class 2606 OID 32980)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4815 (class 1259 OID 33079)
-- Name: idx_appointments_master_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_appointments_master_id ON public.appointments USING btree (master_id);


--
-- TOC entry 4816 (class 1259 OID 33078)
-- Name: idx_appointments_service_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_appointments_service_id ON public.appointments USING btree (service_id);


--
-- TOC entry 4817 (class 1259 OID 33077)
-- Name: idx_appointments_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_appointments_user_id ON public.appointments USING btree (user_id);


--
-- TOC entry 4818 (class 1259 OID 33080)
-- Name: idx_reviews_target; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reviews_target ON public.reviews USING btree (target_type, target_id);


--
-- TOC entry 4827 (class 2620 OID 33024)
-- Name: services trigger_update_services_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_update_services_updated_at BEFORE UPDATE ON public.services FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- TOC entry 4823 (class 2606 OID 33050)
-- Name: appointments fk_appointments_master; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT fk_appointments_master FOREIGN KEY (master_id) REFERENCES public.masters(id) ON DELETE CASCADE;


--
-- TOC entry 4824 (class 2606 OID 33045)
-- Name: appointments fk_appointments_service; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT fk_appointments_service FOREIGN KEY (service_id) REFERENCES public.services(id) ON DELETE CASCADE;


--
-- TOC entry 4825 (class 2606 OID 33040)
-- Name: appointments fk_appointments_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT fk_appointments_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4822 (class 2606 OID 33003)
-- Name: masters fk_masters_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.masters
    ADD CONSTRAINT fk_masters_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4826 (class 2606 OID 33072)
-- Name: reviews fk_reviews_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT fk_reviews_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4821 (class 2606 OID 32985)
-- Name: users fk_users_role; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT fk_users_role FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE RESTRICT;


-- Completed on 2026-04-19 09:44:44

--
-- PostgreSQL database dump complete
--

\unrestrict 5ZYeONzIGfpiFpKrwEoaIQ9LP8WWoMOh1BzTpPy7egwDUpOQ6LBPHRf1aHY9CMV


--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0 NOT NULL,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'user1', 1, 11);
INSERT INTO public.users VALUES (4, 'user_1767553732843', 2, 40);
INSERT INTO public.users VALUES (14, 'user_1767554065137', 2, 138);
INSERT INTO public.users VALUES (3, 'user_1767553732844', 5, 98);
INSERT INTO public.users VALUES (13, 'user_1767554065138', 5, 45);
INSERT INTO public.users VALUES (6, 'user_1767553771409', 2, 362);
INSERT INTO public.users VALUES (5, 'user_1767553771410', 5, 33);
INSERT INTO public.users VALUES (16, 'user_1767554083007', 2, 259);
INSERT INTO public.users VALUES (8, 'user_1767553783830', 2, 69);
INSERT INTO public.users VALUES (7, 'user_1767553783831', 5, 145);
INSERT INTO public.users VALUES (15, 'user_1767554083008', 5, 80);
INSERT INTO public.users VALUES (1, 'rhi', 4, 8);
INSERT INTO public.users VALUES (10, 'user_1767553794544', 2, 363);
INSERT INTO public.users VALUES (9, 'user_1767553794545', 5, 197);
INSERT INTO public.users VALUES (18, 'user_1767558990136', 2, 304);
INSERT INTO public.users VALUES (17, 'user_1767558990137', 5, 30);
INSERT INTO public.users VALUES (12, 'user_1767553975922', 2, 24);
INSERT INTO public.users VALUES (11, 'user_1767553975923', 5, 51);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 18, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- PostgreSQL database dump complete
--


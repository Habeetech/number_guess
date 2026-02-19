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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    number_of_guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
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
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 7);
INSERT INTO public.games VALUES (2, 1, 8);
INSERT INTO public.games VALUES (3, 1, 13);
INSERT INTO public.games VALUES (4, 2, 7);
INSERT INTO public.games VALUES (5, 2, 11);
INSERT INTO public.games VALUES (6, 3, 849);
INSERT INTO public.games VALUES (7, 3, 782);
INSERT INTO public.games VALUES (8, 4, 280);
INSERT INTO public.games VALUES (9, 4, 83);
INSERT INTO public.games VALUES (10, 3, 424);
INSERT INTO public.games VALUES (11, 3, 218);
INSERT INTO public.games VALUES (12, 3, 185);
INSERT INTO public.games VALUES (13, 5, 930);
INSERT INTO public.games VALUES (14, 5, 170);
INSERT INTO public.games VALUES (15, 6, 514);
INSERT INTO public.games VALUES (16, 6, 801);
INSERT INTO public.games VALUES (17, 5, 731);
INSERT INTO public.games VALUES (18, 5, 230);
INSERT INTO public.games VALUES (19, 5, 805);
INSERT INTO public.games VALUES (20, 7, 663);
INSERT INTO public.games VALUES (21, 7, 901);
INSERT INTO public.games VALUES (22, 8, 799);
INSERT INTO public.games VALUES (23, 8, 686);
INSERT INTO public.games VALUES (24, 7, 315);
INSERT INTO public.games VALUES (25, 7, 47);
INSERT INTO public.games VALUES (26, 7, 447);
INSERT INTO public.games VALUES (27, 9, 824);
INSERT INTO public.games VALUES (28, 9, 753);
INSERT INTO public.games VALUES (29, 10, 832);
INSERT INTO public.games VALUES (30, 10, 152);
INSERT INTO public.games VALUES (31, 9, 390);
INSERT INTO public.games VALUES (32, 9, 397);
INSERT INTO public.games VALUES (33, 9, 943);
INSERT INTO public.games VALUES (34, 11, 823);
INSERT INTO public.games VALUES (35, 11, 932);
INSERT INTO public.games VALUES (36, 12, 929);
INSERT INTO public.games VALUES (37, 12, 633);
INSERT INTO public.games VALUES (38, 11, 752);
INSERT INTO public.games VALUES (39, 11, 938);
INSERT INTO public.games VALUES (40, 11, 140);
INSERT INTO public.games VALUES (41, 13, 745);
INSERT INTO public.games VALUES (42, 13, 546);
INSERT INTO public.games VALUES (43, 14, 199);
INSERT INTO public.games VALUES (44, 14, 259);
INSERT INTO public.games VALUES (45, 13, 331);
INSERT INTO public.games VALUES (46, 13, 606);
INSERT INTO public.games VALUES (47, 13, 797);
INSERT INTO public.games VALUES (48, 1, 10);
INSERT INTO public.games VALUES (49, 15, 204);
INSERT INTO public.games VALUES (50, 15, 421);
INSERT INTO public.games VALUES (51, 16, 332);
INSERT INTO public.games VALUES (52, 16, 996);
INSERT INTO public.games VALUES (53, 15, 302);
INSERT INTO public.games VALUES (54, 15, 489);
INSERT INTO public.games VALUES (55, 15, 305);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Habeeb');
INSERT INTO public.users VALUES (2, 'Fabio');
INSERT INTO public.users VALUES (3, 'user_1771537867334');
INSERT INTO public.users VALUES (4, 'user_1771537867333');
INSERT INTO public.users VALUES (5, 'user_1771538038920');
INSERT INTO public.users VALUES (6, 'user_1771538038919');
INSERT INTO public.users VALUES (7, 'user_1771538104540');
INSERT INTO public.users VALUES (8, 'user_1771538104539');
INSERT INTO public.users VALUES (9, 'user_1771538160937');
INSERT INTO public.users VALUES (10, 'user_1771538160936');
INSERT INTO public.users VALUES (11, 'user_1771538665349');
INSERT INTO public.users VALUES (12, 'user_1771538665348');
INSERT INTO public.users VALUES (13, 'user_1771538755831');
INSERT INTO public.users VALUES (14, 'user_1771538755830');
INSERT INTO public.users VALUES (15, 'user_1771539011824');
INSERT INTO public.users VALUES (16, 'user_1771539011823');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 55, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 16, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--


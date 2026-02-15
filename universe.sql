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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    age_in_millions_of_years integer,
    planet_types character varying(30),
    distance_from_earth integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: i_like_stars; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.i_like_stars (
    i_like_stars_id integer NOT NULL,
    name character varying(20) NOT NULL,
    third_column text
);


ALTER TABLE public.i_like_stars OWNER TO freecodecamp;

--
-- Name: i_like_stars_i_like_stars_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.i_like_stars_i_like_stars_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.i_like_stars_i_like_stars_id_seq OWNER TO freecodecamp;

--
-- Name: i_like_stars_i_like_stars_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.i_like_stars_i_like_stars_id_seq OWNED BY public.i_like_stars.i_like_stars_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    age_in_millions_of_years integer,
    moon_types character varying(30),
    distance_from_earth integer,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    age_in_millions_of_years integer,
    planet_types character varying(30),
    distance_from_earth integer,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    star_types character varying(30),
    distance_from_earth integer,
    orbiting_planets numeric(2,0),
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: i_like_stars i_like_stars_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.i_like_stars ALTER COLUMN i_like_stars_id SET DEFAULT nextval('public.i_like_stars_i_like_stars_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred spiral galaxy containing our Solar System', true, 13600, 'Terrestrial', 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest large spiral galaxy', false, 10000, 'Terrestrial', 2537000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy in the Local Group', false, 10000, 'Terrestrial', 2730000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Interacting grand-design spiral galaxy', false, 8000, 'Unknown', 23000000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Bright galaxy with a large central bulge', false, 13000, 'Unknown', 29000000);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Satellite dwarf galaxy orbiting the Milky Way', false, 13000, 'Terrestrial', 163000);


--
-- Data for Name: i_like_stars; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.i_like_stars VALUES (1, 'This was fun', 'Yipee');
INSERT INTO public.i_like_stars VALUES (2, 'I had fun', 'Wooo');
INSERT INTO public.i_like_stars VALUES (3, 'Would reccomend', 'yass');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Natural satellite of Earth', false, 4500, 'Rocky', 0, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger moon of Mars', false, 4500, 'Rocky', 0, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller moon of Mars', false, 4500, 'Rocky', 0, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanically active moon of Jupiter', false, 4500, 'Volcanic', 0, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon with subsurface ocean', false, 4500, 'Ice', 0, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in Solar System', false, 4500, 'Rocky', 0, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered Jovian moon', false, 4500, 'Rocky', 0, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Largest moon of Saturn', false, 4500, 'Ice', 0, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Icy moon with water plumes', false, 4500, 'Ice', 0, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Small cratered moon of Saturn', false, 4500, 'Rocky', 0, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', 'Second largest moon of Saturn', false, 4500, 'Ice', 0, 6);
INSERT INTO public.moon VALUES (12, 'Iapetus', 'Two-toned moon of Saturn', false, 4500, 'Rocky', 0, 6);
INSERT INTO public.moon VALUES (13, 'Titania', 'Largest moon of Uranus', false, 4500, 'Rocky', 0, 7);
INSERT INTO public.moon VALUES (14, 'Oberon', 'Outer moon of Uranus', false, 4500, 'Rocky', 0, 7);
INSERT INTO public.moon VALUES (15, 'Triton', 'Largest moon of Neptune', false, 4500, 'Ice', 0, 8);
INSERT INTO public.moon VALUES (16, 'Proteus', 'Irregular moon of Neptune', false, 4500, 'Rocky', 0, 8);
INSERT INTO public.moon VALUES (17, 'Proxima b I', 'Hypothetical moon of Proxima b', false, 4800, 'Rocky', 4, 9);
INSERT INTO public.moon VALUES (18, 'Sirius Minor', 'Moon orbiting Sirius b I', false, 200, 'Rocky', 9, 10);
INSERT INTO public.moon VALUES (19, 'Centauri Minor', 'Moon of Centauri Prime', false, 5000, 'Rocky', 4, 11);
INSERT INTO public.moon VALUES (20, 'Andromeda Minor', 'Moon of Andromeda One', false, 100, 'Rocky', 2537000, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Small rocky planet closest to Sun', false, 4500, 'Terrestrial', 0, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hot planet with thick atmosphere', false, 4500, 'Terrestrial', 0, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Home to known life', true, 4500, 'Terrestrial', 0, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red planet with iron oxide surface', false, 4500, 'Terrestrial', 0, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest gas giant in Solar System', false, 4500, 'Gas Giant', 0, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas giant with prominent rings', false, 4500, 'Gas Giant', 0, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant with tilted rotation', false, 4500, 'Ice Giant', 0, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Farthest known Solar planet', false, 4500, 'Ice Giant', 0, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Exoplanet orbiting Proxima Centauri', false, 4800, 'Terrestrial', 4, 2);
INSERT INTO public.planet VALUES (10, 'Sirius b I', 'Hypothetical planet near Sirius', false, 200, 'Gas Giant', 9, 3);
INSERT INTO public.planet VALUES (11, 'Centauri Prime', 'Planet orbiting Alpha Centauri A', false, 5000, 'Terrestrial', 4, 4);
INSERT INTO public.planet VALUES (12, 'Andromeda One', 'Large planet in Andromeda Galaxy', false, 100, 'Gas Giant', 2537000, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-type main-sequence star at the center of the Solar System', 4600, 'G-type', 0, 8, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Closest known star to the Sun', 4500, 'Red Dwarf', 4, 1, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'Brightest star in Earth night sky', 242, 'A-type', 9, 2, 1);
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 'Part of the Alpha Centauri star system', 5000, 'G-type', 4, 1, 1);
INSERT INTO public.star VALUES (5, 'Andromeda Star A', 'Massive blue star in Andromeda Galaxy', 100, 'Blue Giant', 2537000, 5, 2);
INSERT INTO public.star VALUES (6, 'Triangulum Star X', 'Young star located in Triangulum Galaxy', 50, 'Yellow Dwarf', 2730000, 3, 3);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: i_like_stars_i_like_stars_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.i_like_stars_i_like_stars_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: i_like_stars i_like_stars_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.i_like_stars
    ADD CONSTRAINT i_like_stars_name_key UNIQUE (name);


--
-- Name: i_like_stars i_like_stars_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.i_like_stars
    ADD CONSTRAINT i_like_stars_pkey PRIMARY KEY (i_like_stars_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--


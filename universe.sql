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
    name character varying(50) NOT NULL,
    distance_from_earth integer,
    diameter integer,
    age_in_millions_of_years numeric(7,2),
    description text,
    has_life boolean,
    is_spherical boolean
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
-- Name: mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mission (
    mission_id integer NOT NULL,
    name character varying(50) NOT NULL,
    launch_year integer,
    agency character varying(50),
    description text,
    successful boolean
);


ALTER TABLE public.mission OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.mission_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mission_mission_id_seq OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.mission_mission_id_seq OWNED BY public.mission.mission_id;


--
-- Name: mission_planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mission_planet (
    mission_id integer NOT NULL,
    planet_id integer NOT NULL,
    mission_planet_id integer NOT NULL,
    name character varying(50) DEFAULT 'Unnamed mission-planet'::character varying NOT NULL
);


ALTER TABLE public.mission_planet OWNER TO freecodecamp;

--
-- Name: mission_planet_mission_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.mission_planet_mission_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mission_planet_mission_planet_id_seq OWNER TO freecodecamp;

--
-- Name: mission_planet_mission_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.mission_planet_mission_planet_id_seq OWNED BY public.mission_planet.mission_planet_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_from_earth integer,
    diameter integer,
    age_in_millions_of_years numeric(7,2),
    description text,
    has_life boolean,
    is_spherical boolean,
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
    name character varying(50) NOT NULL,
    distance_from_earth integer,
    diameter integer,
    age_in_millions_of_years numeric(7,2),
    description text,
    has_life boolean,
    is_spherical boolean,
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
    name character varying(50) NOT NULL,
    distance_from_earth integer,
    diameter integer,
    age_in_millions_of_years numeric(7,2),
    description text,
    has_life boolean,
    is_spherical boolean,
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
-- Name: mission mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission ALTER COLUMN mission_id SET DEFAULT nextval('public.mission_mission_id_seq'::regclass);


--
-- Name: mission_planet mission_planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet ALTER COLUMN mission_planet_id SET DEFAULT nextval('public.mission_planet_mission_planet_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0, 100000, 13600.00, 'Our home galaxy, a barred spiral containing the Solar System.', true, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2537000, 152000, 10000.00, 'The nearest major galaxy to the Milky Way, on a collision course with us.', false, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 3000000, 60000, 12000.00, 'A smaller spiral galaxy, part of the Local Group.', false, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 23000000, 76000, 5000.00, 'A classic face-on spiral galaxy with a well-defined structure.', false, false);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 29000000, 50000, 13000.00, 'An unbarred spiral galaxy with a bright nucleus and large central bulge.', false, true);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 163000, 14000, 1300.00, 'A satellite galaxy of the Milky Way, visible from the Southern Hemisphere.', false, false);


--
-- Data for Name: mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mission VALUES (1, 'Solar Survey I', 2035, 'NASA', 'A long-duration mission to study the inner planets of the Solar System.', true);
INSERT INTO public.mission VALUES (2, 'Proxima Explorer', 2080, 'ESA', 'An interstellar probe sent to explore the Proxima Centauri system.', false);
INSERT INTO public.mission VALUES (3, 'Andromeda Pathfinder', 2150, 'International Coalition', 'A deep-space mission to survey exoplanets in the Andromeda galaxy.', true);


--
-- Data for Name: mission_planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mission_planet VALUES (1, 1, 1, 'Unnamed mission-planet');
INSERT INTO public.mission_planet VALUES (1, 2, 2, 'Unnamed mission-planet');
INSERT INTO public.mission_planet VALUES (1, 3, 3, 'Unnamed mission-planet');
INSERT INTO public.mission_planet VALUES (1, 4, 4, 'Unnamed mission-planet');
INSERT INTO public.mission_planet VALUES (2, 5, 5, 'Unnamed mission-planet');
INSERT INTO public.mission_planet VALUES (2, 6, 6, 'Unnamed mission-planet');
INSERT INTO public.mission_planet VALUES (3, 7, 7, 'Unnamed mission-planet');
INSERT INTO public.mission_planet VALUES (3, 8, 8, 'Unnamed mission-planet');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 0, 3474, 4500.00, 'Earth''s natural satellite, influencing tides and stabilizing our tilt.', false, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 0, 22, 4500.00, 'The larger and closer of Mars'' two small irregular moons.', false, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 0, 12, 4500.00, 'The smaller, more distant moon of Mars, with a smoother appearance.', false, false, 4);
INSERT INTO public.moon VALUES (4, 'Aurora', 4, 2500, 3000.00, 'A rocky moon with a thin atmosphere and bright polar lights.', false, true, 5);
INSERT INTO public.moon VALUES (5, 'Penumbra', 4, 1800, 2800.00, 'A tidally locked moon, half in perpetual twilight.', false, true, 5);
INSERT INTO public.moon VALUES (6, 'Crimson', 4, 3200, 3200.00, 'A reddish moon covered in iron-rich dust.', false, true, 6);
INSERT INTO public.moon VALUES (7, 'Umbral', 4, 1500, 3100.00, 'A dark, cratered moon with a low albedo.', false, false, 6);
INSERT INTO public.moon VALUES (8, 'Andros I', 2537000, 2100, 5000.00, 'The innermost moon of Andromeda I, geologically active.', false, true, 7);
INSERT INTO public.moon VALUES (9, 'Andros II', 2537000, 1700, 4800.00, 'An icy moon with a subsurface ocean.', false, true, 7);
INSERT INTO public.moon VALUES (10, 'Andros III', 2537000, 900, 4700.00, 'A small captured moon with a chaotic orbit.', false, false, 7);
INSERT INTO public.moon VALUES (11, 'Halo', 2537000, 3800, 5200.00, 'A bright moon with extensive ring-like ice structures.', false, true, 8);
INSERT INTO public.moon VALUES (12, 'Crown', 2537000, 3400, 5200.00, 'A large moon with towering ice ridges near the poles.', false, true, 8);
INSERT INTO public.moon VALUES (13, 'Ember', 2537000, 2500, 5100.00, 'A volcanically active moon glowing faintly in the infrared.', false, true, 8);
INSERT INTO public.moon VALUES (14, 'Tria I', 3000000, 2200, 6500.00, 'A tidally heated moon with cracked icy plains.', false, true, 9);
INSERT INTO public.moon VALUES (15, 'Tria II', 3000000, 1400, 6400.00, 'A darker companion moon with many impact basins.', false, false, 9);
INSERT INTO public.moon VALUES (16, 'Ringshadow', 3000000, 3000, 6600.00, 'A moon whose orbit skims the edge of the planet''s rings.', false, true, 10);
INSERT INTO public.moon VALUES (17, 'Cascade', 3000000, 2600, 6600.00, 'A moon with bright streaks of landslides on icy cliffs.', false, true, 10);
INSERT INTO public.moon VALUES (18, 'Maelstrom', 23000000, 4100, 5500.00, 'A large moon with extreme tidal storms in its atmosphere.', false, true, 11);
INSERT INTO public.moon VALUES (19, 'Whisp', 23000000, 1600, 5400.00, 'A faint, low-mass moon trailing dust behind it.', false, false, 11);
INSERT INTO public.moon VALUES (20, 'Lumen', 163000, 2800, 2900.00, 'A reflective moon that brightens the skies of LMC Prime.', false, true, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0, 4879, 4500.00, 'The innermost planet of the Solar System, small and rocky.', false, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 0, 12104, 4500.00, 'A hot, rocky planet with a thick, toxic atmosphere.', false, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 0, 12742, 4540.00, 'Our home planet, the only known world with complex life.', true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 0, 6779, 4500.00, 'A cold, dusty world often called the Red Planet.', false, true, 1);
INSERT INTO public.planet VALUES (5, 'Proxima Centauri b', 4, 12000, 4800.00, 'An exoplanet orbiting in the habitable zone of Proxima Centauri.', false, true, 2);
INSERT INTO public.planet VALUES (6, 'Proxima Centauri c', 4, 18000, 4800.00, 'A more distant, likely colder planet around Proxima Centauri.', false, true, 2);
INSERT INTO public.planet VALUES (7, 'Andromeda I', 2537000, 14000, 6000.00, 'A rocky world orbiting deep within the Andromeda galaxy.', false, true, 3);
INSERT INTO public.planet VALUES (8, 'Andromeda II', 2537000, 50000, 5500.00, 'A gas giant planet with multiple large moons.', false, true, 3);
INSERT INTO public.planet VALUES (9, 'Triangulum I', 3000000, 13000, 7000.00, 'A super-Earth orbiting Triangulum Alpha.', false, true, 4);
INSERT INTO public.planet VALUES (10, 'Triangulum II', 3000000, 60000, 7000.00, 'A ringed gas giant in the Triangulum system.', false, true, 4);
INSERT INTO public.planet VALUES (11, 'Whirlpool I', 23000000, 45000, 5000.00, 'A stormy gas giant near the core of the Whirlpool galaxy.', false, true, 5);
INSERT INTO public.planet VALUES (12, 'LMC Prime', 163000, 16000, 3200.00, 'A rocky exoplanet in the Large Magellanic Cloud.', false, true, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 0, 1391000, 4600.00, 'The star at the center of the Solar System.', false, true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4, 200000, 4500.00, 'The closest known star to the Sun, part of the Alpha Centauri system.', false, true, 1);
INSERT INTO public.star VALUES (3, 'Andromeda Prime', 2537000, 1600000, 7000.00, 'A bright, representative star in the Andromeda galaxy.', false, true, 2);
INSERT INTO public.star VALUES (4, 'Triangulum Alpha', 3000000, 1200000, 8000.00, 'A luminous star within the Triangulum galaxy.', false, true, 3);
INSERT INTO public.star VALUES (5, 'Whirlpool Core Star', 23000000, 1800000, 6000.00, 'A massive star located near the dense core of the Whirlpool galaxy.', false, true, 4);
INSERT INTO public.star VALUES (6, 'LMC Beacon', 163000, 900000, 3000.00, 'A bright star in the Large Magellanic Cloud, used as a distance marker.', false, true, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: mission_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mission_mission_id_seq', 3, true);


--
-- Name: mission_planet_mission_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mission_planet_mission_planet_id_seq', 8, true);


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
-- Name: mission mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_name_key UNIQUE (name);


--
-- Name: mission mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_pkey PRIMARY KEY (mission_id);


--
-- Name: mission_planet mission_planet_mission_id_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet
    ADD CONSTRAINT mission_planet_mission_id_planet_id_key UNIQUE (mission_id, planet_id);


--
-- Name: mission_planet mission_planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet
    ADD CONSTRAINT mission_planet_pkey PRIMARY KEY (mission_planet_id);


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
-- Name: mission_planet mission_planet_mission_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet
    ADD CONSTRAINT mission_planet_mission_id_fkey FOREIGN KEY (mission_id) REFERENCES public.mission(mission_id);


--
-- Name: mission_planet mission_planet_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet
    ADD CONSTRAINT mission_planet_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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


--
-- PostgreSQL database dump
--

\restrict 7Cluz6fbTCUHrNipIcYPQ3QkPOzgphB6cURY7MEyzuem3XGv0Al2uFWq1AtOOnD

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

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
-- Name: postgis; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;


--
-- Name: EXTENSION postgis; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis IS 'PostGIS geometry and geography spatial types and functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: base_layer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.base_layer (
    id bigint,
    geom public.geometry(MultiPolygon,4326)
);


ALTER TABLE public.base_layer OWNER TO postgres;

--
-- Name: building_details; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.building_details (
    id bigint NOT NULL,
    building_name character varying(255) NOT NULL,
    image_url text,
    description text,
    floors_json jsonb,
    facilities_json jsonb,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.building_details OWNER TO postgres;

--
-- Name: building_details_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.building_details_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.building_details_id_seq OWNER TO postgres;

--
-- Name: building_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.building_details_id_seq OWNED BY public.building_details.id;


--
-- Name: building_layer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.building_layer (
    id bigint,
    osm_id text,
    name text,
    building_type text,
    geom public.geometry(MultiPolygon,4326)
);


ALTER TABLE public.building_layer OWNER TO postgres;

--
-- Name: landscape_layer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.landscape_layer (
    id bigint,
    type text,
    geom public.geometry(Geometry,4326)
);


ALTER TABLE public.landscape_layer OWNER TO postgres;

--
-- Name: poi_layer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.poi_layer (
    id bigint,
    osm_id text,
    name text,
    amenity_type text,
    geom public.geometry(Point,4326)
);


ALTER TABLE public.poi_layer OWNER TO postgres;

--
-- Name: road_layer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.road_layer (
    id bigint,
    name text,
    geom public.geometry(MultiLineString,4326),
    length_m double precision,
    weight double precision
);


ALTER TABLE public.road_layer OWNER TO postgres;

--
-- Name: search_histories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.search_histories (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    session_ip character varying(50),
    start_location character varying(255),
    end_location character varying(255),
    route_distance_meters double precision,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.search_histories OWNER TO postgres;

--
-- Name: water_layer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.water_layer (
    id bigint,
    name text,
    geom public.geometry(MultiPolygon,4326)
);


ALTER TABLE public.water_layer OWNER TO postgres;

--
-- Name: building_details id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.building_details ALTER COLUMN id SET DEFAULT nextval('public.building_details_id_seq'::regclass);


--
-- Data for Name: base_layer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.base_layer (id, geom) FROM stdin;
0	0106000020E610000001000000010300000001000000070000009467F862D7755A40CC4A0C7AF90135403CD9DF03D4755A40648125E6660035401038E9FF18765A40EC12BC175F003540B8C8961D57765A40D0DE030AD7FF34402006D54C86765A4018FD86F797003540982A218A63765A40E09D0E00FF0135409467F862D7755A40CC4A0C7AF9013540
\.


--
-- Data for Name: building_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.building_details (id, building_name, image_url, description, floors_json, facilities_json, created_at) FROM stdin;
301	Nhà thi đấu Bách Khoa	https://tse2.mm.bing.net/th/id/OIP.KyeOz_7ZKoFgo5eVCFuQSAHaEJ?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Nhà thi đấu Bách Khoa thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Sân thi đấu": ["Sân chính", "Khán đài A", "Khán đài B"], "Phòng thay đồ": ["Nam", "Nữ"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
302	D3	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là D3 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["D3-101", "D3-102", "D3-103"], "Phòng thí nghiệm": ["Lab D3-104", "Lab D3-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["D3-201", "D3-202", "D3-203"], "Phòng thí nghiệm": ["Lab D3-204", "Lab D3-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["D3-301", "D3-302", "D3-303"], "Phòng thí nghiệm": ["Lab D3-304", "Lab D3-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
303	Nhà T	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà T thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà T-101", "Nhà T-102", "Nhà T-103"], "Phòng thí nghiệm": ["Lab Nhà T-104", "Lab Nhà T-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà T-201", "Nhà T-202", "Nhà T-203"], "Phòng thí nghiệm": ["Lab Nhà T-204", "Lab Nhà T-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà T-301", "Nhà T-302", "Nhà T-303"], "Phòng thí nghiệm": ["Lab Nhà T-304", "Lab Nhà T-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
304	Ký túc xá B10	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Ký túc xá B10 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
305	Ký túc xá B8	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Ký túc xá B8 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
306	C2	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C2 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng họp": ["Họp hội đồng tầng 1"], "Văn phòng hành chính": ["Phòng 101", "Tiếp khách 102"]}, "Tầng 2": {"Phòng họp": ["Họp hội đồng tầng 2"], "Văn phòng hành chính": ["Phòng 201", "Tiếp khách 202"]}, "Tầng 3": {"Phòng họp": ["Họp hội đồng tầng 3"], "Văn phòng hành chính": ["Phòng 301", "Tiếp khách 302"]}, "Tầng 4": {"Phòng họp": ["Họp hội đồng tầng 4"], "Văn phòng hành chính": ["Phòng 401", "Tiếp khách 402"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
307	D8	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là D8 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["D8-101", "D8-102", "D8-103"], "Phòng thí nghiệm": ["Lab D8-104", "Lab D8-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["D8-201", "D8-202", "D8-203"], "Phòng thí nghiệm": ["Lab D8-204", "Lab D8-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["D8-301", "D8-302", "D8-303"], "Phòng thí nghiệm": ["Lab D8-304", "Lab D8-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
308	Ký túc xá B3	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Ký túc xá B3 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
309	Ký túc xá B7	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Ký túc xá B7 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
310	D7	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là D7 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["D7-101", "D7-102", "D7-103"], "Phòng thí nghiệm": ["Lab D7-104", "Lab D7-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["D7-201", "D7-202", "D7-203"], "Phòng thí nghiệm": ["Lab D7-204", "Lab D7-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["D7-301", "D7-302", "D7-303"], "Phòng thí nghiệm": ["Lab D7-304", "Lab D7-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
311	C1	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C1 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng họp": ["Họp hội đồng tầng 1"], "Văn phòng hành chính": ["Phòng 101", "Tiếp khách 102"]}, "Tầng 2": {"Phòng họp": ["Họp hội đồng tầng 2"], "Văn phòng hành chính": ["Phòng 201", "Tiếp khách 202"]}, "Tầng 3": {"Phòng họp": ["Họp hội đồng tầng 3"], "Văn phòng hành chính": ["Phòng 301", "Tiếp khách 302"]}, "Tầng 4": {"Phòng họp": ["Họp hội đồng tầng 4"], "Văn phòng hành chính": ["Phòng 401", "Tiếp khách 402"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
312	Ký túc xá B6	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Ký túc xá B6 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
313	Ký túc xá B5	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Ký túc xá B5 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
314	C10	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C10 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C10-101", "C10-102", "C10-103"], "Phòng thí nghiệm": ["Lab C10-104", "Lab C10-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C10-201", "C10-202", "C10-203"], "Phòng thí nghiệm": ["Lab C10-204", "Lab C10-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C10-301", "C10-302", "C10-303"], "Phòng thí nghiệm": ["Lab C10-304", "Lab C10-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
315	D6	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là D6 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["D6-101", "D6-102", "D6-103"], "Phòng thí nghiệm": ["Lab D6-104", "Lab D6-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["D6-201", "D6-202", "D6-203"], "Phòng thí nghiệm": ["Lab D6-204", "Lab D6-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["D6-301", "D6-302", "D6-303"], "Phòng thí nghiệm": ["Lab D6-304", "Lab D6-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
316	B13	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là B13 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
317	Thư viện Tạ Quang Bửu	https://library.hust.edu.vn/sites/default/files/1308122022.jpg	Đây là Thư viện Tạ Quang Bửu thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Kho sách": ["Kho 103", "Lưu trữ 104"], "Phòng đọc": ["Phòng đọc 101", "Tự học 102"]}, "Tầng 2": {"Kho sách": ["Kho 203", "Lưu trữ 204"], "Phòng đọc": ["Phòng đọc 201", "Tự học 202"]}, "Tầng 3": {"Kho sách": ["Kho 303", "Lưu trữ 304"], "Phòng đọc": ["Phòng đọc 301", "Tự học 302"]}, "Tầng 4": {"Kho sách": ["Kho 403", "Lưu trữ 404"], "Phòng đọc": ["Phòng đọc 401", "Tự học 402"]}, "Tầng 5": {"Kho sách": ["Kho 503", "Lưu trữ 504"], "Phòng đọc": ["Phòng đọc 501", "Tự học 502"]}, "Tầng 6": {"Kho sách": ["Kho 603", "Lưu trữ 604"], "Phòng đọc": ["Phòng đọc 601", "Tự học 602"], "Phòng hội thảo": ["Hội thảo 600"]}, "Tầng 7": {"Kho sách": ["Kho 703", "Lưu trữ 704"], "Phòng đọc": ["Phòng đọc 701", "Tự học 702"], "Phòng hội thảo": ["Hội thảo 700"]}, "Tầng 8": {"Kho sách": ["Kho 803", "Lưu trữ 804"], "Phòng đọc": ["Phòng đọc 801", "Tự học 802"], "Phòng hội thảo": ["Hội thảo 800"]}, "Tầng 9": {"Kho sách": ["Kho 903", "Lưu trữ 904"], "Phòng đọc": ["Phòng đọc 901", "Tự học 902"], "Phòng hội thảo": ["Hội thảo 900"]}, "Tầng 10": {"Kho sách": ["Kho 1003", "Lưu trữ 1004"], "Phòng đọc": ["Phòng đọc 1001", "Tự học 1002"], "Phòng hội thảo": ["Hội thảo 1000"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
318	B9	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là B9 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["B9-101", "B9-102", "B9-103"], "Phòng thí nghiệm": ["Lab B9-104", "Lab B9-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["B9-201", "B9-202", "B9-203"], "Phòng thí nghiệm": ["Lab B9-204", "Lab B9-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["B9-301", "B9-302", "B9-303"], "Phòng thí nghiệm": ["Lab B9-304", "Lab B9-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
319	C9	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C9 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C9-101", "C9-102", "C9-103"], "Phòng thí nghiệm": ["Lab C9-104", "Lab C9-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C9-201", "C9-202", "C9-203"], "Phòng thí nghiệm": ["Lab C9-204", "Lab C9-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C9-301", "C9-302", "C9-303"], "Phòng thí nghiệm": ["Lab C9-304", "Lab C9-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
320	Nhà TC	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà TC thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà TC-101", "Nhà TC-102", "Nhà TC-103"], "Phòng thí nghiệm": ["Lab Nhà TC-104", "Lab Nhà TC-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà TC-201", "Nhà TC-202", "Nhà TC-203"], "Phòng thí nghiệm": ["Lab Nhà TC-204", "Lab Nhà TC-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà TC-301", "Nhà TC-302", "Nhà TC-303"], "Phòng thí nghiệm": ["Lab Nhà TC-304", "Lab Nhà TC-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
321	C3	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C3 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C3-101", "C3-102", "C3-103"], "Phòng thí nghiệm": ["Lab C3-104", "Lab C3-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C3-201", "C3-202", "C3-203"], "Phòng thí nghiệm": ["Lab C3-204", "Lab C3-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C3-301", "C3-302", "C3-303"], "Phòng thí nghiệm": ["Lab C3-304", "Lab C3-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
322	C4	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C4 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C4-101", "C4-102", "C4-103"], "Phòng thí nghiệm": ["Lab C4-104", "Lab C4-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C4-201", "C4-202", "C4-203"], "Phòng thí nghiệm": ["Lab C4-204", "Lab C4-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C4-301", "C4-302", "C4-303"], "Phòng thí nghiệm": ["Lab C4-304", "Lab C4-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
323	C5	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C5 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C5-101", "C5-102", "C5-103"], "Phòng thí nghiệm": ["Lab C5-104", "Lab C5-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C5-201", "C5-202", "C5-203"], "Phòng thí nghiệm": ["Lab C5-204", "Lab C5-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C5-301", "C5-302", "C5-303"], "Phòng thí nghiệm": ["Lab C5-304", "Lab C5-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
324	C6	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C6 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C6-101", "C6-102", "C6-103"], "Phòng thí nghiệm": ["Lab C6-104", "Lab C6-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C6-201", "C6-202", "C6-203"], "Phòng thí nghiệm": ["Lab C6-204", "Lab C6-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C6-301", "C6-302", "C6-303"], "Phòng thí nghiệm": ["Lab C6-304", "Lab C6-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
325	C1b	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C1b thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C1b-101", "C1b-102", "C1b-103"], "Phòng thí nghiệm": ["Lab C1b-104", "Lab C1b-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C1b-201", "C1b-202", "C1b-203"], "Phòng thí nghiệm": ["Lab C1b-204", "Lab C1b-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C1b-301", "C1b-302", "C1b-303"], "Phòng thí nghiệm": ["Lab C1b-304", "Lab C1b-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
326	Nhà B1	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà B1 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà B1-101", "Nhà B1-102", "Nhà B1-103"], "Phòng thí nghiệm": ["Lab Nhà B1-104", "Lab Nhà B1-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà B1-201", "Nhà B1-202", "Nhà B1-203"], "Phòng thí nghiệm": ["Lab Nhà B1-204", "Lab Nhà B1-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà B1-301", "Nhà B1-302", "Nhà B1-303"], "Phòng thí nghiệm": ["Lab Nhà B1-304", "Lab Nhà B1-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
327	D3-5	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là D3-5 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["D3-5-101", "D3-5-102", "D3-5-103"], "Phòng thí nghiệm": ["Lab D3-5-104", "Lab D3-5-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["D3-5-201", "D3-5-202", "D3-5-203"], "Phòng thí nghiệm": ["Lab D3-5-204", "Lab D3-5-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["D3-5-301", "D3-5-302", "D3-5-303"], "Phòng thí nghiệm": ["Lab D3-5-304", "Lab D3-5-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
328	Highlands Coffee	https://images.foody.vn/res/g1/4096/prof/s640x400/foody-mobile-highlands-coffee-ha-no-140515152336.jpg	Đây là Highlands Coffee thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực khách": ["Sảnh chính", "Bàn ngoài trời"], "Quầy phục vụ": ["Quầy bar", "Quầy thanh toán"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
329	Nhà A17	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà A17 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà A17-101", "Nhà A17-102", "Nhà A17-103"], "Phòng thí nghiệm": ["Lab Nhà A17-104", "Lab Nhà A17-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà A17-201", "Nhà A17-202", "Nhà A17-203"], "Phòng thí nghiệm": ["Lab Nhà A17-204", "Lab Nhà A17-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà A17-301", "Nhà A17-302", "Nhà A17-303"], "Phòng thí nghiệm": ["Lab Nhà A17-304", "Lab Nhà A17-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
344	Nhà E	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà E thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà E-101", "Nhà E-102", "Nhà E-103"], "Phòng thí nghiệm": ["Lab Nhà E-104", "Lab Nhà E-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà E-201", "Nhà E-202", "Nhà E-203"], "Phòng thí nghiệm": ["Lab Nhà E-204", "Lab Nhà E-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà E-301", "Nhà E-302", "Nhà E-303"], "Phòng thí nghiệm": ["Lab Nhà E-304", "Lab Nhà E-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
330	Ký túc xá B7bis	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Ký túc xá B7bis thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
331	C3b	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C3b thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C3b-101", "C3b-102", "C3b-103"], "Phòng thí nghiệm": ["Lab C3b-104", "Lab C3b-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C3b-201", "C3b-202", "C3b-203"], "Phòng thí nghiệm": ["Lab C3b-204", "Lab C3b-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C3b-301", "C3b-302", "C3b-303"], "Phòng thí nghiệm": ["Lab C3b-304", "Lab C3b-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
332	Nhà Cựu sinh viên Bách khoa	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà Cựu sinh viên Bách khoa thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà Cựu sinh viên Bách khoa-101", "Nhà Cựu sinh viên Bách khoa-102", "Nhà Cựu sinh viên Bách khoa-103"], "Phòng thí nghiệm": ["Lab Nhà Cựu sinh viên Bách khoa-104", "Lab Nhà Cựu sinh viên Bách khoa-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà Cựu sinh viên Bách khoa-201", "Nhà Cựu sinh viên Bách khoa-202", "Nhà Cựu sinh viên Bách khoa-203"], "Phòng thí nghiệm": ["Lab Nhà Cựu sinh viên Bách khoa-204", "Lab Nhà Cựu sinh viên Bách khoa-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà Cựu sinh viên Bách khoa-301", "Nhà Cựu sinh viên Bách khoa-302", "Nhà Cựu sinh viên Bách khoa-303"], "Phòng thí nghiệm": ["Lab Nhà Cựu sinh viên Bách khoa-304", "Lab Nhà Cựu sinh viên Bách khoa-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
333	C15	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C15 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C15-101", "C15-102", "C15-103"], "Phòng thí nghiệm": ["Lab C15-104", "Lab C15-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C15-201", "C15-202", "C15-203"], "Phòng thí nghiệm": ["Lab C15-204", "Lab C15-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C15-301", "C15-302", "C15-303"], "Phòng thí nghiệm": ["Lab C15-304", "Lab C15-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
334	C10b	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C10b thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C10b-101", "C10b-102", "C10b-103"], "Phòng thí nghiệm": ["Lab C10b-104", "Lab C10b-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C10b-201", "C10b-202", "C10b-203"], "Phòng thí nghiệm": ["Lab C10b-204", "Lab C10b-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C10b-301", "C10b-302", "C10b-303"], "Phòng thí nghiệm": ["Lab C10b-304", "Lab C10b-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
335	ITIMS	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là ITIMS thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["ITIMS-101", "ITIMS-102", "ITIMS-103"], "Phòng thí nghiệm": ["Lab ITIMS-104", "Lab ITIMS-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["ITIMS-201", "ITIMS-202", "ITIMS-203"], "Phòng thí nghiệm": ["Lab ITIMS-204", "Lab ITIMS-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["ITIMS-301", "ITIMS-302", "ITIMS-303"], "Phòng thí nghiệm": ["Lab ITIMS-304", "Lab ITIMS-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
336	Nhà B4	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà B4 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà B4-101", "Nhà B4-102", "Nhà B4-103"], "Phòng thí nghiệm": ["Lab Nhà B4-104", "Lab Nhà B4-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà B4-201", "Nhà B4-202", "Nhà B4-203"], "Phòng thí nghiệm": ["Lab Nhà B4-204", "Lab Nhà B4-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà B4-301", "Nhà B4-302", "Nhà B4-303"], "Phòng thí nghiệm": ["Lab Nhà B4-304", "Lab Nhà B4-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
337	Ký túc xá B5b	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Ký túc xá B5b thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
338	D2A	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là D2A thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["D2A-101", "D2A-102", "D2A-103"], "Phòng thí nghiệm": ["Lab D2A-104", "Lab D2A-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["D2A-201", "D2A-202", "D2A-203"], "Phòng thí nghiệm": ["Lab D2A-204", "Lab D2A-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["D2A-301", "D2A-302", "D2A-303"], "Phòng thí nghiệm": ["Lab D2A-304", "Lab D2A-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
339	Trung tâm Việt Đức	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Trung tâm Việt Đức thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Trung tâm Việt Đức-101", "Trung tâm Việt Đức-102", "Trung tâm Việt Đức-103"], "Phòng thí nghiệm": ["Lab Trung tâm Việt Đức-104", "Lab Trung tâm Việt Đức-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Trung tâm Việt Đức-201", "Trung tâm Việt Đức-202", "Trung tâm Việt Đức-203"], "Phòng thí nghiệm": ["Lab Trung tâm Việt Đức-204", "Lab Trung tâm Việt Đức-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Trung tâm Việt Đức-301", "Trung tâm Việt Đức-302", "Trung tâm Việt Đức-303"], "Phòng thí nghiệm": ["Lab Trung tâm Việt Đức-304", "Lab Trung tâm Việt Đức-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
340	HUST Digital Hub	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là HUST Digital Hub thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["HUST Digital Hub-101", "HUST Digital Hub-102", "HUST Digital Hub-103"], "Phòng thí nghiệm": ["Lab HUST Digital Hub-104", "Lab HUST Digital Hub-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["HUST Digital Hub-201", "HUST Digital Hub-202", "HUST Digital Hub-203"], "Phòng thí nghiệm": ["Lab HUST Digital Hub-204", "Lab HUST Digital Hub-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["HUST Digital Hub-301", "HUST Digital Hub-302", "HUST Digital Hub-303"], "Phòng thí nghiệm": ["Lab HUST Digital Hub-304", "Lab HUST Digital Hub-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
341	D4	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là D4 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["D4-101", "D4-102", "D4-103"], "Phòng thí nghiệm": ["Lab D4-104", "Lab D4-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["D4-201", "D4-202", "D4-203"], "Phòng thí nghiệm": ["Lab D4-204", "Lab D4-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["D4-301", "D4-302", "D4-303"], "Phòng thí nghiệm": ["Lab D4-304", "Lab D4-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
342	D2B	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là D2B thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["D2B-101", "D2B-102", "D2B-103"], "Phòng thí nghiệm": ["Lab D2B-104", "Lab D2B-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["D2B-201", "D2B-202", "D2B-203"], "Phòng thí nghiệm": ["Lab D2B-204", "Lab D2B-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["D2B-301", "D2B-302", "D2B-303"], "Phòng thí nghiệm": ["Lab D2B-304", "Lab D2B-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
343	Nhà A	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà A thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà A-101", "Nhà A-102", "Nhà A-103"], "Phòng thí nghiệm": ["Lab Nhà A-104", "Lab Nhà A-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà A-201", "Nhà A-202", "Nhà A-203"], "Phòng thí nghiệm": ["Lab Nhà A-204", "Lab Nhà A-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà A-301", "Nhà A-302", "Nhà A-303"], "Phòng thí nghiệm": ["Lab Nhà A-304", "Lab Nhà A-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
345	Ký túc xá A2	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Ký túc xá A2 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
346	Ký túc xá A3	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là Ký túc xá A3 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
347	Nhà khách Bách Khoa	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà khách Bách Khoa thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà khách Bách Khoa-101", "Nhà khách Bách Khoa-102", "Nhà khách Bách Khoa-103"], "Phòng thí nghiệm": ["Lab Nhà khách Bách Khoa-104", "Lab Nhà khách Bách Khoa-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà khách Bách Khoa-201", "Nhà khách Bách Khoa-202", "Nhà khách Bách Khoa-203"], "Phòng thí nghiệm": ["Lab Nhà khách Bách Khoa-204", "Lab Nhà khách Bách Khoa-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà khách Bách Khoa-301", "Nhà khách Bách Khoa-302", "Nhà khách Bách Khoa-303"], "Phòng thí nghiệm": ["Lab Nhà khách Bách Khoa-304", "Lab Nhà khách Bách Khoa-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
348	Nhà ăn A1-5	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà ăn A1-5 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực khách": ["Sảnh chính", "Bàn ngoài trời"], "Quầy phục vụ": ["Quầy bar", "Quầy thanh toán"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
349	Hội trường B6	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Hội trường B6 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Hội trường B6-101", "Hội trường B6-102", "Hội trường B6-103"], "Phòng thí nghiệm": ["Lab Hội trường B6-104", "Lab Hội trường B6-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Hội trường B6-201", "Hội trường B6-202", "Hội trường B6-203"], "Phòng thí nghiệm": ["Lab Hội trường B6-204", "Lab Hội trường B6-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Hội trường B6-301", "Hội trường B6-302", "Hội trường B6-303"], "Phòng thí nghiệm": ["Lab Hội trường B6-304", "Lab Hội trường B6-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
350	Nhà F	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà F thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà F-101", "Nhà F-102", "Nhà F-103"], "Phòng thí nghiệm": ["Lab Nhà F-104", "Lab Nhà F-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà F-201", "Nhà F-202", "Nhà F-203"], "Phòng thí nghiệm": ["Lab Nhà F-204", "Lab Nhà F-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà F-301", "Nhà F-302", "Nhà F-303"], "Phòng thí nghiệm": ["Lab Nhà F-304", "Lab Nhà F-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
351	C4b	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C4b thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C4b-101", "C4b-102", "C4b-103"], "Phòng thí nghiệm": ["Lab C4b-104", "Lab C4b-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C4b-201", "C4b-202", "C4b-203"], "Phòng thí nghiệm": ["Lab C4b-204", "Lab C4b-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C4b-301", "C4b-302", "C4b-303"], "Phòng thí nghiệm": ["Lab C4b-304", "Lab C4b-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
352	C7	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là C7 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["C7-101", "C7-102", "C7-103"], "Phòng thí nghiệm": ["Lab C7-104", "Lab C7-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["C7-201", "C7-202", "C7-203"], "Phòng thí nghiệm": ["Lab C7-204", "Lab C7-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["C7-301", "C7-302", "C7-303"], "Phòng thí nghiệm": ["Lab C7-304", "Lab C7-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
353	D5	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là D5 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["D5-101", "D5-102", "D5-103"], "Phòng thí nghiệm": ["Lab D5-104", "Lab D5-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["D5-201", "D5-202", "D5-203"], "Phòng thí nghiệm": ["Lab D5-204", "Lab D5-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["D5-301", "D5-302", "D5-303"], "Phòng thí nghiệm": ["Lab D5-304", "Lab D5-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
354	D9	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là D9 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["D9-101", "D9-102", "D9-103"], "Phòng thí nghiệm": ["Lab D9-104", "Lab D9-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["D9-201", "D9-202", "D9-203"], "Phòng thí nghiệm": ["Lab D9-204", "Lab D9-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["D9-301", "D9-302", "D9-303"], "Phòng thí nghiệm": ["Lab D9-304", "Lab D9-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
355	ADCBook	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là ADCBook thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["ADCBook-101", "ADCBook-102", "ADCBook-103"], "Phòng thí nghiệm": ["Lab ADCBook-104", "Lab ADCBook-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["ADCBook-201", "ADCBook-202", "ADCBook-203"], "Phòng thí nghiệm": ["Lab ADCBook-204", "Lab ADCBook-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["ADCBook-301", "ADCBook-302", "ADCBook-303"], "Phòng thí nghiệm": ["Lab ADCBook-304", "Lab ADCBook-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
356	Nhà Trung tâm Phục vụ Tổng hợp Bách khoa	https://eduhub.vn/wp-content/uploads/2025/06/bach-khoa-2-768x512.jpg	Đây là Nhà Trung tâm Phục vụ Tổng hợp Bách khoa thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-101", "Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-102", "Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-103"], "Phòng thí nghiệm": ["Lab Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-104", "Lab Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-201", "Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-202", "Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-203"], "Phòng thí nghiệm": ["Lab Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-204", "Lab Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-301", "Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-302", "Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-303"], "Phòng thí nghiệm": ["Lab Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-304", "Lab Nhà Trung tâm Phục vụ Tổng hợp Bách khoa-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
357	Phòng thí nghiệm Kỹ thuật in	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Phòng thí nghiệm Kỹ thuật in thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Phòng thí nghiệm Kỹ thuật in-101", "Phòng thí nghiệm Kỹ thuật in-102", "Phòng thí nghiệm Kỹ thuật in-103"], "Phòng thí nghiệm": ["Lab Phòng thí nghiệm Kỹ thuật in-104", "Lab Phòng thí nghiệm Kỹ thuật in-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Phòng thí nghiệm Kỹ thuật in-201", "Phòng thí nghiệm Kỹ thuật in-202", "Phòng thí nghiệm Kỹ thuật in-203"], "Phòng thí nghiệm": ["Lab Phòng thí nghiệm Kỹ thuật in-204", "Lab Phòng thí nghiệm Kỹ thuật in-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Phòng thí nghiệm Kỹ thuật in-301", "Phòng thí nghiệm Kỹ thuật in-302", "Phòng thí nghiệm Kỹ thuật in-303"], "Phòng thí nghiệm": ["Lab Phòng thí nghiệm Kỹ thuật in-304", "Lab Phòng thí nghiệm Kỹ thuật in-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
358	Căng tin B5-9	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Căng tin B5-9 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực khách": ["Sảnh chính", "Bàn ngoài trời"], "Quầy phục vụ": ["Quầy bar", "Quầy thanh toán"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
359	Trung tâm đào tạo thực hành ĐTVT	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Trung tâm đào tạo thực hành ĐTVT thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Trung tâm đào tạo thực hành ĐTVT-101", "Trung tâm đào tạo thực hành ĐTVT-102", "Trung tâm đào tạo thực hành ĐTVT-103"], "Phòng thí nghiệm": ["Lab Trung tâm đào tạo thực hành ĐTVT-104", "Lab Trung tâm đào tạo thực hành ĐTVT-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Trung tâm đào tạo thực hành ĐTVT-201", "Trung tâm đào tạo thực hành ĐTVT-202", "Trung tâm đào tạo thực hành ĐTVT-203"], "Phòng thí nghiệm": ["Lab Trung tâm đào tạo thực hành ĐTVT-204", "Lab Trung tâm đào tạo thực hành ĐTVT-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Trung tâm đào tạo thực hành ĐTVT-301", "Trung tâm đào tạo thực hành ĐTVT-302", "Trung tâm đào tạo thực hành ĐTVT-303"], "Phòng thí nghiệm": ["Lab Trung tâm đào tạo thực hành ĐTVT-304", "Lab Trung tâm đào tạo thực hành ĐTVT-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
360	B13b	https://tse4.mm.bing.net/th/id/OIP.uEEUsedXK6I02xlDjowgxgHaFj?rs=1&pid=ImgDetMain&o=7&rm=3	Đây là B13b thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Phòng tự học": ["Tự học tầng 1"], "Phòng ở sinh viên": ["Phòng 101", "Phòng 102", "Phòng 103", "Phòng 104"], "Văn phòng quản lý": ["Quản lý 100"]}, "Tầng 2": {"Phòng tự học": ["Tự học tầng 2"], "Phòng ở sinh viên": ["Phòng 201", "Phòng 202", "Phòng 203", "Phòng 204"], "Văn phòng quản lý": ["Quản lý 200"]}, "Tầng 3": {"Phòng tự học": ["Tự học tầng 3"], "Phòng ở sinh viên": ["Phòng 301", "Phòng 302", "Phòng 303", "Phòng 304"], "Văn phòng quản lý": ["Quản lý 300"]}, "Tầng 4": {"Phòng tự học": ["Tự học tầng 4"], "Phòng ở sinh viên": ["Phòng 401", "Phòng 402", "Phòng 403", "Phòng 404"], "Văn phòng quản lý": ["Quản lý 400"]}, "Tầng 5": {"Phòng tự học": ["Tự học tầng 5"], "Phòng ở sinh viên": ["Phòng 501", "Phòng 502", "Phòng 503", "Phòng 504"], "Văn phòng quản lý": ["Quản lý 500"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
361	Nhà tôn	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà tôn thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Nhà tôn-101", "Nhà tôn-102", "Nhà tôn-103"], "Phòng thí nghiệm": ["Lab Nhà tôn-104", "Lab Nhà tôn-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Nhà tôn-201", "Nhà tôn-202", "Nhà tôn-203"], "Phòng thí nghiệm": ["Lab Nhà tôn-204", "Lab Nhà tôn-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Nhà tôn-301", "Nhà tôn-302", "Nhà tôn-303"], "Phòng thí nghiệm": ["Lab Nhà tôn-304", "Lab Nhà tôn-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
362	Trường Cao đẳng nghề Bách Khoa	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Trường Cao đẳng nghề Bách Khoa thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Trường Cao đẳng nghề Bách Khoa-101", "Trường Cao đẳng nghề Bách Khoa-102", "Trường Cao đẳng nghề Bách Khoa-103"], "Phòng thí nghiệm": ["Lab Trường Cao đẳng nghề Bách Khoa-104", "Lab Trường Cao đẳng nghề Bách Khoa-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Trường Cao đẳng nghề Bách Khoa-201", "Trường Cao đẳng nghề Bách Khoa-202", "Trường Cao đẳng nghề Bách Khoa-203"], "Phòng thí nghiệm": ["Lab Trường Cao đẳng nghề Bách Khoa-204", "Lab Trường Cao đẳng nghề Bách Khoa-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Trường Cao đẳng nghề Bách Khoa-301", "Trường Cao đẳng nghề Bách Khoa-302", "Trường Cao đẳng nghề Bách Khoa-303"], "Phòng thí nghiệm": ["Lab Trường Cao đẳng nghề Bách Khoa-304", "Lab Trường Cao đẳng nghề Bách Khoa-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
363	college5_BachKhoaHaNoi stories 3	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là college5_BachKhoaHaNoi stories 3 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["college5_BachKhoaHaNoi stories 3-101", "college5_BachKhoaHaNoi stories 3-102", "college5_BachKhoaHaNoi stories 3-103"], "Phòng thí nghiệm": ["Lab college5_BachKhoaHaNoi stories 3-104", "Lab college5_BachKhoaHaNoi stories 3-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["college5_BachKhoaHaNoi stories 3-201", "college5_BachKhoaHaNoi stories 3-202", "college5_BachKhoaHaNoi stories 3-203"], "Phòng thí nghiệm": ["Lab college5_BachKhoaHaNoi stories 3-204", "Lab college5_BachKhoaHaNoi stories 3-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["college5_BachKhoaHaNoi stories 3-301", "college5_BachKhoaHaNoi stories 3-302", "college5_BachKhoaHaNoi stories 3-303"], "Phòng thí nghiệm": ["Lab college5_BachKhoaHaNoi stories 3-304", "Lab college5_BachKhoaHaNoi stories 3-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
364	Trung tâm đào tạo liên tục	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Trung tâm đào tạo liên tục thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Văn phòng": ["Phòng Viện 106"], "Phòng học": ["Trung tâm đào tạo liên tục-101", "Trung tâm đào tạo liên tục-102", "Trung tâm đào tạo liên tục-103"], "Phòng thí nghiệm": ["Lab Trung tâm đào tạo liên tục-104", "Lab Trung tâm đào tạo liên tục-105"]}, "Tầng 2": {"Văn phòng": ["Phòng Viện 206"], "Phòng học": ["Trung tâm đào tạo liên tục-201", "Trung tâm đào tạo liên tục-202", "Trung tâm đào tạo liên tục-203"], "Phòng thí nghiệm": ["Lab Trung tâm đào tạo liên tục-204", "Lab Trung tâm đào tạo liên tục-205"]}, "Tầng 3": {"Văn phòng": ["Phòng Viện 306"], "Phòng học": ["Trung tâm đào tạo liên tục-301", "Trung tâm đào tạo liên tục-302", "Trung tâm đào tạo liên tục-303"], "Phòng thí nghiệm": ["Lab Trung tâm đào tạo liên tục-304", "Lab Trung tâm đào tạo liên tục-305"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
365	Nhà xe B1	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe B1 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
366	Nhà xe C5	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe C5 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
367	Nhà xe C9	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe C9 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
368	Nhà xe C2	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe C2 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
369	Nhà xe C1	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe C1 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
370	Nhà xe C7	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe C7 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
371	Nhà xe B6	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe B6 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
372	Nhà xe B13	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe B13 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
373	Nhà xe D3-D5	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe D3-D5 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
374	Nhà xe D-4-6-8	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe D-4-6-8 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
375	Nhà xe D7-9	https://ts.hust.edu.vn/public/uploads/rc2k-c1-bka.jpg	Đây là Nhà xe D7-9 thuộc khuôn viên Đại học Bách Khoa Hà Nội. Công trình được trang bị hiện đại phục vụ các hoạt động của sinh viên và cán bộ trường.	{"Tầng 1": {"Khu vực để xe": ["Khu A (Xe máy)", "Khu B (Ô tô)", "Khu C (Xe đạp)"], "Trạm kiểm soát": ["Cổng vào", "Cổng ra"]}}	["Wifi", "Bảo vệ", "An ninh 24/7"]	2026-04-19 18:21:37.589275
\.


--
-- Data for Name: building_layer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.building_layer (id, osm_id, name, building_type, geom) FROM stdin;
0	way/136174987	Nhà thi đấu Bách Khoa	sports_hall	0106000020E61000000100000001030000000100000005000000C92654CB31765A4019987043E7003540A84B10BF2C765A401646C4DED5003540C291F6F532765A402E54FEB5BC003540AECCA50238765A4031A6AA1ACE003540C92654CB31765A4019987043E7003540
1	way/136174988	D3	university	0106000020E610000001000000010300000001000000130000006F84A0FE0E765A40864E74023F013540166A4DF30E765A40B6FDE19D32013540CE588F5610765A4016061B8D32013540B6B700D910765A406F096586320135404B77D7D910765A40BC7262B433013540908DF62E14765A408088C3883301354006B2E8E717765A40F29FC959330135406AFB57561A765A4057ADF13E33013540A5B7E45D1A765A403B0554933B0135402E9E8BD019765A40E2010A9A3B013540227DA4D219765A40B7627FD93D0135403A1E335019765A405D5F35E03D013540658C0FB317765A40515557F43D01354071ADF6B017765A4023F197BB3B013540192CE63114765A405EDB36E73B01354063A29CC310765A409AC5D5123C013540C2C1DEC410765A402219726C3D013540EC408CC610765A4069D9A4EC3E0135406F84A0FE0E765A40864E74023F013540
2	way/158465659	Nhà T	university	0106000020E61000000100000001030000000100000011000000ECC616DD55765A4055FE1076E5003540C81BAA7356765A40DB6D179AEB0035408EF5C3BE53765A408C208436EF0035405E85949F54765A406F8C5363F800354011BDD6EF53765A403917354EF9003540F85A2B3556765A40213D450E11013540332B251557765A4027D2A2E30F0135407A05FDE057765A40B82BAA34180135408BC6DADF59765A40CBFE2F8D15013540689DA7F056765A405850BDDAF60035402C932B0659765A4053B36213F4003540EF9C1CF45B765A4050E9BBB612013540488CF9145B765A4020D5B0DF13013540FBA6FADF5B765A400932022A1C0135409F9F98AB55765A40CA0FA672240135407247495950765A4022D225D2EC003540ECC616DD55765A4055FE1076E5003540
3	way/158465661	Ký túc xá B10	dormitory	0106000020E61000000100000001030000000100000006000000D188E30A39765A40179A907B5F0135406C4DA90139765A407B6AF5D55501354068322DFB3F765A40B1975C7B550135400897E9F241765A403F24326255013540A372B8FB41765A40B2D41F065F013540D188E30A39765A40179A907B5F013540
4	way/158465662	Ký túc xá B8	dormitory	0106000020E61000000100000001030000000100000009000000DD41EC4C21765A404F97207E59013540F583BA4821765A403AF768BB530135405776662728765A40BE1D3C6E53013540AA74C12A28765A40097BC9B55701354026732CEF2A765A401B8A969757013540D890C9F32A765A40E835D1425D013540285426EB26765A402420706E5D013540D455CBE726765A4049360D4059013540DD41EC4C21765A404F97207E59013540
5	way/158465666	C2	university	0106000020E6100000010000000103000000010000001400000011B28751EB755A4084786EEBB80135409A3C0A7CEA755A40A7F22CF7B8013540FB84FDE8E5755A40D7D2ED36B901354067C526E8E5755A407EBB3665B801354073E60DE6E5755A40618E1EBFB7013540A26AAADDE5755A401EBEF15AAE013540078FDBD4E5755A4040C7A244A6013540371378CCE5755A401A941FA79E0135401399B9C0E5755A40BF0B5BB3950135400778D2C2E5755A405AEAC5F594013540B47977BFE5755A403E25427E91013540133AF93EE6755A4098288C7791013540C03B9E3BE6755A404CDF6B088E0135405F0D501AEA755A40C3FB60CF8D01354040081225EB755A404C8347C08D01354094066D28EB755A403307F7B990013540F941A731EB755A40DC18969A980135402EF94443EB755A40DACDE737A701354082F79F46EB755A4018A5958CAD01354011B28751EB755A4084786EEBB8013540
6	way/158465668	D8	university	0106000020E610000001000000010300000001000000050000004DA5FA29E9755A40D1425DFF09013540B2C92B21E9755A40A8363811FD003540CB2E185CF3755A40618A7269FC003540ADE75A6AF3755A40C6C8EDF2080135404DA5FA29E9755A40D1425DFF09013540
7	way/158465669	Ký túc xá B3	dormitory	0106000020E61000000100000001030000000100000005000000415596323A765A40A1C3D73274013540A779C7293A765A402836D5496C0135404E0F650344765A40580229B16B013540E9EA330C44765A40A7107E9873013540415596323A765A40A1C3D73274013540
8	way/158465670	Ký túc xá B7	dormitory	0106000020E6100000010000000103000000010000000E000000A74297CB21765A40932F0D688E0135408AE4D0C721765A4002B6285888013540B965D18522765A40313AC54F88013540D61FBCD122765A40DE3B6A4C88013540A17F27D222765A40F00280BE88013540EA1560692A765A40CC2C9D6A8801354020B6F4682A765A4091E6D9F6870135406DF1DF722B765A406D6C1BEB87013540C0EF3A762B765A40FFE5FFFA8D0135403E14BB6C2A765A402260BE068E0135409D33FD6D2A765A40C237A85890013540893D59D622765A40E60D8BAC900135402A1E17D522765A4070B54E5C8E013540A74297CB21765A40932F0D688E013540
9	way/158465671	D7	university	0106000020E6100000010000000103000000010000000C0000009CA8A5B915765A401DF11AAA18013540CBD01D6915765A402FEC7AB317013540A477859911765A403530A8250C0135403FB84C970F765A40AABBB20B06013540CFD4905D0E765A40869D1848060135402EC6C03A0E765A402C9ACE4E060135405E3354200E765A40FACCFEE5FF003540B011D26410765A407792BE5AFF00354029159EE117765A4036DDFCD0160135409B159BA017765A40657506A11701354053DC025317765A40A678019B180135409CA8A5B915765A401DF11AAA18013540
10	way/158465672	C1	university	0106000020E61000000100000001030000000100000021000000EE9CC13AE9755A40B93BC670D0013540EE9CC13AE9755A40D3A3A99ECC01354012482EA4E8755A4026A204A2CC013540B328ECA2E8755A408DBB9C6DC9013540D03EFB36E9755A403ABD416AC9013540711FB935E9755A4071523D3EC60135402F13EA8EEA755A40CA558737C6013540A5886764EB755A4077572C34C6013540460A65E1EB755A402459D130C6013540DBC93BE2EB755A40769373BDC80135402C9FE579F0755A40581EA4A7C8013540B36213F4F2755A4034A4E59BC80135407D04FEF0F3755A40E1A58A98C8013540E84427F0F3755A4047D38F3CC601354071DDDE7FF5755A4077572C34C601354088EB62E4F6755A40D05A762DC60135401CAB39E5F6755A40ED53443CC801354022F2A7D7F7755A4017D3F13DC8013540D9226937FA755A40F3583332C80135400DB78D50FD755A40A65FC724C8013540AE974B4FFD755A40BF7FF3E2C40135406CB98ECCFE755A4018833DDCC401354042AA72EBFF755A4018833DDCC4013540774A07EBFF755A403C1169C0C5013540108D936703765A408F0FC4C3C5013540046CAC6903765A402AF7A7F9CF0135403A933655F7755A407E512745D0013540CF520D56F7755A4059B78B7AD2013540F9D1BA57F7755A409E6B4E14D70135401EB7A9CBF3755A403F631525D701354089F7D2CAF3755A402933EF82D2013540BF9767CAF3755A40F5C94054D0013540EE9CC13AE9755A40B93BC670D0013540
11	way/158465674	Ký túc xá B6	dormitory	0106000020E6100000010000000103000000010000000D000000B993E3A922765A40550B36BFAB013540C5B4CAA722765A403E1757A6A9013540896E073422765A40BB945FABA9013540ADD1BC2D22765A40AC414E4EA30135406564DA4823765A405F48E240A3013540FA23B14923765A405352712DA4013540324FF8B62A765A40887FD8D2A30135409D8F21B62A765A40957549E6A201354055223FD12B765A40477CDDD8A2013540675F1ED72B765A402C504134A901354019DC7B5D2B765A40D34CF73AA90135400EBB945F2B765A40EA40D653AB013540B993E3A922765A40550B36BFAB013540
12	way/158465676	Ký túc xá B5	dormitory	0106000020E6100000010000000103000000010000000900000000D358B12E765A40EC246C89A601354059D6A2AA2E765A40842A357BA001354037C7B94D38765A408572ECEA9F013540DDC36F5438765A405EE04D12A601354067DBC42437765A40FED71423A6013540F079B42737765A40B67B03DDA8013540592F2BB92F765A409DC36B4DA9013540D0903BB62F765A4075AC527AA601354000D358B12E765A40EC246C89A6013540
13	way/158465677	C10	university	0106000020E61000000100000001030000000100000012000000B984E8B5FE755A40CEFE40B96D013540F5296CABFE755A40BD4E8F12600135404EFC0747FF755A40104DEA1560013540BF9D4484FF755A403ACC97176001354095EDE82400765A406A50340F60013540F40C2B2600765A4033935E8A61013540058651B502765A4045A22B6C610135407374A61A07765A4063BBD639610135400126BA7809765A40C8C8FE1E61013540E3C7F37409765A400CF846BE5C0135401E81E4420A765A4012FD35B45C0135403CDFAA460A765A40AB532F0961013540429946930B765A4034DB15FA600135401215AA9B0B765A405F6FACD56801354082C1DABD01765A40EEB3CA4C69013540A7FCB50600765A40E2A9EC6069013540EED9290C00765A40AA8482AD6D013540B984E8B5FE755A40CEFE40B96D013540
14	way/158465678	D6	university	0106000020E61000000100000001030000000100000007000000DC172BC5E9755A40BA884A7E1F013540E21C1ABBE9755A40CA969B5E18013540E479BA04F1755A4029E78BBD170135407242D774F3755A407FDDE9CE1301354030815B77F3755A406DD795E01E013540F7EAE3A1EF755A40203A4E1B1F013540DC172BC5E9755A40BA884A7E1F013540
15	way/158465679	B13	dormitory	0106000020E61000000100000001030000000100000009000000BE45CC913A765A40C8EF6DFAB30135405305A3923A765A40C55E8319AE0135408C95E2F43F765A401258EF26AE0135402155B9F53F765A40CD470845A9013540AE0095E043765A40C742194FA90135404EE152DF43765A4035423F53AF013540973D642541765A408E45894CAF013540027E8D2441765A4068E7340BB4013540BE45CC913A765A40C8EF6DFAB3013540
16	way/158465680	Thư viện Tạ Quang Bửu	library	0106000020E6100000010000000103000000010000001000000048AF61E1FF755A402B89EC832C013540DC572FD0FF755A40FBFBD69821013540BFF968CCFF755A4049B9FB1C1F0135401E02A2BBFF755A405516855D140135408CD0196206765A40555E3CCD13013540DCE4A6BC0C765A40FCA2A94313013540119C44CE0C765A40C77EBB911E013540B2930BDF0C765A403E004E9429013540177321A00C765A40BB7D56992901354024100AA50A765A40CDE847C329013540488AC8B00A765A40AB83729131013540974D25A806765A40F8D802E7310135402F1FA40202765A409327FF4932013540C9E369F901765A40C61FA0562C0135407DAB1A2900765A40848C367D2C01354048AF61E1FF755A402B89EC832C013540
17	way/158465681	B9	dormitory	0106000020E6100000010000000103000000010000000E0000001E311FB52E765A40812040868E01354059D6A2AA2E765A40A9E628F68601354043A3851538765A401541F7408601354007FE012038765A409477C4D78D013540D291B7B736765A402E6A9CF28D013540F0EF7DBB36765A40EC127AA290013540C12962C735765A40B689EEB490013540F1DEAC1C35765A4003835AC290013540D380E61835765A40F3DB210F8E013540CF705EF731765A40CFBD874B8E013540ECCE24FB31765A408C6665FB90013540FFFA326230765A407A57981991013540E19C6C5E30765A40932F0D688E0135401E311FB52E765A40812040868E013540
18	way/158465683	C9	university	0106000020E6100000010000000103000000010000000F000000B7BF69B0DF755A403F3CA64984013540ED5FFEAFDF755A407BB6B35483013540B1A371A8DF755A406A2EDC5E770135401549055FE2755A40223A5F477701354009281E61E2755A40DF9A85877A013540DB2B989DEA755A4009BE0E417A013540C22275F1ED755A40444C89247A013540744012F6ED755A409A03A9B98101354076A8A624EB755A40E1F725D181013540D66E6017EA755A40B27389D981013540316D4958E5755A409A5FCD018201354098F90E7EE2755A400BD3F71A82013540F718517FE2755A40F8472932840135409930F54EE0755A40C2BE9D4484013540B7BF69B0DF755A403F3CA64984013540
19	way/158465684	Nhà TC	university	0106000020E61000000100000001030000000100000012000000E0D517AE33765A402D173B2BB3003540D7CC107D2D765A4002B27C02CD003540D2E4620C2C765A4088180A33C80035407E73DAAE2B765A4075D5F2B9C9003540AB9102B026765A405A27D30DB90035408687D5C427765A4033E8DF89B400354027DE5C5727765A40B69E211CB3003540D28BDAFD2A765A409ABCB7D8A3003540BC24CE8A28765A409E5099AC9B0035408B3ED5D729765A40AD86C43D96003540309FAC182E765A404171B66FA4003540B9CD0AFB2C765A40271D401AA900354066738BAF2C765A40BC9A971EA8003540F106E28629765A403E062B4EB5003540E3BFE5562D765A40AFAAA80BC20035402E066A8C31765A4046EFAF79B0003540D4BA682332765A403CA98A04AE003540E0D517AE33765A402D173B2BB3003540
20	way/183422691	C3	university	0106000020E6100000010000000103000000010000000900000014ED2AA4FC755A409FA40A90B201354014ED2AA4FC755A405CE84A04AA013540B984E8B5FE755A40D9655309AA01354018B5FB5500765A4008EAEF00AA013540B36B312E0B765A408567F805AA013540B36B312E0B765A4075255D8EB20135400C0ADEEBFF755A409FA40A90B20135406CB98ECCFE755A409FA40A90B201354014ED2AA4FC755A409FA40A90B2013540
21	way/183423456	C4	university	0106000020E610000001000000010300000001000000090000002F562F1A0D765A40A0E63FFF98013540DC0F786000765A40EDDFAB0C990135407EDF64C0FE755A401D64480499013540C0D7C68EFC755A40C460FE0A99013540F6775B8EFC755A404B1BB39190013540DD15B0D3FE755A40219C0590900135409B4EFC6200765A40F81C588E9001354064F6C3190D765A407B9F4F89900135402F562F1A0D765A40A0E63FFF98013540
22	way/183423457	C5	university	0106000020E6100000010000000103000000010000000C00000026CEE561FC755A40C58EC6A17E013540678F615FFC755A409A42E7357601354001625CBBFE755A40A047D62B7601354036B79D1100765A40F94A2025760135406AE4A9FD0C765A401D69BAE875013540946357FF0C765A400906C6B079013540777B5A8F0C765A40338573B27901354035BADE910C765A4096AE05627E013540B702AF3B02765A404811BE9C7E01354071CF4E6100765A402497FF907E013540B39602D2FE755A40CB93B5977E01354026CEE561FC755A40C58EC6A17E013540
23	way/183423460	C6	university	0106000020E61000000100000001030000000100000007000000B404190115765A4052A51C8299013540DF64C0FE10765A408E8FBBAD9901354003C875F810765A40C7084DB7910135404770C8AB18765A407AB3BC6191013540230D13B218765A406AB9D859990135407E02284616765A4005ACB07499013540B404190115765A4052A51C8299013540
24	way/183423627	C1b	university	0106000020E61000000100000001030000000100000006000000E67D778604765A4015C78157CB013540B0DDE28604765A400F153EB6C0013540C63EB78608765A40621399B9C0013540FCDE4B8608765A40C3D4963AC8013540317FE08508765A4068C5DC5ACB013540E67D778604765A4015C78157CB013540
57	way/840613320	Nhà F	university	0106000020E61000000100000001030000000100000005000000B04EDF7C34765A40652D4F31180135404CC054D831765A400A4966F50E013540151A886533765A4037E0F3C30801354044087E0A36765A4068452FFE11013540B04EDF7C34765A40652D4F3118013540
25	way/184021007	Nhà B1	university	0106000020E6100000010000000103000000010000001A00000080C1C99129765A4078E7F5CC37013540AA5DB81828765A40B05417F0320135406EFAB31F29765A40C4FFC2972E013540CD5B751D2A765A40EA1560692A01354006627E132F765A40840AB37515013540D0A744C82F765A4077E0F7CA1701354040B9122631765A4074A03D4D1C01354029BFFB9930765A40C179CC9B1E013540E0032AD233765A40F1AABD3E29013540987F3EDB34765A40E9F582AA2C013540D99942E735765A40DB3B59203001354074C0649934765A40977CA2A1350135405104279133765A40F22F3839320135409988128832765A40FAE472CD2E013540A03715A930765A407A7A5B9F28013540F9C7314830765A4026906D742901354053584EE72F765A4097BBE01D2A013540E25AED612F765A40795A7EE02A013540D66AB4C12E765A40C6AF0E362B013540E2A5400B2E765A40674BB1FE2A013540127294722D765A40A321E3512A0135404255F1EB2C765A401B2A6B40290135403D258C0B2C765A406C30C3352D013540192197932B765A4000A2AA532F013540A37D079A2A765A40399446713301354080C1C99129765A4078E7F5CC37013540
26	way/184021008	D3-5	university	0106000020E610000001000000010300000001000000110000006AFB57561A765A4057ADF13E3301354006B2E8E717765A40F29FC95933013540B2B38DE417765A40ACA34F502F0135406BD619DF17765A402D25CB49280135408F39CFD817765A4078094E7D2001354065726A6718765A40D20C98762001354011740F6418765A40B68FCB6E1C0135403B072A3E19765A40BC94BA641C0135409A266C3F19765A40DF3653211E013540FFBDCA9019765A408B38F81D1E013540283D789219765A404F8AA07B20013540C99063EB19765A40FB8B457820013540F30F11ED19765A40B377EBA122013540E76157491A765A405F79909E22013540CF1F894D1A765A4009AB0C3E28013540E15C68531A765A405FAAE3422F0135406AFB57561A765A4057ADF13E33013540
27	way/708521401	Highlands Coffee	retail	0106000020E610000001000000010300000001000000090000002508574021765A40FDC68D113F013540BFCC1C3721765A4018BFDF1E3A013540771783E222765A408FDBD4E539013540A6ACF07824765A40690DEF833D0135409AA2128D24765A40E32A604C440135409B046F4823765A40EF90628044013540D6A9F23D23765A4008556AF640013540A123038A22765A4015DB49E93E0135402508574021765A40FDC68D113F013540
28	way/708574183	Nhà A17	yes	0106000020E61000000100000001030000000100000005000000941FA79E3B765A40AF78EA910601354090323DBC42765A40A05B9EBDE90035406CC6B31545765A407E52EDD3F1003540A553B2F73D765A408D6F39A80E013540941FA79E3B765A40AF78EA9106013540
29	way/755376850	Ký túc xá B7bis	dormitory	0106000020E610000001000000010300000001000000100000009CAE827321765A40828A4FA6760135407E50BC6F21765A40EAAF575870013540E82E89B322765A4073373E4970013540B38EF4B322765A40AF7D01BD700135404AAB6BFE29765A40B526CC6A700135404AAB6BFE29765A40A35FB6F86F013540B48938422B765A402CE79CE96F013540088893452B765A40ED40423976013540F03158712A765A40BEBCA541760135409DA9C6012A765A403B3AAE46760135409DA9C6012A765A40FFF3EAD27501354074A0E29329765A407C71F3D77501354059E7CE0223765A40A64CC521760135403C2DE4B622765A40F94A202576013540068D4FB722765A403491E398760135409CAE827321765A40828A4FA676013540
30	way/770336405	C3b	university	0106000020E61000000100000001030000000100000007000000450257C30F765A401EDBD726BA0135406F8104C50F765A4001D99024AD01354007793D9814765A40D154F42CAD01354072B9669714765A40BBF9FCE6B4013540B5B1C86512765A403E7CF4E1B4013540EB515D6512765A4071D9322ABA013540450257C30F765A401EDBD726BA013540
31	way/787639814	Nhà Cựu sinh viên Bách khoa	university	0106000020E6100000010000000103000000010000000600000044A8AD6CFA755A408FC7670D390135409E66DC2FFA755A408280C6962F013540842FA75FFD755A40D60E90792E0135402B71789CFD755A40BAD683EE37013540CC576E0EFC755A403C11C4793801354044A8AD6CFA755A408FC7670D39013540
32	way/821287771	\N	yes	0106000020E61000000100000001030000000100000005000000A5886764EB755A4077572C34C60135402F13EA8EEA755A40CA558737C60135409A3C0A7CEA755A40A7F22CF7B801354011B28751EB755A4084786EEBB8013540A5886764EB755A4077572C34C6013540
33	way/821287772	\N	yes	0106000020E61000000100000001030000000100000007000000B984E8B5FE755A40D9655309AA01354001625CBBFE755A4013CB773AA10135407EDF64C0FE755A401D64480499013540DC0F786000765A40EDDFAB0C990135401ED1F35D00765A40FD529A289D01354018B5FB5500765A4008EAEF00AA013540B984E8B5FE755A40D9655309AA013540
34	way/821287773	\N	yes	0106000020E61000000100000001030000000100000007000000DD15B0D3FE755A40219C0590900135404856D9D2FE755A40A399829087013540B39602D2FE755A40CB93B5977E01354071CF4E6100765A402497FF907E013540068F256200765A407F1FC484870135409B4EFC6200765A40F81C588E90013540DD15B0D3FE755A40219C059090013540
35	way/821292438	C15	university	0106000020E61000000100000001030000000100000006000000FF4701FD19765A407C46223482013540C89E98501C765A403A57941282013540637A67591C765A407E13549E8A01354027D5E3631C765A40D262DF04950135405E7E4C101A765A4013526D2695013540FF4701FD19765A407C46223482013540
36	way/821292439	\N	yes	0106000020E6100000010000000103000000010000000B00000042AA72EBFF755A4018833DDCC40135406CB98ECCFE755A4018833DDCC40135406CB98ECCFE755A407BEB0D08BE0135406CB98ECCFE755A40F46F97FDBA0135406CB98ECCFE755A40E4A08499B60135406CB98ECCFE755A409FA40A90B20135400C0ADEEBFF755A409FA40A90B20135400C0ADEEBFF755A40BA21D797B60135400C0ADEEBFF755A4077F28EF8BA0135400C0ADEEBFF755A4028918EBCBD01354042AA72EBFF755A4018833DDCC4013540
37	way/821304200	\N	yes	0106000020E6100000010000000103000000010000000900000040081225EB755A404C8347C08D0135405F0D501AEA755A40C3FB60CF8D01354094ADE419EA755A40CB68E4F38A013540D66E6017EA755A40B27389D98101354076A8A624EB755A40E1F725D18101354040081225EB755A404315489A89013540A0275426EB755A407D6F78E68A013540C9A60128EB755A40E24856348C01354040081225EB755A404C8347C08D013540
38	way/821304201	C10b	university	0106000020E610000001000000010300000001000000080000001215AA9B0B765A405F6FACD568013540429946930B765A4034DB15FA60013540E27904920B765A40B18C68965F013540FB4B416D0A765A4052842FA75F013540128E0F690A765A403C6876DD5B0135402F562F1A0D765A407EFBDFB65B013540E78FC4260D765A40187B2FBE680135401215AA9B0B765A405F6FACD568013540
39	way/821304202	ITIMS	university	0106000020E61000000100000001030000000100000008000000AD6301B8FE755A40CC4EF51A7101354009032A77FA755A402BB35252710135403887C66EFA755A40B9BAAD3E6801354038E04E7DFB755A406BC1413168013540C7832D76FB755A40A53AD33A60013540F5296CABFE755A40BD4E8F1260013540B984E8B5FE755A40CEFE40B96D013540AD6301B8FE755A40CC4EF51A71013540
40	way/821304203	Nhà B4	university	0106000020E6100000010000000103000000010000000500000048DC63E943765A40467E58CA8D0135408A86D6D443765A40945ADE0B8201354093C08B6349765A403B9F4B82810135405116197849765A40174273428D01354048DC63E943765A40467E58CA8D013540
41	way/821304204	Ký túc xá B5b	dormitory	0106000020E610000001000000010300000001000000050000007ED5DBB037765A40F937C368B10135404DC928852F765A40EC8909C5B10135409AAB8B802F765A403149C043AC013540CCB73EAC37765A40677627E9AB0135407ED5DBB037765A40F937C368B1013540
42	way/824879676	D2A	university	0106000020E610000001000000010300000001000000090000009A56AFC7E9755A4072A3C85A4301354082FDD7B9E9755A408F238C5539013540CD29B7A3EE755A401E543DF4380135408C683BA6EE755A40D082AB973A01354009707A17EF755A400007488F3A0135401AAD591DEF755A40D4EBBBC73E01354056B19D94EE755A40CEE6CCD13E01354068EE7C9AEE755A402B5327FB420135409A56AFC7E9755A4072A3C85A43013540
43	way/824879677	Trung tâm Việt Đức	university	0106000020E6100000010000000103000000010000000A000000F49084D8F4755A402A7288B839013540A0D4A8D1F5755A4060FB13A639013540111AC1C6F5755A4040CD7FFE3101354065EDA5DFF4755A40E0C4460F320135404D94CED1F4755A40B5C01E1329013540A52F849CF7755A4086E05DD32801354081FAE0C6F7755A403278F3AF40013540C3BB5CC4F7755A408B33863941013540B8EB00E3F4755A40E492F47A41013540F49084D8F4755A402A7288B839013540
44	way/824879678	HUST Digital Hub	university	0106000020E6100000010000000103000000010000000500000081FAE0C6F7755A403278F3AF4001354046274BADF7755A406E84EA8B29013540E0E5D830F9755A40D3911271290135406FB7C94DF9755A4098851B954001354081FAE0C6F7755A403278F3AF40013540
45	way/824879679	D4	university	0106000020E61000000100000001030000000100000008000000BD62FCEAE0755A40F8054F7C1001354083D5FD08E8755A40A5F386A00F01354048478325E8755A40DA098A7A1C013540366964A1E7755A407A01518B1C0135404F9DFD37E5755A40A4DC22D51C0135406DE4BA29E5755A40549A835616013540D4BBD3F8E0755A40B35A05D616013540BD62FCEAE0755A40F8054F7C10013540
46	way/824879681	D2B	university	0106000020E6100000010000000103000000010000000F00000055F08057F0755A40CCEEC9C342013540CD3A8842F0755A40CE397826340135406D1B4641F0755A400AB4853133013540BF27D6A9F2755A40514CDE003301354001E951A7F2755A404C1F155A310135408396BF8CF3755A4082A8A04731013540002BD1A3F3755A40D988168F41013540077B1343F2755A40737BEEA94101354037FFAF3AF2755A40355C89E53B013540B950F9D7F2755A4011E2CAD93B01354048F4D7D0F2755A4097EC33C236013540B47F5479F1755A4031DF0BDD36013540F657D988F1755A407F85CC954101354055771B8AF1755A4085FA4CAC4201354055F08057F0755A40CCEEC9C342013540
47	way/824886233	\N	grandstand	0106000020E61000000100000001030000000100000005000000DE3CD52137765A4001CDD6B095003540A868F68A38765A409F33B3E08F0035408422275D44765A40C0C469D2B70035404FB6DCF442765A40225E8DA2BD003540DE3CD52137765A4001CDD6B095003540
48	way/824886234	\N	grandstand	0106000020E61000000100000001030000000100000005000000551A8C6C42765A401488E82164003540C0F858B043765A408E88731E5F00354060240F9F4F765A40CC12F81E89003540C0A5AD5B4E765A40FF13121F8E003540551A8C6C42765A401488E82164003540
49	way/824886235	Nhà A	university	0106000020E610000001000000010300000001000000110000001A36CAFA4D765A403B9C0A0275003540FB4795174F765A409DE4FD6E7000354078F0130750765A403CD05499730035407863416150765A406C883B2872003540B1694A5755765A4070229FFC82003540C333FC0255765A40F8753B5684003540C25BD6B356765A409098EA138A0035401CEF8E8C55765A40F2C17CC38E00354070C50FDF53765A407E198C11890035405E5A1EB553765A4019C4ACBC89003540A0AB089252765A4062B02CE285003540C46AE2D352765A40033862D2840035406CFD3E2D50765A40D8333AD67B00354084FAF1F24F765A4049BBD1C77C0035405506C4DA4E765A4027953A1279003540B45318004F765A4057618E79780035401A36CAFA4D765A403B9C0A0275003540
50	way/824889322	\N	yes	0106000020E61000000100000001030000000100000009000000E0A7058A33765A40B4BE92F5E5003540C15DAC5E34765A40E8DF89B4E80035406EA708CB33765A4076A8A624EB00354067C4BB1237765A40FF380609F60035406C98FCAA37765A40FAF7CF89F300354036F5CB7138765A401DAED51EF6003540D263A59336765A40CBC463F5FD0035402E347CB031765A406FDFFEB7ED003540E0A7058A33765A40B4BE92F5E5003540
51	way/824889323	Nhà E	university	0106000020E610000001000000010300000001000000050000000BB20A4048765A40645A9BC6F6003540CFC76B1448765A403FB78608EE0035406F5A3A304A765A40EC00E374ED00354075A4445C4A765A4011A4F732F60035400BB20A4048765A40645A9BC6F6003540
52	way/824889324	Ký túc xá A2	dormitory	0106000020E61000000100000001030000000100000005000000A2A06F664F765A4085BB69E9C0003540FBBAC2714F765A40245690B0B900354091FC773359765A4012EB9E86B900354038E2242859765A4097265B13C1003540A2A06F664F765A4085BB69E9C0003540
53	way/824889325	Ký túc xá A3	dormitory	0106000020E61000000100000001030000000100000007000000C2B4B97B4A765A4003931B45D6003540699A66704A765A40489A8933D0003540E7B0564854765A4025C4A6DFCF003540347CB03154765A4040F9BB77D4003540FFF5C07D53765A402E8ECA4DD4003540FFF5C07D53765A40F2272A1BD6003540C2B4B97B4A765A4003931B45D6003540
54	way/824889326	Nhà khách Bách Khoa	yes	0106000020E6100000010000000103000000010000000500000032022A1C41765A400DBD6A0A09013540DE14A0B742765A40353B9C0A02013540E2C2CB1D47765A4051F52B9D0F0135405F460C9645765A402A1BD6541601354032022A1C41765A400DBD6A0A09013540
55	way/824889327	Nhà ăn A1-5	yes	0106000020E610000001000000010300000001000000050000000BDA3FAA3C765A40AC915D6919013540F0CAE48A41765A40E1D231E71901354097B0917F41765A404C022F8E25013540B1BFEC9E3C765A40282C4C3A250135400BDA3FAA3C765A40AC915D6919013540
56	way/825567108	Hội trường B6	yes	0106000020E6100000010000000103000000010000000500000067D883A42A765A405D47663F9C013540D05C4CD823765A40B0FD09D39C013540E28222CC23765A40C05312239501354079FE59982A765A406D9D6E8F9401354067D883A42A765A405D47663F9C013540
58	way/860063992		yes	0106000020E61000000100000001030000000100000007000000B984E8B5FE755A40CEFE40B96D013540EED9290C00765A40AA8482AD6D01354036B79D1100765A40F94A20257601354001625CBBFE755A40A047D62B76013540D7E2AEB9FE755A408FFCC1C073013540AD6301B8FE755A40CC4EF51A71013540B984E8B5FE755A40CEFE40B96D013540
59	way/860063993	C4b	university	0106000020E61000000100000001030000000100000005000000D4CD6A2604765A409D02AAC99D013540344179C40D765A40F705F4C29D013540FFA0E4C40D765A407C8967BFA40135409F2DD62604765A40CF87C2C2A4013540D4CD6A2604765A409D02AAC99D013540
60	way/860063996	\N	yes	0106000020E61000000100000001030000000100000005000000D753066921765A405E9786866A013540A29C685721765A40590520A45D0135404DDDF01623765A4041953F845D01354083948E2823765A401DA8F8646A013540D753066921765A405E9786866A013540
61	way/860063999	\N	university	0106000020E610000001000000010300000001000000050000008F7FB09D39765A4088A29B583B0135402FB9F6AA3A765A40DEE0B0D936013540855CA96741765A4026E71FD84C01354050638C5940765A40FA27B858510135408F7FB09D39765A4088A29B583B013540
62	way/860064000	\N	university	0106000020E610000001000000010300000001000000050000009CBDD82038765A402612F17B400135400069A44A39765A40CA91297A3B013540BD0EE6C03C765A40CAF6C6B54601354059631A973B765A40FDF7E0B54B0135409CBDD82038765A402612F17B40013540
63	way/1184245749	C7	university	0106000020E610000001000000010300000001000000220000006979799510765A403D1059A4890135403FFACB9310765A40969A98897D013540CD6960F511765A40439C3D867D0135401FECB9F113765A40EF9DE2827D013540D1E9793716765A407220DA7D7D0135403C2AA33616765A40AAE91FE978013540DD0A613516765A407D491927740135401FECB9F113765A40D047742A740135400F2BDCF211765A404DC57C2F74013540FD38509610765A4077442A3174013540D4B9A29410765A40FA6184F0680135409DE5C3FD11765A40A76329ED68013540374591FF13765A405365CEE968013540B990A22916765A40D6E7C5E46801354024D1CB2816765A405CF22ECD630135405A71602816765A40B8D90EFC5E013540374591FF13765A400BD869FF5E0135409DE5C3FD11765A405ED6C4025F0135402D8FDA6910765A40B2D41F065F01354004102D6810765A40D0D0E40753013540E5C2370312765A407CD2890453013540C7C0954712765A407CD28904530135408B602D8812765A405353DC025301354012D9075916765A40AC5626FC52013540CF7E49CF19765A40055A70F552013540F9FDF6D019765A40CA8CB7955E013540227DA4D219765A4030EB0FDE680135404CFC51D419765A40834E081D74013540767BFFD519765A40969A98897D01354094D9C5D919765A40A21D8189890135405CF399A212765A40BA8D61A9890135407AF53B5E12765A40E911FEA08901354032BCA31012765A40E911FEA0890135406979799510765A403D1059A489013540
64	way/1206671083	D5	yes	0106000020E6100000010000000103000000010000000D0000005814C0DE0E765A40A1681EC022013540B1170AD80E765A40A0CF36ED180135409CA8A5B915765A401DF11AAA1801354053DC025317765A40A678019B1801354053358B6118765A40AC7DF0901801354011740F6418765A40B68FCB6E1C01354065726A6718765A40D20C9876200135408F39CFD817765A4078094E7D20013540853EFD0C14765A40E37789A020013540CEE2C5C210765A40D168BCBE200135402D0208C410765A40D6F1A9AD220135401508F13710765A40536FB2B2220135405814C0DE0E765A40A1681EC022013540
65	way/1206671084	D9	university	0106000020E610000001000000010300000001000000160000002EC6C03A0E765A402C9ACE4E06013540ABFEAD090E765A402695DF58060135404C101A660D765A40BB82C87D06013540FF16AE580D765A40DBA7E3310301354082F865D50C765A40C9981650030135405F5095A50C765A40C393275A030135404DE83FB50B765A40F878D78F03013540B91160A20B765A40954F45E0FE003540BAEC212B09765A404209336DFF003540B4D0292309765A40B4F85E8DFD0035400879985107765A40CBC463F5FD0035408E13701901765A4024946357FF003540A0504F1F01765A401D5B2ACA000135407CED992501765A40E198654F020135406B9C4D4700765A40C37FBA8102013540E9EEDF61FF755A40A5660FB402013540AD1B4A48FF755A40DE077B6EFC0035406627CD30FF755A4094DE37BEF6003540110F72280D765A40C56E449CF300354088B59D5B0D765A4036B79D11000135405E3354200E765A40FACCFEE5FF0035402EC6C03A0E765A402C9ACE4E06013540
66	way/1206943180	ADCBook	retail	0106000020E61000000100000001030000000100000005000000BFCC1C3721765A4018BFDF1E3A013540DDFCD01621765A4009BF79162901354024EB15BB22765A40D3D9C9E028013540771783E222765A408FDBD4E539013540BFCC1C3721765A4018BFDF1E3A013540
67	way/1207215774		university	0106000020E610000001000000010300000001000000080000002CEA3823EF755A403D62F4DC420135401AAD591DEF755A40D4EBBBC73E01354009707A17EF755A400007488F3A0135406E94AB0EEF755A40EBAE473C34013540685E0EBBEF755A40F1B3363234013540CD3A8842F0755A40CE3978263401354055F08057F0755A40CCEEC9C3420135402CEA3823EF755A403D62F4DC42013540
68	way/1207215776		yes	0106000020E6100000010000000103000000010000000600000001E951A7F2755A404C1F155A31013540DFBF1EB8EF755A40DB070F89310135402CA281B3EF755A4006DBE3E02D013540D1782288F3755A40D7FA22A12D0135408396BF8CF3755A4082A8A0473101354001E951A7F2755A404C1F155A31013540
69	way/1207215777	\N	yes	0106000020E61000000100000001030000000100000005000000D1782288F3755A40D7FA22A12D0135402CA281B3EF755A4006DBE3E02D013540E5C40DAEEF755A40B5C01E1329013540BF3B4382F3755A40D9DEB8D628013540D1782288F3755A40D7FA22A12D013540
70	way/1211287037	Nhà Trung tâm Phục vụ Tổng hợp Bách khoa	university	0106000020E6100000010000000103000000010000000D000000EB0A6C8434765A406317FB81610135402D8A688533765A40735996F9580135400A4158D732765A40F64B1F155A0135409F31DD3532765A40AB7E00AD5401354034F44F7031765A40C25E72ED55013540ED1978A430765A4078C59D1C4F0135409E2E41FC32765A40BCAC2E4C4B0135407B3EB95C33765A405743E21E4B013540390774CB33765A40B6A73F564B01354056C15E1734765A40CD2B8D4E4C0135404ACE893D34765A40A37895B54D0135409D50E33936765A405E7AA0BA5E013540EB0A6C8434765A406317FB8161013540
71	way/1213647549	Phòng thí nghiệm Kỹ thuật in	university	0106000020E61000000100000001030000000100000005000000314C5C7D2B765A40F1DF72ABD60035406DDD729A2A765A4090831266DA003540FEEB81FB26765A4008832161CE0035408CBAD6DE27765A4069DF81A6CA003540314C5C7D2B765A40F1DF72ABD6003540
72	way/1214776359	\N	yes	0106000020E6100000010000000103000000010000000A0000008AE4D0C721765A4002B62858880135400706B58421765A4055B4835B880135409CAE827321765A40828A4FA676013540068D4FB722765A403491E398760135403C2DE4B622765A40F94A20257601354059E7CE0223765A40A64CC521760135409BBF531223765A4069CFC023850135406567768222765A40924E6E2585013540B965D18522765A40313AC54F880135408AE4D0C721765A4002B6285888013540
73	way/1219506439	Căng tin B5-9	yes	0106000020E610000001000000010300000001000000050000000E23CED435765A408C97B89F9D0135403EA76ACC35765A405B327D6594013540E9407B9A38765A40F0C3414294013540B9BCDEA238765A4021297D7C9D0135400E23CED435765A408C97B89F9D013540
74	way/1219506442	\N	yes	0106000020E61000000100000001030000000100000007000000D3895F0C40765A4032827CBF87013540BC197FEC3F765A40C19EC0858601354015C1A49D3F765A4063A2F77C83013540BCD7FFEF3E765A408B7C4DC57C013540E5677E9040765A4092A1197A7A013540FC19DEAC41765A400F289B7285013540D3895F0C40765A4032827CBF87013540
75	way/1219506443	\N	yes	0106000020E610000001000000010300000001000000060000006BEB4C463A765A409FE8BAF08301354015C1A49D3F765A4063A2F77C83013540BC197FEC3F765A40C19EC08586013540E099756B3E765A40D90EA1A586013540E868554B3A765A40A3E13900870135406BEB4C463A765A409FE8BAF083013540
76	way/1219506445	Trung tâm đào tạo thực hành ĐTVT	university	0106000020E610000001000000010300000001000000050000000B1F5BE03C765A40C666ECF07C01354070438CD73C765A402853BB157801354063A93F0C3E765A403A6288F777013540FE840E153E765A40D875B9D27C0135400B1F5BE03C765A40C666ECF07C013540
77	way/1228585405	\N	yes	0106000020E610000001000000010300000001000000070000000A455FE6E0755A4082CEFF0648013540F997EEBFDF755A40A648BE12480135408E57C5C0DF755A40AB611AE148013540F3226EA9DE755A40A55C2BEB48013540A02413A6DE755A405AA3795B4401354081A66FE3E0755A40B9ABB24A440135400A455FE6E0755A4082CEFF0648013540
78	way/1236403189	\N	yes	0106000020E610000001000000010300000001000000050000002244431031765A4033B044566D013540A5C63A0B31765A40B83EAC376A013540D95A5F2434765A40E26135F16901354056D8672934765A4087527B116D0135402244431031765A4033B044566D013540
79	way/1236403193	\N	yes	0106000020E6100000010000000103000000010000000800000060CD5C3B2C765A40C9C6832D76013540C0EC9E3C2C765A40C8A6A66E7801354085F12E722A765A40BC9CC88278013540F03158712A765A40BEBCA54176013540088893452B765A40ED40423976013540B48938422B765A402CE79CE96F0135400DCF01382C765A4032EC8BDF6F01354060CD5C3B2C765A40C9C6832D76013540
80	way/1236403194	\N	yes	0106000020E610000001000000010300000001000000080000009DA9C6012A765A403B3AAE4676013540F03158712A765A40BEBCA5417601354085F12E722A765A40BC9CC88278013540FCC808032A765A40391AD1877801354032DF669629765A40B697D98C7801354074A0E29329765A407C71F3D7750135409DA9C6012A765A40FFF3EAD2750135409DA9C6012A765A403B3AAE4676013540
81	way/1236403195	\N	yes	0106000020E6100000010000000103000000010000000500000001F9122A38765A40B7195D948F0135401F57D92D38765A40B5C5353E93013540D249004837765A40D83FF449930135407F4BA54437765A40DA931BA08F01354001F9122A38765A40B7195D948F013540
82	way/1236403196	\N	yes	0106000020E610000001000000010300000001000000050000002B3064752B765A409759DF1B9E0135403D563A692B765A400F59EE1692013540013851A62C765A4044E2790492013540EF117BB22C765A40CDE26A099E0135402B3064752B765A409759DF1B9E013540
83	way/1267322211	\N	yes	0106000020E61000000100000001030000000100000014000000BBDBAB45FA755A40815B77F35401354068F45954FA755A40A5315A4755013540D9507B5BFA755A401601A9A855013540B0D1CD59FA755A40DACE520D56013540B6D6BC4FFA755A40F89F466B56013540801F1F3EFA755A40747973B856013540CDEA7827FA755A4080DF75EC56013540FD570C0DFA755A40C8D3F20357013540626534F2F9755A4021D73CFD56013540C8725CD7F9755A40BC6DF0CF56013540745DF8C1F9755A406913718456013540F1C3F7B4F9755A40CEC47421560135409EC59CB1F9755A40397B67B45501354045C252B8F9755A40CEB00749550135401B5AAEC8F9755A40DB5EC1EC540135402DAE96E0F9755A4081FF52AB5401354027C0B0FCF9755A406A8F728B54013540C2B28817FA755A40E70C7B90540135403326B330FA755A40527BB6B354013540BBDBAB45FA755A40815B77F354013540
84	way/1267842585	B13b	dormitory	0106000020E610000001000000010300000001000000050000000B2593533B765A405EF23FF9BB01354041C527533B765A408B9D3AA0B60135400D20D7E143765A40E4A08499B60135400D20D7E143765A40E17437F4BB0135400B2593533B765A405EF23FF9BB013540
85	way/1272194477	\N	yes	0106000020E61000000100000001030000000100000005000000B41F292243765A4024366964A1013540EAC2595B42765A40C52D3075A10135400205285742765A408B074AC09E01354001028C1D43765A40EA0F83AF9E013540B41F292243765A4024366964A1013540
86	way/1272194478	Nhà tôn	yes	0106000020E610000001000000010300000001000000060000000D20D7E143765A4018546529A3013540B34703D344765A4026E6B4029E013540366B3A4C45765A401F09A0BD9F0135402A615C6045765A40DDF934DDA10135406C5386BB44765A40112F9974A50135400D20D7E143765A4018546529A3013540
87	way/1272194483		yes	0106000020E610000001000000010300000001000000050000006DF1DF722B765A406D6C1BEB8701354084BA48A12C765A402073AFDD87013540D7B8A3A42C765A40B1EC93ED8D013540C0EF3A762B765A40FFE5FFFA8D0135406DF1DF722B765A406D6C1BEB87013540
88	way/1272194484	\N	yes	0106000020E6100000010000000103000000010000000500000055223FD12B765A40477CDDD8A2013540EF2884C42C765A40D608B3BFA20135404227DFC72C765A40AFD2382FA9013540675F1ED72B765A402C504134A901354055223FD12B765A40477CDDD8A2013540
89	way/1274073657	\N	yes	0106000020E61000000100000001030000000100000005000000F5752A2A2C765A407C540D0C6A0135409DEB45FE2A765A40CA4D79196A013540D890C9F32A765A40E835D1425D01354025FAC6212C765A40DB53CD075F013540F5752A2A2C765A407C540D0C6A013540
90	way/1294882996	\N	yes	0106000020E610000001000000010300000001000000050000005A01CF0715765A406C729DEBA00135407E64840115765A40AB741CE49A01354089230F4416765A40E0FDA7D19A01354066C0594A16765A40A2FB28D9A00135405A01CF0715765A406C729DEBA0013540
91	way/1300438864	\N	grandstand	0106000020E61000000100000001030000000100000005000000E0A7058A33765A40B4BE92F5E500354001DF6DDE38765A4060F6FC7ACF003540E29414B339765A409417F439D2003540C15DAC5E34765A40E8DF89B4E8003540E0A7058A33765A40B4BE92F5E5003540
92	way/1445974100		yes	0106000020E61000000100000001030000000100000005000000D19673292E765A4013CCE20F500135400046860B2F765A408487C4984F01354011DF89592F765A40218F858D57013540E22F77772E765A40D952510658013540D19673292E765A4013CCE20F50013540
93	way/1458203536	Trường Cao đẳng nghề Bách Khoa	College	0106000020E6100000010000000103000000010000000900000082F634713C765A40B26FDD83C6003540220505943C765A40A7ADB607C60035405E0311983D765A406DBB1AEAC1003540E6CF12BF3D765A40D310FA3EC1003540F6B52E3542765A403C90AB47D0003540790A140C42765A4060C2B2E3D0003540E5DAABEA40765A40289D4830D5003540BB2DECC440765A40A4D299C5D500354082F634713C765A40B26FDD83C6003540
94	way/1458203537		yes	0106000020E61000000100000001030000000100000005000000E5DAABEA40765A40289D4830D5003540790A140C42765A4060C2B2E3D0003540CC1940AE43765A405DF28986D60035407FDE54A442765A409C4539E2DA003540E5DAABEA40765A40289D4830D5003540
95	way/1458203538		yes	0106000020E61000000100000001030000000100000005000000220505943C765A40A7ADB607C60035401D3460353B765A405693F139C10035407690323D3C765A408D148035BD0035405E0311983D765A406DBB1AEAC1003540220505943C765A40A7ADB607C6003540
96	way/1458203539		yes	0106000020E610000001000000010300000001000000070000005F2926CA39765A40455C4AA7BF003540A383E45336765A408C8F053BB400354055455D1036765A4038013C58B50035408C193CA734765A40A6530DB1B000354061C2685636765A400860B994A90035401D3460353B765A407D59DAA9B90035405F2926CA39765A40455C4AA7BF003540
97	way/1458203540	college5_BachKhoaHaNoi stories 3	yes	0106000020E610000001000000010300000001000000050000009F31DD3532765A4070992E1FA4003540E062EA5333765A4097F782609F0035405CF1C3F734765A405E42AACDA400354080B6D5AC33765A400F098442A90035409F31DD3532765A4070992E1FA4003540
98	way/1458203541	Trung tâm đào tạo liên tục	College	0106000020E610000001000000010300000001000000090000002874A8F031765A40A6924B2DA5003540DD30C0F42C765A40D2D8A898940035400107A3482D765A40FC8BA0319300354024DAE9622E765A401CE5057D8E003540476BB1802E765A40E7A331FF8D0035409ECF807A33765A40CDC8C5BD9E003540E062EA5333765A4097F782609F0035409F31DD3532765A4070992E1FA40035402874A8F031765A40A6924B2DA5003540
99	way/1458203542		yes	0106000020E610000001000000010300000001000000050000000107A3482D765A40FC8BA03193003540A21BABDE2B765A408DB454DE8E003540250E34FA2C765A409CA2C8FF8900354024DAE9622E765A401CE5057D8E0035400107A3482D765A40FC8BA03193003540
\.


--
-- Data for Name: landscape_layer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.landscape_layer (id, type, geom) FROM stdin;
0	grass	0103000020E610000001000000070000001D7233DC00765A40D3B7713040013540A0F42AD700765A40BD5301F73C013540EED68DD200765A406B6116DA390135403F98CA9104765A40C5083C8B3901354022CA726D03765A40745314F93F0135403469AE2E02765A400F46EC13400135401D7233DC00765A40D3B7713040013540
1	grass	0103000020E610000001000000070000001D4AFE710C765A408606BD923F0135406616A1D80A765A40C8F54AB43F0135404E9253E009765A40E56A1ACA3F013540D28DB0A808765A40EE87E98C39013540EEAE58680C765A40482F0F3E390135406B2C616D0C765A406A9D5D633C0135401D4AFE710C765A408606BD923F013540
2	grass	0103000020E6100000010000000500000023CD6960F5755A402F4DB62682013540FA4DBC5EF5755A4047DD730580013540B85B9203F6755A40A1E0BDFE7F013540E1DA3F05F6755A40885000208201354023CD6960F5755A402F4DB62682013540
3	grass	0103000020E6100000010000000F000000CA9B0D43F5755A40C3352D67A501354025805138F1755A40E1AAFC7CA50135401F4D501EF1755A40FA5C120C8C0135405F2DD21FF5755A4053605C058C013540DCAADA24F5755A40517CC6CF900135405FFFBFFBF4755A4062E7B7F9900135406B685E69F4755A4091370A5A9201354077FF0EFBF3755A4090BB0853940135405AA4E430F3755A40552D8E6F9401354036412F37F3755A4003441C469C013540EE601FF8F3755A4080C1244B9C013540837C1A41F4755A4044FF5FD09D0135407D186BC9F4755A40A83462669F013540B85E2E3DF5755A4090D8EE1EA0013540CA9B0D43F5755A40C3352D67A5013540
4	grass	0103000020E6100000010000000F00000070F14B58F6755A40CF3F0B53A5013540C9F49551F6755A4037D5A425A001354094F540D0F6755A40DE19129C9F0135402E895869F7755A402CEBA3F89D013540DBFD2AC0F7755A4009490B3C9C013540699E6D7FF8755A403FD296299C013540A543F174F8755A406D8901B793013540C38D4AA0F7755A40678412C1930135405290E91AF7755A40927FC1C9910135400B293FA9F6755A40DF64C0FE9001354017D7F84CF6755A400327367A900135404C778D4CF6755A40B86D84EA8B013540863B1746FA755A409BF8B4D48B0135408C6E1860FA755A4040571124A501354070F14B58F6755A40CF3F0B53A5013540
5	grass	0103000020E610000001000000050000009CF86A47F1755A40093B2064B4013540859F9339F1755A40FEEB81FBA60135402F922C16F5755A40C201E3CFA60135407D8B9823F5755A40AAD6C22CB40135409CF86A47F1755A40093B2064B4013540
6	grass	0103000020E610000001000000050000007C6E579EF6755A40B6E0A018B401354058F49892F6755A40750877C2A6013540EB8D5A61FA755A40871744A4A60135403887C66EFA755A40577C43E1B30135407C6E579EF6755A40B6E0A018B4013540
7	grass	0103000020E610000001000000070000000E107118F1755A407E13549E8A013540D253E410F1755A40F496619280013540CB1AAB83F2755A407D1E488380013540781C5080F2755A405B40683D7C0135406B37B00BF5755A4097CEE2207C013540FAF19716F5755A406CA862748A0135400E107118F1755A407E13549E8A013540
8	grass	0103000020E610000001000000070000008217224CF6755A40D111AFA18A013540527C7C42F6755A40FCDB0A067C01354027220DB8F8755A40BBEC7CE47B01354010E03EBCF8755A405F4D54258001354062C1583AFA755A4041D8840F80013540271CD544FA755A40E3207C838A0135408217224CF6755A40D111AFA18A013540
9	grass	0103000020E61000000100000007000000C9A60128EB755A40E24856348C0135402C184B47EF755A40E2EC31EC8B0135409786866AEF755A4047EC6EF9A301354087F9F202EC755A40D6D46828A401354028C3A7EFEB755A40390CE6AF9001354094066D28EB755A403307F7B990013540C9A60128EB755A40E24856348C013540
10	grass	0103000020E6100000010000000D000000A12534EEF2755A40D44A7C49BE013540B36213F4F2755A4034A4E59BC80135402C9FE579F0755A40581EA4A7C8013540DBC93BE2EB755A40769373BDC8013540460A65E1EB755A402459D130C6013540A5886764EB755A4077572C34C601354011B28751EB755A4084786EEBB801354082F79F46EB755A4018A5958CAD01354075EA2521EC755A40CBAB297FAD01354022ECCA1DEC755A40AFE6A507AA013540A9C36570EF755A4020FEABD8A901354002F5C18DEF755A403FB9B76CBE013540A12534EEF2755A40D44A7C49BE013540
11	grass	0103000020E61000000100000008000000CFF34CD4F7755A40935BEE27BE0135406CB98ECCFE755A407BEB0D08BE0135406CB98ECCFE755A4018833DDCC4013540AE974B4FFD755A40BF7FF3E2C40135400DB78D50FD755A40A65FC724C8013540D9226937FA755A40F3583332C801354022F2A7D7F7755A4017D3F13DC8013540CFF34CD4F7755A40935BEE27BE013540
12	grass	0103000020E6100000010000000700000040081225EB755A404315489A8901354076A8A624EB755A40E1F725D181013540744012F6ED755A409A03A9B981013540C22275F1ED755A40444C89247A0135409D5D633CEF755A406ECB36267A013540D919F043EF755A4043B923528901354040081225EB755A404315489A89013540
13	grass	0103000020E610000001000000050000009E4319AAE2755A40FC7A74D99E013540B65A71BBE1755A4073F38DE89E013540511F37B2E1755A4048EF65EC950135406EA873A0E2755A40FBF5F9DE950135409E4319AAE2755A40FC7A74D99E013540
14	grass	0103000020E610000001000000050000009E9F3DF2E2755A40FC7A74D99E0135404485EAE6E2755A40CB715DE7950135401399B9C0E5755A40BF0B5BB395013540371378CCE5755A401A941FA79E0135409E9F3DF2E2755A40FC7A74D99E013540
15	grass	0103000020E61000000100000005000000160A229CE0755A4014EB54F99E0135409370218FE0755A4084D90418960135402D605D70E1755A406664350296013540877AB07BE1755A40C7F1E8EB9E013540160A229CE0755A4014EB54F99E013540
16	grass	0103000020E610000001000000050000009F91088DE0755A40F0C34142940135402819EF7DE0755A40D365D6F786013540C278BC7FE2755A40DF6FB4E386013540E5F27A8BE2755A4002D30E24940135409F91088DE0755A40F0C3414294013540
17	grass	0103000020E61000000100000005000000BCE6FAE3E2755A4008D8FD1994013540F78B7ED9E2755A40A98A04AE860135407F219A2FE5755A400E982C9386013540437C163AE5755A409764D30094013540BCE6FAE3E2755A4008D8FD1994013540
18	grass	0103000020E610000001000000050000002BDB87BCE5755A40608A17B0890135405B5F24B4E5755A40B78CE5A782013540D62945E1E9755A400B2F1C6382013540A6A5A8E9E9755A40B42C4E6B890135402BDB87BCE5755A40608A17B089013540
19	grass	0103000020E6100000010000000500000051DDB7B5E0755A4084640113B8013540ECA17DACE0755A404799C3A4AE013540DA8F1491E1755A40FA9F5797AE0135400A2BBA9AE1755A40376B9505B801354051DDB7B5E0755A4084640113B8013540
20	grass	0103000020E61000000100000005000000CEB348C9E1755A406CF420F3B701354033D879C0E1755A40D020AA95AE013540985533C6E2755A4083273E88AE013540333102CFE2755A401FFBB4E5B7013540CEB348C9E1755A406CF420F3B7013540
21	grass	0103000020E61000000100000005000000449CF3F8E2755A40CCFC59E2B7013540742090F0E2755A40B3ABDA7FAE013540A26AAADDE5755A401EBEF15AAE01354073E60DE6E5755A40618E1EBFB7013540449CF3F8E2755A40CCFC59E2B7013540
22	grass	0103000020E610000001000000050000002CEADD69FC755A401A417452A9013540AE6CD564FC755A4083AE3374A201354090D72890FE755A403CBAB65CA20135400D553195FE755A40D34CF73AA90135402CEADD69FC755A401A417452A9013540
23	grass	0103000020E61000000100000005000000370BC567FC755A40312CDA77A0013540F02D5162FC755A409A99999999013540D198A48DFE755A4052A51C82990135404E16AD92FE755A40E9375D60A0013540370BC567FC755A40312CDA77A0013540
24	grass	0103000020E610000001000000050000006D945055FC755A401C83A9C18F013540F0164850FC755A4084F068E388013540D1819B7BFE755A40677B99CD880135404EFFA380FE755A40FE0DDAAB8F0135406D945055FC755A401C83A9C18F013540
25	grass	0103000020E610000001000000050000006D945055FC755A40E5187F9186013540F0164850FC755A404E863EB37F013540D1819B7BFE755A400692C19B7F0135404EFFA380FE755A409D24027A860135406D945055FC755A40E5187F9186013540
26	grass	0103000020E6100000010000000F0000002D49F9A4EE755A4013656F29E7013540AF3E1EFAEE755A4085F87601E5013540AFB14B54EF755A4032D2414DE30135401477BCC9EF755A406E4C4F58E20135403231A715F0755A40F81BEDB8E1013540CC37EC08F1755A400ABB287AE001354001D5E4CEF1755A4046ED7E15E0013540AF2DF2A1FA755A40ECA17DACE00135407F8FB05EFB755A4016359886E10135407FEBD4A6FB755A40E5C46867E2013540B5FE9600FC755A4015B9967FE3013540674A4629FC755A40AE8B91DBE5013540D2A1783AFC755A4023545F4CE9013540C7246DF4FB755A4053D8FB43E90135402D49F9A4EE755A4013656F29E7013540
27	grass	0103000020E61000000100000006000000CF520D56F7755A4059B78B7AD20135403A933655F7755A407E512745D0013540046CAC6903765A402AF7A7F9CF013540638BEE6A03765A40DCDD5E2DD20135406A7F0CC201765A40D6D86F37D2013540CF520D56F7755A4059B78B7AD2013540
28	grass	0103000020E6100000010000000600000089F7D2CAF3755A402933EF82D201354004745FCEEC755A401D291197D2013540B8FC2C3BE9755A40172422A1D2013540EE9CC13AE9755A40B93BC670D0013540BF9767CAF3755A40F5C94054D001354089F7D2CAF3755A402933EF82D2013540
29	grass	0103000020E610000001000000050000002DD791D90F765A40E8E390C316013540A538A2D60F765A40A477859911013540DF782DD711765A400380BE8811013540327788DA11765A4048ECC9B2160135402DD791D90F765A40E8E390C316013540
30	grass	0103000020E610000001000000050000003E192D5107765A4057F9AFBD6001354020BB664D07765A405F52C6095D0135401F3F654609765A409BE040ED5C01354007FD964A09765A4069087D9F600135403E192D5107765A4057F9AFBD60013540
31	grass	0103000020E61000000100000006000000E88F1FE0FF755A4016A58460550135404042DEBC02765A40D4B5F63E5501354019969A9809765A4004DE6EEE540135409613A39D09765A40CC84BAA35A0135409BADBCE4FF755A4007CB7D175B013540E88F1FE0FF755A4016A5846055013540
32	grass	0103000020E610000001000000050000004750A15F00765A400A5C68F86001354029F2DA5B00765A403B342C465D013540F3D5445502765A4077C2A6295D01354011340B5902765A4046EAE2DB600135404750A15F00765A400A5C68F860013540
33	grass	0103000020E61000000100000005000000BD0402F802765A40287513C660013540346612F502765A406BB8C83D5D013540794B83EC06765A40064F7C105D01354002EA72EF06765A40C30BC79860013540BD0402F802765A40287513C660013540
34	grass	0103000020E6100000010000000D0000000E1C8645FB755A4054C4E9245B013540736B2D27FC755A405133FF43550135406C43C538FF755A40B13B383355013540D17EFF41FF755A4007CB7D175B013540138BCEE8FD755A40DD4BD0155B013540135DBCC4FD755A40C66B5ED5590135407E41C17BFD755A40EAD1AF08590135400168942EFD755A4061EEA4CF58013540EA9B8FC6FC755A40B5ECFFD258013540FC654172FC755A40D81E076F590135401463F437FC755A403136BE405A013540DE944D14FC755A4054C4E9245B0135400E1C8645FB755A4054C4E9245B013540
35	grass	0103000020E610000001000000140000003D3B2A48FD755A4037F3F5C65A013540C0EB3367FD755A401F3B5E375B01354055C2137AFD755A40487254C95B013540D23F1C7FFD755A40E921646A5C013540A2A47675FD755A4036D318085D0135405BB0F95DFD755A40650FFE8F5D0135404340193EFD755A40AC5F9FEF5D0135404F33EE17FD755A40B8C5A1235E0135409CE73EEFFC755A403543AA285E01354049BBD1C7FC755A4023D8B8FE5D01354008CC43A6FC755A40AC037BA75D0135402B18F08DFC755A40CAC0012D5D013540A87EEF80FC755A40CB08B99C5C013540A87EEF80FC755A40FBD40C045C01354061B8848DFC755A40FB1CC4735B013540314BF1A7FC755A4072DD94F25A013540317903CCFC755A40D289A9995A01354043E4F4F5FC755A40131D13735A013540B46E2821FD755A408A952C825A0135403D3B2A48FD755A4037F3F5C65A013540
36	grass	0103000020E610000001000000170000005C01857AFA755A40A7B4595073013540D4B0845AF8755A40369D537F730135405D0A5927F8755A4060C0DC38730135406F192609F8755A40DD29786572013540ABD5B210F8755A406DA2E073710135405686CCF0FA755A40116DC7D45D013540CC858032FC755A40A6FE8BB15D01354002542756FC755A4053149E865E0135405B9C8C85FC755A40A6CA411A5F0135402B5D0BC4FC755A409A1C88765F01354090F46915FD755A405E8E0D935F013540D82D0263FD755A407CA7B8605F01354055F0259EFD755A4094032CA85E0135406C6006BEFD755A40AC5F9FEF5D0135409CFBABC7FD755A4041953F845D013540309E4143FF755A407D23BA675D0135404EFC0747FF755A40104DEA1560013540F5296CABFE755A40BD4E8F1260013540C7832D76FB755A40A53AD33A6001354038E04E7DFB755A406BC14131680135403887C66EFA755A40B9BAAD3E6801354009032A77FA755A402BB35252710135405C01857AFA755A40A7B4595073013540
37	grass	0103000020E6100000010000000500000042CD902A0A765A407431BC4857013540B92EA1270A765A407080F4A8530135409ADB734F0D765A40B2135E8253013540EDD9CE520D765A40DF43D3235701354042CD902A0A765A407431BC4857013540
38	grass	0103000020E610000001000000090000002DBFC238EE755A40D425885F56013540866CC5A3F9755A40ECDD1FEF55013540B0EB72A5F9755A40F10AE995570135400042DAB5F3755A40DD0C929966013540FAF7CF89F3755A4001E374ED660135402B7F08BBF2755A40D763C7EB66013540F5995885F2755A40D707A3A366013540749C363EEE755A4050CB6A15580135402DBFC238EE755A40D425885F56013540
64	tree	0101000020E6100000637C98BDEC755A40E7A6727F9A013540
65	tree	0101000020E6100000637C98BDEC755A400751082EA0013540
39	grass	0103000020E610000001000000060000000C0ADEEBFF755A4028918EBCBD013540DBECFE6703765A407B8FE9BFBD013540108D936703765A408F0FC4C3C5013540774A07EBFF755A403C1169C0C501354042AA72EBFF755A4018833DDCC40135400C0ADEEBFF755A4028918EBCBD013540
40	grass	0103000020E610000001000000050000006AA16472EA755A40C6D166E613013540AC62E06FEA755A406E92D5631101354040D763C7EB755A40A41B615111013540FE15E8C9EB755A40FC5AF2D3130135406AA16472EA755A40C6D166E613013540
41	grass	0103000020E610000001000000050000005753A3A110765A40E7F39BD3760135405753A3A110765A40B2E611ED74013540E56613BB11765A40B2E611ED74013540E56613BB11765A40E7F39BD3760135405753A3A110765A40E7F39BD376013540
42	grass	0103000020E610000001000000050000001AA8E73812765A40E7F39BD3760135401AA8E73812765A40B2E611ED74013540FC43E9C113765A40B2E611ED74013540FC43E9C113765A40E7F39BD3760135401AA8E73812765A40E7F39BD376013540
43	grass	0103000020E61000000100000005000000CC327A2414765A40E7F39BD376013540CC327A2414765A40B2E611ED7401354037E3344415765A40B2E611ED7401354037E3344415765A40E7F39BD376013540CC327A2414765A40E7F39BD376013540
44	grass	0103000020E610000001000000050000005753A3A110765A40196547F47C0135405753A3A110765A40E557BD0D7B013540E56613BB11765A40E557BD0D7B013540E56613BB11765A40196547F47C0135405753A3A110765A40196547F47C013540
45	grass	0103000020E610000001000000050000001AA8E73812765A40196547F47C0135401AA8E73812765A40E557BD0D7B013540FC43E9C113765A40E557BD0D7B013540FC43E9C113765A40196547F47C0135401AA8E73812765A40196547F47C013540
46	grass	0103000020E61000000100000005000000CC327A2414765A40196547F47C013540CC327A2414765A40E557BD0D7B01354037E3344415765A40E557BD0D7B01354037E3344415765A40196547F47C013540CC327A2414765A40196547F47C013540
47	grass	0103000020E61000000100000005000000514EB4AB10765A408FDFDBF467013540514EB4AB10765A405BD2510E66013540DF6124C511765A405BD2510E66013540DF6124C511765A408FDFDBF467013540514EB4AB10765A408FDFDBF467013540
48	grass	0103000020E6100000010000000500000014A3F84212765A408FDFDBF46701354014A3F84212765A405BD2510E66013540F63EFACB13765A405BD2510E66013540F63EFACB13765A408FDFDBF46701354014A3F84212765A408FDFDBF467013540
49	grass	0103000020E61000000100000005000000C62D8B2E14765A408FDFDBF467013540C62D8B2E14765A405BD2510E6601354031DE454E15765A405BD2510E6601354031DE454E15765A408FDFDBF467013540C62D8B2E14765A408FDFDBF467013540
50	grass	0103000020E61000000100000005000000C62D8B2E14765A405D6E30D461013540C62D8B2E14765A402861A6ED5F01354031DE454E15765A402861A6ED5F01354031DE454E15765A405D6E30D461013540C62D8B2E14765A405D6E30D461013540
51	grass	0103000020E6100000010000000500000014A3F84212765A405D6E30D46101354014A3F84212765A402861A6ED5F013540F63EFACB13765A402861A6ED5F013540F63EFACB13765A405D6E30D46101354014A3F84212765A405D6E30D461013540
52	grass	0103000020E61000000100000005000000514EB4AB10765A405D6E30D461013540514EB4AB10765A402861A6ED5F013540DF6124C511765A402861A6ED5F013540DF6124C511765A405D6E30D461013540514EB4AB10765A405D6E30D461013540
53	grass	0103000020E61000000100000005000000519907550F765A406437D8405F0135402E1F49490F765A40BDD584FE5301354033C577BD0F765A4017D9CEF753013540573F36C90F765A40BD3A223A5F013540519907550F765A406437D8405F013540
54	grass	0103000020E6100000010000000500000093718C640F765A40CA56F20C75013540F895BD5B0F765A40D12A8E5E680135409F1CAACE0F765A4054AD85596801354039F878D70F765A40775897097501354093718C640F765A40CA56F20C75013540
55	grass	0103000020E61000000100000007000000CE44227E0F765A406A543B1E8E013540C30C326E0F765A40C6C210397D0135408DF6D3DA0F765A40494508347D013540B07092E60F765A402F9EE6898C013540269BBC1212765A402F9EE6898C013540BB5A931312765A40C35785178E013540CE44227E0F765A406A543B1E8E013540
56	grass	0103000020E61000000100000005000000BB12DCA312765A402F9EE6898C013540F3F807DB19765A40C42FAB668C013540BD5873DB19765A4005EBEEF08D013540857247A412765A409AD8D7158E013540BB12DCA312765A402F9EE6898C013540
57	grass	0103000020E6100000010000000D00000064065EE10F765A4088E03B36AC013540E4EEE7CC0F765A40703A85F291013540C83B5DEB10765A40703A85F291013540C83B5DEB10765A40ACC1E24D9A013540F0C8F7D514765A4020DA7A019A01354074E06DEA14765A403C43A077A101354048BCA78316765A40685F382BA1013540C8D31D9816765A40ACC1E24D9A013540F0B240821C765A40A80AAB6899013540E086A87915765A402CEF9791B401354048990BAD14765A4024153045B40135402481959814765A4088E03B36AC01354064065EE10F765A4088E03B36AC013540
0	tree	0101000020E6100000DD7DE94809765A40187728AF3A013540
1	tree	0101000020E6100000953B7D4E0B765A40227596B43D013540
2	tree	0101000020E61000007DC800F50B765A40A0127C783B013540
3	tree	0101000020E61000006A7F0CC201765A40ECFF779F3E013540
4	tree	0101000020E610000082209B3F01765A4005D8ECED3B013540
5	tree	0101000020E61000000AE4C8B903765A40C4E85ECC3B013540
6	tree	0101000020E610000036A671B90B765A402D8A688533013540
7	tree	0101000020E6100000426B346F0B765A402D8A688533013540
8	tree	0101000020E61000000C6F7B270B765A405D0E057D33013540
9	tree	0101000020E6100000A7EE25E80A765A40AA07718A33013540
10	tree	0101000020E6100000832F4CA60A765A40030BBB8333013540
11	tree	0101000020E6100000ED8ED66201765A40FDBD141E34013540
12	tree	0101000020E610000047EE44A401765A407A3B1D2334013540
13	tree	0101000020E610000076CE05E401765A4056C15E1734013540
14	tree	0101000020E6100000ACCABE2B02765A40273DC21F34013540
15	tree	0101000020E61000009F05FC7502765A40FDBD141E34013540
16	tree	0101000020E6100000E0F42EDE0F765A403EF262BC41013540
17	tree	0101000020E61000009968EB3B1A765A409799886D41013540
18	tree	0101000020E61000006FD40AD3F7755A400358891E9D013540
19	tree	0101000020E61000001CD6AFCFF7755A40FD49213592013540
20	tree	0101000020E6100000875858CBF8755A4087FA5DD89A013540
21	tree	0101000020E6100000335AFDC7F8755A40CA99379897013540
22	tree	0101000020E6100000E05BA2C4F8755A405BD6581D94013540
23	tree	0101000020E61000000C91D3D7F3755A40984572439D013540
24	tree	0101000020E610000096ED43DEF2755A40EC63AA059B013540
25	tree	0101000020E6100000F50C86DFF2755A402F0384C597013540
26	tree	0101000020E6100000542CC8E0F2755A40C03FA54A94013540
27	tree	0101000020E6100000B99278D4F3755A40BBB6B75B92013540
28	tree	0101000020E61000001900AAB8F1755A402E31E076B2013540
29	tree	0101000020E6100000A13C3D00F3755A402B40CA3E7E013540
30	tree	0101000020E61000004778D6C9F4755A40F5FEF5C07D013540
31	tree	0101000020E61000001FEE8F9CF1755A405E752ED681013540
32	tree	0101000020E6100000B31A5C84F3755A40AECB3A2D89013540
33	tree	0101000020E61000005987A3ABF4755A40AECB3A2D89013540
34	tree	0101000020E610000094F540D0F6755A40546353F87D013540
35	tree	0101000020E6100000F8414C78F8755A40A8A9656B7D013540
36	tree	0101000020E6100000B64C86E3F9755A40D591239D81013540
37	tree	0101000020E61000006A4881AAF6755A400B2F1C6382013540
38	tree	0101000020E61000003AF2F6D6F6755A40D8EEC3E688013540
39	tree	0101000020E610000075C2F0B6F7755A4084F068E388013540
40	tree	0101000020E6100000C8D4B892F8755A40556CCCEB88013540
41	tree	0101000020E6100000BAE067B7F1755A4028D53E1D8F013540
42	tree	0101000020E6100000B075A911FA755A40FB20CB8289013540
43	tree	0101000020E61000004B0C5DE4F9755A4042BFA552A2013540
44	tree	0101000020E610000092E9D0E9F9755A400FE95CF690013540
45	tree	0101000020E6100000B04797EDF9755A400D4D7E3095013540
46	tree	0101000020E6100000A28790A9F1755A4048EF65EC95013540
47	tree	0101000020E61000009805C9F1F9755A409386BFCBB1013540
48	tree	0101000020E61000004EE2BDB4F2755A40C7342E77C1013540
49	tree	0101000020E6100000DA9E6A3EF8755A40626FBD01C1013540
50	tree	0101000020E6100000A4C4AEEDED755A40A6C9D644B0013540
51	tree	0101000020E6100000F7F01B15EE755A40801D49939C013540
52	tree	0101000020E6100000F7D91203EE755A40571124A58F013540
53	tree	0101000020E61000003357618EF9755A40929735B1C0013540
54	tree	0101000020E6100000D2110A5BFD755A40CD25B094C0013540
55	tree	0101000020E6100000E512A2D7FA755A40979C24A7C0013540
56	tree	0101000020E6100000A9818BBAFB755A40F19F6EA0C0013540
57	tree	0101000020E61000003750E09DFC755A404AA3B899C0013540
58	tree	0101000020E6100000101F7D38ED755A403E51233EC1013540
59	tree	0101000020E6100000AAE0A6F5ED755A40C1D31A39C1013540
60	tree	0101000020E610000038AFFBD8EE755A401AD76432C1013540
61	tree	0101000020E6100000FC1DE5BBEF755A4073DAAE2BC1013540
62	tree	0101000020E6100000AED92505F1755A4079DF9D21C1013540
63	tree	0101000020E61000009F3825C5EC755A409C7D2FCF94013540
66	tree	0101000020E61000000A6245B2EC755A4051B010678F013540
67	tree	0101000020E6100000D4426E2BE2755A40CF36925F9A013540
68	tree	0101000020E6100000322BCA5BE4755A400AC50C439A013540
69	tree	0101000020E6100000BCD28D0BE2755A403FC91D3691013540
70	tree	0101000020E6100000E0354305E2755A40AC2F5C678D013540
71	tree	0101000020E6100000DE43786AE4755A403920538891013540
72	tree	0101000020E61000001A000572E4755A40941BA08F8D013540
73	tree	0101000020E6100000385ECB75E4755A405BB9725188013540
74	tree	0101000020E61000004C20802FE0755A40F6FC7ACF92013540
75	tree	0101000020E61000008DE1FB2CE0755A40BDC227428F013540
76	tree	0101000020E610000046048827E0755A40B91160A28B013540
77	tree	0101000020E6100000FE261422E0755A407FD70C1588013540
78	tree	0101000020E61000009F35E444E0755A40AF25E4839E013540
79	tree	0101000020E6100000F8382E3EE0755A40D4AB12769B013540
80	tree	0101000020E61000003AFAA93BE0755A40ACF01DEB98013540
81	tree	0101000020E61000007BBB2539E0755A40ADB4D66196013540
82	tree	0101000020E6100000604A6E5EE6755A407B12D89C83013540
83	tree	0101000020E6100000D7EDFD57E7755A40C90B44AA83013540
84	tree	0101000020E6100000DD346C4AE8755A40C90B44AA83013540
85	tree	0101000020E6100000CA501553E9755A40049ABE8D83013540
86	tree	0101000020E61000002ACF17D6E8755A400EAC996B87013540
87	tree	0101000020E6100000B98F3754E7755A40E48810B287013540
88	tree	0101000020E6100000F2AC495CEC755A40A90716D1C0013540
89	tree	0101000020E6100000F2AC495CEC755A40885D8022BB013540
90	tree	0101000020E61000002E69D663EC755A403E343D72B5013540
91	tree	0101000020E61000009992F650EC755A40F3661E0AB0013540
92	tree	0101000020E610000086D6790AEF755A40CF1DB3A2BC013540
93	tree	0101000020E6100000563BD400EF755A4066A77A8DB8013540
94	tree	0101000020E6100000A9392F04EF755A404481E3D7B4013540
95	tree	0101000020E6100000563BD400EF755A40D505BCCCB0013540
96	tree	0101000020E61000000F4757E9EE755A40E6F91DD48F013540
97	tree	0101000020E6100000748291F2EE755A40E4011BC693013540
98	tree	0101000020E61000000F4757E9EE755A40AC4C423399013540
99	tree	0101000020E6100000748291F2EE755A40EB573A1F9E013540
100	tree	0101000020E61000001D8B1299DE755A40A7EE25E88A013540
101	tree	0101000020E6100000ACFD4234DF755A400F8D38AE90013540
102	tree	0101000020E6100000D0358243DE755A40A2DE420D95013540
103	tree	0101000020E6100000F3DAB639DF755A4034FC02D59A013540
104	tree	0101000020E61000005FF0694EDE755A40619C09979F013540
105	tree	0101000020E6100000FF12A749DF755A40FFC3A74AA5013540
106	tree	0101000020E6100000051B3279DE755A40AE6AA400AC013540
107	tree	0101000020E6100000D5AA025ADF755A4039F306F3B2013540
108	tree	0101000020E6100000514AAD9CE2755A40CC666902A0013540
109	tree	0101000020E6100000CE99A37DE2755A404ED2FC31AD013540
110	tree	0101000020E6100000870A1F5BE0755A401A72C7F6B5013540
111	tree	0101000020E6100000E10D6954E0755A403FF8F5E8B2013540
112	tree	0101000020E610000022CFE451E0755A40173D015EB0013540
113	tree	0101000020E61000006490604FE0755A401801BAD4AD013540
114	tree	0101000020E6100000452FFE11E1755A40EC9D769DB2013540
115	tree	0101000020E6100000C838903FE2755A40AA32E774B4013540
116	tree	0101000020E61000006256DE44E3755A403FB03E79B3013540
117	tree	0101000020E6100000CDEF8F52E4755A403FB03E79B3013540
118	tree	0101000020E61000004FF92180E5755A40FEC0B057B3013540
119	tree	0101000020E61000007FF62345E4755A404E8A45C2AD013540
120	tree	0101000020E61000000A0044B0E0755A40E2F038FBB9013540
121	tree	0101000020E61000008B879C63E5755A40838CDBC3B9013540
122	tree	0101000020E6100000FE37E5C0E1755A40BF767AEFB9013540
123	tree	0101000020E610000027101BD1E2755A40717D0EE2B9013540
124	tree	0101000020E61000009D0FCF12E4755A40FA04F5D2B9013540
125	tree	0101000020E6100000EAB53412FC755A403556AC2BB0013540
126	tree	0101000020E61000007959130BFC755A405A24928DAC013540
127	tree	0101000020E6100000DE7AA8C8FC755A40B6847CD0B3013540
128	tree	0101000020E6100000FCD86ECCFC755A40D20149D8B7013540
129	tree	0101000020E610000013D0E91EFE755A4078FEFEDEB7013540
130	tree	0101000020E6100000F571231BFE755A408600E0D8B3013540
131	tree	0101000020E610000073542415FC755A40153C855CA9013540
132	tree	0101000020E61000000E19EA0BFC755A40C94E8935A6013540
133	tree	0101000020E6100000265BB807FC755A4024021FCDA2013540
134	tree	0101000020E61000001A3AD109FC755A407F4523449E013540
135	tree	0101000020E61000007F5E0201FC755A405DD7D41E9B013540
136	tree	0101000020E6100000CC4065FCFB755A408F0BBDB497013540
137	tree	0101000020E6100000732612F1FB755A401943EF4394013540
138	tree	0101000020E6100000C7246DF4FB755A40D446753A90013540
139	tree	0101000020E61000009789C7EAFB755A400006DDB98B013540
140	tree	0101000020E6100000448B6CE7FB755A40B6B4BF5884013540
141	tree	0101000020E6100000DE4F32DEFB755A40DC82A5BA80013540
142	tree	0101000020E61000008B51D7DAFB755A40251301987C013540
143	tree	0101000020E61000005BB631D1FB755A4075A84B6B78013540
144	tree	0101000020E610000013D38558FD755A40E1E0C1058F013540
145	tree	0101000020E6100000A2B8E34DFE755A4004FF5BC98E013540
146	tree	0101000020E61000004EBA884AFE755A408F4AFB308C013540
147	tree	0101000020E61000002B57D350FE755A40F5BFB74489013540
148	tree	0101000020E61000009680F33DFE755A409F7829D082013540
149	tree	0101000020E610000043B34698FD755A40FEA83C7084013540
150	tree	0101000020E61000001F1FE340FE755A40E67BA1DBA6013540
151	tree	0101000020E61000004FD7C9CFFC755A4094556C27A5013540
152	tree	0101000020E61000001F1FE340FE755A40F7393E5A9C013540
153	tree	0101000020E61000009CFE4701FD755A40D9A491859E013540
154	tree	0101000020E61000001844A4A6DD755A40BEF561BD51013540
155	tree	0101000020E6100000C278BC7FE2755A403509DE9046013540
156	tree	0101000020E6100000924DA896E3755A40E20A838D46013540
157	tree	0101000020E61000009763682BE5755A404113BC7C46013540
158	tree	0101000020E6100000019E59B7E6755A4000242E5B46013540
159	tree	0101000020E610000036F39A0DE8755A40BE34A03946013540
160	tree	0101000020E610000082C3B068DF755A408E85329E52013540
161	tree	0101000020E6100000B7EADF9AE0755A40AC9EDD6B52013540
162	tree	0101000020E61000006FD921FEE1755A40AC9EDD6B52013540
163	tree	0101000020E6100000FDF84B8BFA755A4071B43E4052013540
164	tree	0101000020E6100000C875F810F9755A403B2BB35252013540
165	tree	0101000020E610000022AD8CA1F7755A4005A2276552013540
166	tree	0101000020E61000003491E398F6755A40291CE67052013540
167	tree	0101000020E6100000ACB310D3F4755A407110638852013540
168	tree	0101000020E61000000DAB7823F3755A406506859C52013540
169	tree	0101000020E610000067E20CB4F1755A402F7DF9AE52013540
170	tree	0101000020E6100000A9D7D248F0755A40F9F36DC152013540
171	tree	0101000020E610000056F6B8CAEE755A40C46AE2D352013540
172	tree	0101000020E610000045A80826ED755A40B86004E852013540
173	tree	0101000020E6100000DF180280E3755A4005A2276552013540
174	tree	0101000020E610000091306711E5755A4005A2276552013540
175	tree	0101000020E610000031DDDA78E6755A40B8A8BB5752013540
176	tree	0101000020E610000066602EF3E7755A402FC5B01E52013540
177	tree	0101000020E6100000CA501553E9755A40E2CB441152013540
178	tree	0101000020E6100000F3284B63EA755A406B532B0252013540
179	tree	0101000020E610000027440AAFEE755A4091D26C1E87013540
180	tree	0101000020E61000000F023CB3EE755A4099733ADA82013540
181	tree	0101000020E610000027440AAFEE755A40DD465E317E013540
182	tree	0101000020E61000000F023CB3EE755A40578FA09D78013540
183	tree	0101000020E61000000F023CB3EE755A40CB2E185C73013540
184	tree	0101000020E61000007F582547F0755A409B4E571C73013540
185	tree	0101000020E6100000545D763EF2755A403128D36872013540
186	tree	0101000020E6100000C6E70423E5755A40C922A87576013540
187	tree	0101000020E610000090E51368E6755A40409BC18476013540
188	tree	0101000020E6100000ADCA749EE7755A4005B1225976013540
189	tree	0101000020E6100000BF7D1D38E7755A4083A0489CBA013540
190	tree	0101000020E61000008802C7AFE9755A40FAD0AA3BBB013540
191	tree	0101000020E6100000894D1A59E8755A40EA0A11CBC1013540
192	tree	0101000020E6100000D5EC8156E0755A4028356A74BD013540
193	tree	0101000020E6100000DAD7CB00E1755A40551D28A6C1013540
194	tree	0101000020E6100000E0C215ABE1755A40C5E00621C5013540
195	tree	0101000020E610000098E2056CE2755A40A0466B56C7013540
196	tree	0101000020E6100000F7E7A221E3755A400434B67CC9013540
197	tree	0101000020E6100000DF7426C8E3755A40DF991AB2CB013540
198	tree	0101000020E6100000A3E30FABE4755A40C1F00005CD013540
199	tree	0101000020E6100000CD3AE3FBE2755A400F588341E3013540
200	tree	0101000020E61000009D99057FE4755A40AA1908B8D6013540
201	tree	0101000020E610000076D377C8DE755A4028B7ED7BD4013540
202	tree	0101000020E610000076A565A4DE755A40C091E5C9DA013540
203	tree	0101000020E610000011678F61DF755A408738317FE0013540
204	tree	0101000020E610000041A9AC5CDE755A4036936FB6B9013540
205	tree	0101000020E610000011397D3DDF755A40C11BD2A8C0013540
206	tree	0101000020E61000005A59EC40E7755A404A0048B76F013540
207	tree	0101000020E6100000A1A6F166E8755A407F89D3A46F013540
208	tree	0101000020E6100000B253628DE9755A40B5125F926F013540
209	tree	0101000020E6100000E49E5335E6755A40EBF70EC86F013540
210	tree	0101000020E6100000859C52B9E4755A4032EC8BDF6F013540
211	tree	0101000020E6100000A4175A42E3755A4079E008F76F013540
212	tree	0101000020E6100000A462ADEBE1755A409755D80C70013540
213	tree	0101000020E61000003A28BC5FE0755A4008C9022670013540
214	tree	0101000020E61000009F1EDB32E0755A40959C137B68013540
215	tree	0101000020E610000035ED629AE9755A4030D7A20568013540
216	tree	0101000020E610000065D35B4DE8755A40A74FBC1468013540
217	tree	0101000020E6100000AEE419EAE6755A4071C6302768013540
218	tree	0101000020E6100000C65A327DE5755A4012BEF73768013540
219	tree	0101000020E6100000F66E3D54E4755A408936114768013540
220	tree	0101000020E6100000D9E89C9FE2755A40A7ABE05C68013540
221	tree	0101000020E61000002211644EE1755A401E24FA6B68013540
222	tree	0101000020E61000009F7AFF7AE0755A40282D5C5661013540
223	tree	0101000020E61000005C936E4BE4755A40A54E401361013540
224	tree	0101000020E61000000911154FE2755A4010BD7B3661013540
225	tree	0101000020E61000006FB72407EC755A407A5C0AFE6D013540
226	tree	0101000020E6100000C632FD12F1755A40396D7CDC6D013540
227	tree	0101000020E610000074F85A86EE755A40DA6443ED6D013540
228	tree	0101000020E6100000D44E8358EC755A404EA8966368013540
229	tree	0101000020E6100000D9EE7959EE755A4006B4194C68013540
230	tree	0101000020E610000025EA059FE6755A40AAAF535161013540
231	tree	0101000020E61000002A8D98D9E7755A40B6B9313D61013540
232	tree	0101000020E6100000A6BF4D35E9755A409944622761013540
233	tree	0101000020E6100000B72407ECEA755A40FEF565C460013540
234	tree	0101000020E610000075B6DB89ED755A40C30BC79860013540
235	tree	0101000020E6100000994DDB1AEC755A400A0044B060013540
236	tree	0101000020E61000009FB18A92EB755A406DC438245A013540
237	tree	0101000020E610000052256F25E0755A40197E26B15A013540
238	tree	0101000020E6100000412553AAE9755A40BABDA4315A013540
239	tree	0101000020E6100000CE0F6D11E2755A40A80AFC975A013540
240	tree	0101000020E610000038EB9D1BE4755A400D18247D5A013540
241	tree	0101000020E61000000D94CACAE5755A40C623A7655A013540
242	tree	0101000020E610000000F7E1C5E7755A402B31CF4A5A013540
243	tree	0101000020E61000008AE365F2F2755A4015072BA96E013540
244	tree	0101000020E6100000FF8B0C17DE755A40205B3BF658013540
245	tree	0101000020E6100000290BBA18DE755A4035E785E05D013540
246	tree	0101000020E6100000538A671ADE755A405CDEC1F462013540
247	tree	0101000020E61000004769801CDE755A406B1D667968013540
248	tree	0101000020E61000003B48991EDE755A4097416B346F013540
249	tree	0101000020E61000001AF5B5D3FB755A40DC099BA674013540
250	tree	0101000020E6100000EAB298D8FC755A40F41D577E74013540
251	tree	0101000020E6100000BA8784EFFD755A40EEBC434074013540
252	tree	0101000020E610000055979D8FFC755A408412C19371013540
253	tree	0101000020E61000009D6340F6FA755A40437F57BA71013540
254	tree	0101000020E610000039E686F0F9755A40E311818F66013540
255	tree	0101000020E6100000CE041E73F9755A408EBFFE356A013540
256	tree	0101000020E6100000DA84C5F2F8755A40AAE0A6F56D013540
257	tree	0101000020E61000009306126FF8755A400DF6CBCC71013540
258	tree	0101000020E6100000B01985C9F9755A406DFE04BC71013540
259	tree	0101000020E610000044BFB67EFA755A40B024D46762013540
260	tree	0101000020E61000002619390BFB755A40F3AF404F5E013540
261	tree	0101000020E6100000358012FAF4755A40C525225745013540
262	tree	0101000020E61000006A317898F6755A4018C8581245013540
263	tree	0101000020E6100000CE667A2EF8755A4030DC14EA44013540
264	tree	0101000020E61000006E2AF7A7F9755A409BEE2BC544013540
265	tree	0101000020E61000007457C04EFB755A40B302E89C44013540
266	tree	0101000020E6100000A8644A35FD755A40332ABA3F28013540
267	tree	0101000020E6100000377B5688FD755A40E9995E622C013540
268	tree	0101000020E6100000AACF7A9DF9755A4023C044172F013540
269	tree	0101000020E6100000AACF7A9DF9755A4085DD66E036013540
270	tree	0101000020E6100000CD188B4BFA755A409A0D8D823B013540
271	tree	0101000020E6100000CC51369BFD755A40CA2198593A013540
272	tree	0101000020E61000002B2C5D66FD755A409C6A2DCC42013540
273	tree	0101000020E61000004491A45AFA755A4050D955ED3F013540
274	tree	0101000020E6100000D7A02FBDFD755A40455FE6E03E013540
275	tree	0101000020E61000005D0421B4F9755A407FBB911E2B013540
276	tree	0101000020E6100000F7C54A71FA755A40C72B103D29013540
277	tree	0101000020E610000065123F10EA755A404DC1752046013540
278	tree	0101000020E61000005E7DE13AEB755A40ADC9AE0F46013540
279	tree	0101000020E6100000D47C957CEC755A40E2523AFD45013540
280	tree	0101000020E61000009287CFE7ED755A40C4DD6AE745013540
281	tree	0101000020E6100000057AF2FADD755A40DC61B8DF46013540
282	tree	0101000020E61000004A8A7E23F0755A402A8F6E8445013540
283	tree	0101000020E6100000C0893265F1755A40B316557545013540
284	tree	0101000020E6100000B936548CF3755A40121F8E6445013540
285	tree	0101000020E61000008A592F86F2755A403C9E3B6645013540
286	tree	0101000020E610000090E854E8F2755A404D3D1C6ED1013540
287	tree	0101000020E6100000D858D306F1755A4047382D78D1013540
288	tree	0101000020E6100000C7F31950EF755A4041333E82D1013540
289	tree	0101000020E6100000CEFE40B9ED755A403B2E4F8CD1013540
290	tree	0101000020E6100000D5096822EC755A400CAAB294D1013540
291	tree	0101000020E6100000E08C5022F8755A4000A0D4A8D1013540
292	tree	0101000020E610000073823639FC755A40B94F3349D1013540
293	tree	0101000020E6100000247D5A45FF755A403CD22A44D1013540
294	tree	0101000020E61000009AA7847101765A40CB5E002BD1013540
295	tree	0101000020E610000087A9882E03765A406B56C73BD1013540
296	tree	0101000020E610000090DAC4C9FD755A40BF54223FD1013540
297	tree	0101000020E610000055078A69F0755A405133A48AE2013540
298	tree	0101000020E6100000834E081DF4755A404B2EB594E2013540
299	tree	0101000020E61000003DD92846F1755A407AB2518CE2013540
300	tree	0101000020E610000072480FE8F1755A40A431FF8DE2013540
301	tree	0101000020E61000004EB4AB90F2755A40CEB0AC8FE2013540
302	tree	0101000020E610000036412F37F3755A40F72F5A91E2013540
303	tree	0101000020E610000003B68311FB755A4015A529A7E2013540
304	tree	0101000020E6100000E22593AEF4755A4074AD6296E2013540
305	tree	0101000020E6100000DBCF189CF7755A404529C69EE2013540
306	tree	0101000020E61000007C2CD8A1F5755A409E2C1098E2013540
307	tree	0101000020E6100000FF0758ABF6755A40F12A6B9BE2013540
308	tree	0101000020E6100000AB31D758F8755A406EA873A0E2013540
309	tree	0101000020E6100000ECD8AD0AF9755A40982721A2E2013540
310	tree	0101000020E6100000D46531B1F9755A40C2A6CEA3E2013540
311	tree	0101000020E6100000150D0863FA755A40EB257CA5E2013540
312	tree	0101000020E6100000DF7A0382EF755A404FDF7C34E6013540
313	tree	0101000020E6100000C11F7EFEFB755A40959FAFB4E7013540
314	tree	0101000020E6100000C950BA99F6755A40A2F14410E7013540
315	tree	0101000020E61000005DC53DF1F7755A408ADD8838E7013540
316	tree	0101000020E6100000AA735655F9755A409B487A62E7013540
317	tree	0101000020E6100000F7DC5383FA755A40DD370884E7013540
318	tree	0101000020E6100000E5B3E155FB755A40782AE09EE7013540
319	tree	0101000020E6100000EE8B95E2F4755A40968B42DCE6013540
320	tree	0101000020E6100000D64C6320F4755A40781673C6E6013540
321	tree	0101000020E61000006697B90AF3755A403727E5A4E6013540
322	tree	0101000020E6100000DE5A26C3F1755A4078BA4E7EE6013540
323	tree	0101000020E61000006156838BF0755A400D4C135BE6013540
324	tree	0101000020E61000000A74DCDF0F765A409538E1140C013540
325	tree	0101000020E6100000CC0C1B65FD755A407DBE1C2C52013540
326	tree	0101000020E610000024AE08A3FE755A407DBE1C2C52013540
327	tree	0101000020E6100000EE32B21A01765A400646031D52013540
328	tree	0101000020E610000076E50EF601765A400646031D52013540
329	tree	0101000020E6100000FCCADEAD07765A40B21CD7755E013540
330	tree	0101000020E61000006792A2DF08765A40D69695815E013540
331	tree	0101000020E6100000D061BEBC00765A408EFE3CB25E013540
332	tree	0101000020E610000070C916EE01765A40B278FBBD5E013540
333	tree	0101000020E6100000F22ECD6303765A4029F114CD5E013540
334	tree	0101000020E61000000F7052E204765A4029F114CD5E013540
335	tree	0101000020E610000086860F3606765A4029F114CD5E013540
336	tree	0101000020E6100000BACC9F25FE755A4073254C625A013540
337	tree	0101000020E6100000E35FBAFFFE755A40131D13735A013540
338	tree	0101000020E6100000C11F7EFEFB755A4073254C625A013540
339	tree	0101000020E6100000B4B6DF90FC755A401499147A58013540
340	tree	0101000020E610000090508E5DFD755A40441DB17158013540
341	tree	0101000020E610000089737918FF755A40FFCD8B135F013540
342	tree	0101000020E61000001F95ACD4FD755A407041B62C5F013540
343	tree	0101000020E61000008A48032EFE755A40C94400265F013540
344	tree	0101000020E61000008A8D1E64FE755A404CC7F7205F013540
345	tree	0101000020E6100000B96DDFA3FE755A40CF49EF1B5F013540
346	tree	0101000020E61000008F334DD8FE755A407C4B94185F013540
347	tree	0101000020E6100000147D9983FB755A4061167F805A013540
348	tree	0101000020E6100000E40F069EFB755A4029A95D5D5F013540
349	tree	0101000020E6100000CC858032FC755A4023A46E675F013540
350	tree	0101000020E6100000795677D1FC755A40BDF26ACA5F013540
351	tree	0101000020E6100000B87EB04200765A400E60DBEC59013540
352	tree	0101000020E6100000B87EB04200765A404A0E338F57013540
353	tree	0101000020E6100000CF447D3702765A40196AB9D859013540
354	tree	0101000020E610000052C7743202765A405618117B57013540
355	tree	0101000020E6100000F998B44E01765A401465CAE259013540
356	tree	0101000020E61000007C1BAC4901765A405013228557013540
357	tree	0101000020E61000007E5EA74709765A40559C0F7459013540
358	tree	0101000020E6100000161F550303765A40B0ABC95356013540
359	tree	0101000020E6100000D4CD6A2604765A4063B25D4656013540
360	tree	0101000020E610000098F49C9905765A40C2BA963556013540
361	tree	0101000020E610000008347D1B07765A4021C3CF2456013540
362	tree	0101000020E6100000FB3A70CE08765A402DCDAD1056013540
363	tree	0101000020E610000067391AD107765A40F693D68459013540
364	tree	0101000020E610000020A7F97406765A406D0CF09359013540
365	tree	0101000020E61000007ADE8D0505765A400E04B7A459013540
366	tree	0101000020E6100000CB6B802D0A765A4024038AA251013540
367	tree	0101000020E6100000A081A2C30D765A40F422C96251013540
368	tree	0101000020E6100000A1736D5E0B765A40830BC39151013540
369	tree	0101000020E61000000536429A0C765A40E213FC8051013540
370	tree	0101000020E61000006B4606B90B765A401CAA735655013540
371	tree	0101000020E6100000EEDC6A8C0C765A402CF587C157013540
372	tree	0101000020E610000011DEC3CA0D765A402B31CF4A5A013540
373	tree	0101000020E6100000529F3FC80D765A4093DAD5F555013540
374	tree	0101000020E61000007619FED30D765A40B791578C5F013540
375	tree	0101000020E6100000ED7A0ED10D765A403E91CC8F64013540
376	tree	0101000020E6100000B44016FDFC755A40063B0F385C013540
377	tree	0101000020E6100000509033A811765A40F0F8F6AE41013540
378	tree	0101000020E61000008513872213765A40CD7E38A341013540
379	tree	0101000020E61000000762348614765A40D383279941013540
380	tree	0101000020E61000006C521BE615765A40D988168F41013540
381	tree	0101000020E6100000C5F3082417765A40DE8D058541013540
382	tree	0101000020E6100000D06D783018765A400E12A27C41013540
383	tree	0101000020E6100000410C193419765A406715EC7541013540
384	tree	0101000020E6100000579EF64A0F765A40B1D018F730013540
385	tree	0101000020E6100000B06A5A7311765A404C7B39A231013540
386	tree	0101000020E6100000A1061DBE16765A40F834272F32013540
387	tree	0101000020E610000054104DEA15765A40DBF3A1B030013540
388	tree	0101000020E6100000F683150214765A40B4FC659C2B013540
389	tree	0101000020E6100000CD2445BF11765A403DE070D52B013540
390	tree	0101000020E6100000FA2070C916765A401E9E6F5523013540
391	tree	0101000020E6100000E357079B15765A40B784D78926013540
392	tree	0101000020E610000075FCBC4E0F765A400152F6F12B013540
393	tree	0101000020E61000003A4030470F765A405EB5D72725013540
394	tree	0101000020E6100000579EF64A0F765A40385783E629013540
395	tree	0101000020E6100000E6666E7404765A409369D9FFA5013540
396	tree	0101000020E6100000948ECDE90D765A404C755CE8A5013540
397	tree	0101000020E6100000A0281AB50C765A409F73B7EBA5013540
398	tree	0101000020E6100000DC18F1530B765A40F37112EFA5013540
399	tree	0101000020E610000048A46DFC09765A4046706DF2A5013540
400	tree	0101000020E61000004906CAB708765A40996EC8F5A5013540
401	tree	0101000020E61000000E95905907765A40ED6C23F9A5013540
402	tree	0101000020E6100000B6AE87E505765A40406B7EFCA5013540
403	tree	0101000020E61000004CA8E0F002765A4091F359F9C0013540
404	tree	0101000020E61000005FEBF76901765A407A8379D9C0013540
405	tree	0101000020E610000077D43D5700765A40B56D1805C1013540
406	tree	0101000020E61000006A51FA9D01765A401900AAB871013540
407	tree	0101000020E6100000B81C548701765A40ECA75A666C013540
408	tree	0101000020E610000087C0914003765A40589297906A013540
409	tree	0101000020E6100000983C540905765A401E0B1BAF8A013540
410	tree	0101000020E6100000BDEDF8E502765A407DDF09078C013540
411	tree	0101000020E6100000E150AEDF02765A401A5A530F87013540
412	tree	0101000020E6100000E0A936EE03765A408970DDDE7F013540
413	tree	0101000020E6100000942CCCE701765A408970DDDE7F013540
414	tree	0101000020E61000007DA87EEF00765A404028397183013540
415	tree	0101000020E6100000288DE26602765A40D5B9FD4D83013540
416	tree	0101000020E6100000BE21437D01765A407B60110D9C013540
417	tree	0101000020E61000008D66C0B403765A409274CDE49B013540
418	tree	0101000020E6100000F00280BE08765A40EC1BF3959B013540
419	tree	0101000020E6100000002082050B765A40F825D1819B013540
420	tree	0101000020E610000017450F7C0C765A40EC1BF3959B013540
421	tree	0101000020E610000064213A040E765A406999FB9A9B013540
422	tree	0101000020E610000041A43A7801765A40220A1CBFA6013540
423	tree	0101000020E61000006B5496D700765A40AAD6C22CB4013540
424	tree	0101000020E6100000D546D0F302765A40CEF45CF0B3013540
425	tree	0101000020E61000002C5217DF06765A4050D37833B4013540
426	tree	0101000020E61000009775FF5808765A40F1CA3F44B4013540
427	tree	0101000020E61000009C8BBFED09765A40F1CA3F44B4013540
428	tree	0101000020E6100000F79D150706765A40E745DC52BD013540
429	tree	0101000020E610000061D8069307765A40464E1542BD013540
430	tree	0101000020E6100000CC57135509765A40227832EEBC013540
431	tree	0101000020E61000006605D03909765A40DEA40E97C1013540
432	tree	0101000020E6100000276D05A804765A40E745DC52BD013540
433	tree	0101000020E6100000DA8AA2AC04765A4061FC34EECD013540
434	tree	0101000020E610000019236D3E09765A40E27DB0E7C6013540
435	tree	0101000020E610000071BB86CF0C765A40615DCB1AAB013540
436	tree	0101000020E61000002F14B01D0C765A400983D7D3B3013540
437	tree	0101000020E61000000536429A0C765A4041F0F8F6AE013540
438	tree	0101000020E6100000A0DDC60B0E765A40EE5BAD1397013540
439	tree	0101000020E6100000110CD6EE0D765A40509033A891013540
440	tree	0101000020E6100000823AE5D10D765A401747E5266A013540
441	tree	0101000020E6100000B2ADB02A0C765A40B28174B169013540
442	tree	0101000020E610000083120B210C765A4086D6790A6F013540
443	tree	0101000020E6100000C3126AE10D765A40337CFABE6E013540
444	tree	0101000020E61000002F3C8ACE0D765A40D875B9D27C013540
445	tree	0101000020E61000002F3C8ACE0D765A4069A7E67283013540
446	tree	0101000020E61000006AF816D60D765A40677B99CD88013540
447	tree	0101000020E610000036EE28290B765A40E84D452A8C013540
448	tree	0101000020E610000029F51BDC0C765A405FC65E398C013540
449	tree	0101000020E61000003B04E9BD0C765A40BA6587F887013540
450	tree	0101000020E6100000941E3CC90C765A40AB26E37382013540
451	tree	0101000020E6100000B11AA6110E765A407D0569C6A2013540
452	tree	0101000020E6100000EDD632190E765A4037C1374D9F013540
453	tree	0101000020E6100000533D997FF4755A40938895760F013540
454	tree	0101000020E6100000CAE3C4B2F4755A405717015F1B013540
455	tree	0101000020E61000006C6BFAA2F3755A401A91836D1F013540
456	tree	0101000020E6100000C5854DAEF3755A40417452A923013540
457	tree	0101000020E6100000822B8F24F7755A40DBA2714D26013540
458	tree	0101000020E6100000F17B4045FA755A406AAB483B24013540
459	tree	0101000020E6100000C61E3581FD755A402AF004B122013540
460	tree	0101000020E61000005432A59AFE755A4031EF71A609013540
461	tree	0101000020E6100000AD07DD6FFE755A4001F2CA9AFD003540
462	tree	0101000020E6100000A1C6736CF3755A402C353113FB003540
463	tree	0101000020E6100000B554DE8EF0755A40F9EB5FA3F6003540
464	tree	0101000020E6100000908FCCD9F1755A408E7D2480F6003540
465	tree	0101000020E610000078BD8FFEF2755A404084B872F6003540
466	tree	0101000020E6100000DB036333F6755A40536BABA3F4003540
467	tree	0101000020E6100000AB9097DAF7755A401268B0A9F3003540
468	tree	0101000020E61000003FC0FFFBF8755A40837FB67AF3003540
469	tree	0101000020E61000006E3E6480FA755A40AD461BECF2003540
470	tree	0101000020E6100000EACC3D24FC755A4066F6798CF2003540
471	tree	0101000020E61000009C155113FD755A4059147651F4003540
472	tree	0101000020E61000009C6ED921FE755A40FBE362B1F2003540
473	tree	0101000020E6100000D7529B93F2755A401DE8A1B60D013540
474	tree	0101000020E610000050679368EE755A40B5F6E39B12013540
475	tree	0101000020E61000005D01E033ED755A40B5F6E39B12013540
476	tree	0101000020E61000007649E6A2EB755A40AFA93D3613013540
477	tree	0101000020E6100000C9EEB897EA755A407F25A13E13013540
478	tree	0101000020E6100000C9A60128EB755A402C5B90D211013540
479	tree	0101000020E61000005833D70EEB755A40777B5A8F0C013540
480	tree	0101000020E6100000B8BDEEBEF4755A4090604FE042013540
481	tree	0101000020E6100000D0FFBCBAF4755A40B03DB32440013540
482	tree	0101000020E6100000BEC2DDB4F4755A4028C23C1A3D013540
483	tree	0101000020E6100000D604ACB0F4755A402A7288B839013540
484	tree	0101000020E6100000D604ACB0F4755A407F7C53A236013540
485	tree	0101000020E61000002F08F6A9F4755A40CE812F9633013540
486	tree	0101000020E61000007DEA58A5F4755A40A0ADDE3C30013540
487	tree	0101000020E6100000CACCBBA0F4755A4007239B502D013540
488	tree	0101000020E610000030F1EC97F4755A404AC274102A013540
489	tree	0101000020E6100000B99278D4F3755A4081DDFAFA6B013540
490	tree	0101000020E6100000890EDCDCF3755A40D052680F6A013540
491	tree	0101000020E6100000F44E05DCF3755A40DD20FF7167013540
492	tree	0101000020E6100000F4346090F4755A408B42812D65013540
493	tree	0101000020E61000005396218EF5755A406E916A8E62013540
494	tree	0101000020E61000007CFB2944F6755A401C6B35DA60013540
495	tree	0101000020E61000000ACA7E27F7755A40E70187AB5E013540
496	tree	0101000020E61000000AB0D9DBF7755A40CB64DDE45C013540
497	tree	0101000020E6100000C2CFC99CF8755A40374F1A0F5B013540
498	tree	0101000020E610000015CB8866F9755A403ED00A0C59013540
499	tree	0101000020E610000080F10C1AFA755A4068CBB91457013540
500	tree	0101000020E6100000C16AD1A7FA755A407B5688FD54013540
501	tree	0101000020E6100000E3E94B25F2755A409C1D047866013540
502	tree	0101000020E6100000132631ADF2755A408331225168013540
503	tree	0101000020E61000004867052BF3755A40E86624E769013540
504	tree	0101000020E610000050786407F0755A40C4E3ECE75E013540
505	tree	0101000020E610000097523CD3F0755A40E0F027CF61013540
506	tree	0101000020E6100000901C9F7FF1755A4026C5C72764013540
507	tree	0101000020E6100000C7AEFE19EF755A40366387E75B013540
508	tree	0101000020E610000074B33F50EE755A40F637B23C59013540
509	tree	0101000020E610000086F3BA8FED755A401B1A057756013540
510	tree	0101000020E61000007EC51A2EF2755A401C881BA66C013540
511	tree	0101000020E6100000A2708797F1755A404683CAAE6A013540
512	tree	0101000020E610000049B5F40DF1755A402AE620E868013540
513	tree	0101000020E6100000BB42C472F0755A4096D05D1267013540
514	tree	0101000020E610000020AFACD9EF755A4026D9340065013540
515	tree	0101000020E6100000A97E4A3AEF755A406EED8ED662013540
516	tree	0101000020E610000068D77388EE755A40BD06D8A260013540
517	tree	0101000020E6100000DA6443EDED755A40470AC09A5E013540
518	tree	0101000020E6100000A4B04115ED755A404E7743BF5B013540
519	tree	0101000020E610000057BA7141EC755A4026602AEC58013540
520	tree	0101000020E6100000934B885EEB755A40337678BE55013540
521	tree	0101000020E6100000B7F75F9D19765A400C7F3CAA50013540
522	tree	0101000020E6100000DC8E5F2E18765A40DDFA9FB250013540
523	tree	0101000020E61000007BA2EBC20F765A401EEA2DD450013540
524	tree	0101000020E6100000A4607C8711765A409B6736D950013540
525	tree	0101000020E6100000440DF0EE12765A40CBEBD2D050013540
526	tree	0101000020E610000096EE096D14765A40FA6F6FC850013540
527	tree	0101000020E6100000AB0F7FA80F765A407E86DCB17D013540
528	tree	0101000020E610000093CDB0AC0F765A40D5ED47E581013540
529	tree	0101000020E61000009FEE97AA0F765A40C7EB66EB85013540
530	tree	0101000020E6100000E6CB0BB00F765A401335875A89013540
531	tree	0101000020E61000006F3CE98E0F765A408EA2186A5E013540
532	tree	0101000020E610000051DE228B0F765A4013C1EE2A5A013540
533	tree	0101000020E6100000162296830F765A403AC31E2455013540
534	tree	0101000020E6100000F8F1E1A30F765A40ADCDB51E74013540
535	tree	0101000020E61000001034B09F0F765A403D0AD7A370013540
536	tree	0101000020E6100000F2D5E99B0F765A406FE29AF16C013540
537	tree	0101000020E61000001034B09F0F765A40308FEB9568013540
538	tree	0101000020E610000092B06F2711765A40FCDB0A067C013540
539	tree	0101000020E610000045CE0C2C11765A40BE045DB175013540
540	tree	0101000020E610000067AF88AB14765A40FCDB0A067C013540
541	tree	0101000020E61000000DAC3EB214765A405FFC23C275013540
542	tree	0101000020E610000092B06F2711765A40A8DF2AF466013540
543	tree	0101000020E6100000DFA9DB3411765A404089CF9D60013540
544	tree	0101000020E610000072E778BB14765A40A8DF2AF466013540
545	tree	0101000020E6100000C0E0E4C814765A40100533A660013540
546	tree	0101000020E6100000AFDAEB9312765A40376C00DB66013540
547	tree	0101000020E61000003E92376513765A4007E863E366013540
548	tree	0101000020E610000043AE2F6D13765A40AB9BE67860013540
549	tree	0101000020E6100000B5F6E39B12765A40DB1F837060013540
550	tree	0101000020E61000009DB1796613765A4026FF93BF7B013540
551	tree	0101000020E61000000EFA2D9512765A40568330B77B013540
552	tree	0101000020E61000004FCF166B13765A40700BF1A375013540
553	tree	0101000020E6100000C117CB9912765A40A08F8D9B75013540
554	tree	0101000020E61000004E67823C16765A40ACD3371F8D013540
555	tree	0101000020E610000012047E4317765A40ACD3371F8D013540
556	tree	0101000020E610000071653F4118765A405FDACB118D013540
557	tree	0101000020E610000039CA66B30F765A40295140248D013540
558	tree	0101000020E6100000C27CC38E10765A4047C60F3A8D013540
559	tree	0101000020E6100000B686527B11765A40D04DF62A8D013540
560	tree	0101000020E6100000911D650E13765A4047C60F3A8D013540
561	tree	0101000020E6100000558C4EF113765A40EDC2C5408D013540
562	tree	0101000020E6100000A2DE420D15765A40764AAC318D013540
563	tree	0101000020E61000007093F6AB25765A40682BE56B85013540
564	tree	0101000020E6100000CCB4FD2B2B765A40394B242C85013540
565	tree	0101000020E61000006263038E29765A4003C2983E85013540
566	tree	0101000020E6100000C27174F027765A40CE380D5185013540
567	tree	0101000020E61000002A0F1CE1FE755A4023F609A018013540
568	tree	0101000020E61000002AECFDA1F4755A4099B8551003013540
569	tree	0101000020E6100000973AC8EB41765A401F1D0D96A0013540
570	tree	0101000020E61000004D5CD8E43A765A40B42C4E6B89013540
571	tree	0101000020E6100000E15D2EE23B765A401335875A89013540
572	tree	0101000020E6100000C3B414353D765A40CC400A4389013540
573	tree	0101000020E610000057E47C563E765A40D84AE82E89013540
574	tree	0101000020E6100000E112DB383D765A40219C059090013540
575	tree	0101000020E6100000937593733D765A40F81C588E90013540
576	tree	0101000020E6100000740B5D8940765A40D0FA4AD697013540
577	tree	0101000020E6100000EB6F09C03F765A40B4A5587F95013540
578	tree	0101000020E6100000922A40CA3E765A40E59189A592013540
579	tree	0101000020E610000063D751303E765A409E7532DD90013540
580	tree	0101000020E610000032B1547229765A40CF97288C77013540
581	tree	0101000020E6100000E82BED7923765A40F872FAD577013540
582	tree	0101000020E6100000D37A095F29765A407B99CD8877013540
583	tree	0101000020E61000003FD5D7A928765A407594DE9277013540
584	tree	0101000020E6100000031CE7DB27765A406F8FEF9C77013540
585	tree	0101000020E6100000754D92F826765A409309AEA877013540
586	tree	0101000020E610000064E53C0826765A40E1021AB677013540
587	tree	0101000020E6100000527DE71725765A40047DD8C177013540
588	tree	0101000020E610000082ED163724765A4028F796CD77013540
589	tree	0101000020E6100000D6DAA09B22765A40589C20A0B1013540
590	tree	0101000020E610000013BA4BE22C765A40B7A4598FB1013540
591	tree	0101000020E6100000F4249F0D2F765A40DD5ED218AD013540
592	tree	0101000020E610000090E4A89237765A402500A4DBB7013540
593	tree	0101000020E6100000748C75BB28765A406A45402A6A013540
594	tree	0101000020E61000004A4CAB7C2A765A40764F1E166A013540
595	tree	0101000020E610000091FEA89729765A40704A2F206A013540
596	tree	0101000020E610000012DFE41222765A401AD8CF0770013540
\.


--
-- Data for Name: poi_layer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.poi_layer (id, osm_id, name, amenity_type, geom) FROM stdin;
0	parking_B1	Nhà xe B1	parking	0101000020E6100000A81CBAB32E765A4017EDDC9438013540
1	parking_C5_1	Nhà xe C5	parking	0101000020E610000061DD0CE207765A40D8460B6386013540
2	parking_C9	Nhà xe C9	parking	0101000020E61000001A035054E7755A402C01012664013540
3	parking_C2_1	Nhà xe C2	parking	0101000020E610000017E3BCAEE4755A40A85FB26FDC013540
4	parking_C5_2	Nhà xe C5	parking	0101000020E61000002188E62806765A402162FE3D53013540
5	parking_C1_1	Nhà xe C1	parking	0101000020E61000007EAAD688FC755A40F2D031A0D4013540
6	parking_C1_2	Nhà xe C1	parking	0101000020E61000004C451F4DF0755A403C570DDED4013540
7	parking_C1_3	Nhà xe C1	parking	0101000020E61000001330A3B8F5755A406D7A60F7DE013540
8	parking_C7	Nhà xe C7	parking	0101000020E61000003C8270A31C765A40E8299A9269013540
9	parking_C2_2	Nhà xe C2	parking	0101000020E6100000CE8CA875E4755A40773FE6F0C4013540
10	parking_B6	Nhà xe B6	parking	0101000020E61000000E62C2112D765A40AD1B3340B2013540
11	parking_B13	Nhà xe B13	parking	0101000020E6100000FE4F27343D765A405FB8C8F5AB013540
12	parking_D3D5_1	Nhà xe D3-D5	parking	0101000020E6100000B43F437113765A40BA73E71E2A013540
13	parking_D3D5_2	Nhà xe D3-D5	parking	0101000020E6100000CDF678BB18765A40449EBCEE20013540
14	parking_D468	Nhà xe D-4-6-8	parking	0101000020E61000000F7F33A8EC755A4093E5034C30013540
15	parking_D79	Nhà xe D7-9	parking	0101000020E6100000C4A49B1206765A40A027282C09013540
\.


--
-- Data for Name: road_layer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.road_layer (id, name, geom, length_m, weight) FROM stdin;
0	Đường nội bộ	0105000020E61000000100000001020000000C0000009864BAA5FE755A40C3BA3319F7003540B398564BFE755A403CF551F9F4003540B674B6B0FD755A404E1C4FC9F3003540FF6CA25DFB755A40FCF556FBF3003540E0F09512F9755A40CB474EA5F4003540CA3549D0F6755A40AC80E516F5003540E4A54E3FF5755A4059EEBF85F50035408D5F369FF4755A404A169230F60035403295472BF4755A4028E53A07F80035403039A407F4755A40B504CF73FA00354065F04119F4755A40E77283A10E01354071283229F4755A40660EEE7321013540	145.38204808533726	1
1	Đường nội bộ	0105000020E6100000010000000102000000060000009F6692A2DF755A40CC5367FF4D0135405342B0AADE755A4097CADB114E0135409B6A7759DD755A40DEBE58294E013540AD342905DD755A405B3C612E4E013540F459547ADC755A40553772384E013540D11DF5DFDB755A40695B49544E013540	25.514474272289938	1
2	Đường nội bộ	0105000020E610000001000000010200000003000000E619A0D91A765A4006DA780B7F0135401CBA34D91A765A40BF7163C44F0135401CBA34D91A765A40A3ACDF4C4C013540	86.05492847027664	1
3	Đường nội bộ	0105000020E6100000010000000102000000040000009A1F24B0DE755A4050B7FD3C5701354082CC295CEA755A40D4DDD0EF56013540401C7FFDEB755A40D9E2BFE55601354093E92BA3EC755A4086E464E256013540	94.62565245752766	1
4	Đường nội bộ	0105000020E61000000100000001020000000400000023BF7E880D765A40365085E409013540B2A778B70D765A404C3CFB253D01354011C7BAB80D765A40B6D210FA3E013540ACA289C10D765A403FBF94264A013540	108.98231827047725	1
5	Đường nội bộ	0105000020E6100000010000000102000000060000002CFA9EEC41765A401B344F09E300354044C93F8E41765A4098E5A1A5E1003540E536D03241765A40B78EBB52E0003540B383A5153A765A4052D735B5C7003540AABFB91A34765A406FAAA404B3003540ECDFF59933765A407687B949B1003540	128.67952014742073	1
6	Đường nội bộ	0105000020E61000000100000001020000000900000032FFE89B34765A400E260F5542013540151A886533765A4036E103E0440135400B47904A31765A40942584584701354000D0BC772F765A40999A046F480135401E3757282D765A40CF37FD3449013540DF9854232A765A40B723415D490135401E73F96A22765A4057772CB649013540F5C8D57E21765A4051723DC049013540C63604221F765A40EC6415DB49013540	147.54287831430676	1
7	Đường nội bộ	0105000020E6100000010000000102000000050000002775B80CEE755A4049A93A9AD901354098BAD001EE755A40C4FAF5F9DE0135408061F9F3ED755A407872970EE7013540A4C4AEEDED755A405F9A22C0E90135400900E9F6ED755A4017725B11EB013540	29.644412720050777	1
8	Đường nội bộ	0105000020E6100000010000000102000000050000000C433FAEE8755A406396E24FF9003540779A71BFE8755A400A01AF850F013540CAAFD5D4E8755A40A3D92BE22A013540B38410EBE8755A40BD14C37A48013540A76329EDE8755A4021BA56314B013540	138.86707657083292	1
9	Đường nội bộ	0105000020E610000001000000010200000004000000F08BA60E4D765A409FFAACD799013540454EBA884A765A40E449D23593013540F358333248765A406E4DBA2D91013540A2410A9E42765A40AF50B52792013540	74.58868190721675	1
10	Đường nội bộ	0105000020E610000001000000010200000005000000A79CE56844765A40A1A6F166680135406BFFB91E3B765A405AB2744F680135402AE8514C39765A4083312251680135405AE2B7D738765A40A7ABE05C680135401336F22F38765A401E24FA6B68013540	82.91199553541645	1
11	Đường nội bộ	0105000020E610000001000000010200000003000000836A831351765A40CBE6BBA5E60035401CAD0F9054765A40AB84DD66E0003540F32D628E54765A40F99D2633DE003540	29.648262987016874	1
12	Đường nội bộ	0105000020E610000001000000010200000003000000DF9854232A765A40B723415D49013540F6DA221F2A765A4006B98B3045013540857E01182A765A4052F932AC3D013540	19.82946997018949	1
13	Đường nội bộ	0105000020E6100000010000000102000000070000001E3757282D765A40CF37FD34490135403074362E2D765A40DF967E784C01354042B115342D765A406612F5824F0135407896C5692D765A40637C98BD6C013540A115736B2D765A40C8F951C36D01354000A8E2C62D765A401AA88C7F9F013540711B0DE02D765A4024534F30AD013540	169.6235372439441	1
14	Đường nội bộ	0105000020E6100000010000000102000000060000006808C72CFB755A407C8560B076013540EBA1C739FB755A40449149A187013540A9E04B3CFB755A405A51DE228B0135402059654BFB755A40F5B1CC6CA1013540A9F7544EFB755A40AB7D95D7A5013540A90E5E60FB755A404169030BBB013540	115.92611416547244	1
15	Đường nội bộ	0105000020E6100000010000000102000000030000005391AFA918765A402E36525B8F013540F772446312765A40D43208628F013540DB96B7D90E765A40752ACF728F013540	66.56142769838493	1
16	Đường nội bộ	0105000020E61000000100000001020000000A00000071283229F4755A40660EEE732101354095D00259F4755A40D6A9F23D23013540D0E8B3A8F4755A4094E23ECD24013540DCC1E336F5755A407539252026013540DC792CC7F5755A4051D3D3EC26013540F3A15577F6755A40E61CE15927013540E77DD23FF7755A4087B8832227013540BA9E8D01FE755A403B6F63B323013540E390685DFE755A40AC86698423013540DDB6EF51FF755A40A1C4420823013540	80.35075497906259	1
17	Đường nội bộ	0105000020E610000001000000010200000005000000A7165B52FF755A40B3637EC921013540DDB6EF51FF755A40A1C4420823013540B9533A58FF755A406FEC7EBA260135400C80A77FFF755A4063D4B5F63E01354024D97E8DFF755A4039CE12094B013540	69.96969298813035	1
18	Đường nội bộ	0105000020E610000001000000010200000004000000899B53C900765A4011B287516B013540D694BFD600765A40C499BA867401354058D240E20D765A40C53D963E7401354052E1BEC40E765A401E41E03774013540	110.11091194089177	1
19	Đường nội bộ	0105000020E610000001000000010200000005000000F3D8E08E01765A40B87878CF81013540B217659101765A40AFA3607C87013540D0752B9501765A40450257C38F01354094A5D6FB0D765A40C8282A768F013540DB96B7D90E765A40752ACF728F013540	113.66403819371723	1
20	Đường nội bộ	0105000020E610000001000000010200000009000000084955C936765A405EE68585A4003540CC02925536765A4058097140A60035406D2B07C435765A400FF5166AA8003540ECDFF59933765A407687B949B10035403D70DFB42A765A404AB956D69100354084A6DBC82B765A4094ED8D6B8D003540D714C8EC2C765A40AE4104C18800354007F5882C2D765A409DC2A5BE87003540B99C5C9D2D765A402D27A1F485003540	139.32040511674927	1
21	Đường nội bộ	0105000020E610000001000000010200000005000000C7A75BD141765A40DD6A8C8CC4003540D23B702942765A408AA07B20C300354002EE1E4542765A4025DB0AABC20035406DA1759E42765A40AF963B33C10035408F29690F45765A40F6DD639FB6003540	32.273620094391255	1
22	Đường nội bộ	0105000020E6100000010000000102000000040000005AC8128C39765A402DF41CECA8013540D6427F573A765A402DF41CECA80135405378D0EC3A765A402DF41CECA801354048F36CFB43765A405673CAEDA8013540	70.78443010404574	1
23	Đường nội bộ	0105000020E610000001000000010200000005000000090A720635765A40F3B688DE980035401AD1877835765A4018AD48F196003540A9A2789535765A400CEB2175960035405B4A4C0636765A40AE5EEA8C9400354042FFA95D38765A40D7E88B738A003540	33.33711923119049	1
24	Đường nội bộ	0105000020E610000001000000010200000004000000069CA56439765A40E758390F820135401EADC5023A765A40C3DE7A038201354077DE21203A765A409A5FCD01820135401B0E4B033F765A404D0A3DAC81013540	38.126323553413854	1
25	Đường nội bộ	0105000020E61000000100000001020000000500000071283229F4755A40660EEE73210135400CD6EE0DF4755A40CF280241250135403039A407F4755A407AD67FE7280135403067B62BF4755A40A08B868C47013540C5268D2CF4755A408C7049C44A013540	70.11345703997249	1
26	Đường nội bộ	0105000020E610000001000000010200000006000000DDCAB7E3F2755A40C97553CA6B013540BA70D696F0755A40F03B3C3A64013540CD40C0B5EE755A4035E785E05D01354093E92BA3EC755A4086E464E25601354010DDFD3BEC755A408113C08355013540C9D17712EC755A40FED87FF854013540	60.301921137059445	1
27	Đường nội bộ	0105000020E6100000010000000102000000020000006DA1759E42765A40AF963B33C10035405B4A4C0636765A40AE5EEA8C94003540	114.15816898967526	1
28	Đường nội bộ	0105000020E610000001000000010200000008000000C63604221F765A40EC6415DB49013540864DAE731D765A40B5BBAC2E4C0135408C9A54D91C765A40863710374C0135401CBA34D91A765A40A3ACDF4C4C013540ED3BD05419765A401A25F95B4C01354014A3F84212765A405C14877D4C013540AA99B51410765A408693347F4C013540997917940E765A401C45D61A4A013540	113.73793815755056	1
29	Đường nội bộ	0105000020E610000001000000010200000008000000997917940E765A401C45D61A4A013540ACA289C10D765A403FBF94264A013540479E35890B765A402DB0C7444A01354015CEC9E605765A40D408A2934A013540A6C86B6F01765A40DA69B5D14A01354024D97E8DFF755A4039CE12094B013540F013AC16FD755A40AA413D224B013540730C6DA5FC755A40513EF3284B013540	121.65629269464435	1
30	Đường nội bộ	0105000020E610000001000000010200000006000000997917940E765A401C45D61A4A013540579B5A1110765A4041CB040D47013540BCC568C21B765A40A67C08AA46013540D97CB7D41C765A4029FFFFA446013540324F53701D765A40D600A5A146013540C63604221F765A40EC6415DB49013540	114.78245829830365	1
31	Đường nội bộ	0105000020E6100000010000000102000000090000009F6692A2DF755A40CC5367FF4D0135400F5EBBB4E1755A40459039854B013540A76329EDE8755A4021BA56314B0135409A53138EEA755A40A43C4E2C4B013540C5268D2CF4755A408C7049C44A013540EE2F719AF4755A40E67393BD4A013540C2E33675F9755A40921914724A013540260230F9FA755A40C29DB0694A013540730C6DA5FC755A40513EF3284B013540	197.49018340412437	1
32	Đường nội bộ	0105000020E610000001000000010200000004000000730C6DA5FC755A40513EF3284B0135409E071CAEFA755A4072C0AE264F0135400C8E379EF4755A40F59ECA694F01354064B37E8EEA755A40DDE632DA4F013540	124.33421649318484	1
33	Đường nội bộ	0105000020E6100000010000000102000000050000003795FBD3FC755A406744696FF00135407F8978EBFC755A4027BD6F7CED0135405538DD0DFD755A409A289DA3E90135405521D4FBFC755A4011F46107DF0135405B26C3F1FC755A40DEF24707DA013540	38.11088685195482	1
34	Đường nội bộ	0105000020E61000000100000001020000000500000000A8E2C62D765A401AA88C7F9F013540BFE3CA8F2E765A40492C29779F013540C5DDC5A038765A40E466B8019F01354095B54DF138765A40BBE70A009F013540A7C17E9939765A4067E9AFFC9E013540	80.20270846279398	1
35	Đường nội bộ	0105000020E6100000010000000102000000270000002A74B91C0A765A403AA9D491C8013540DD0720B509765A4069B16F82CA013540491DD3C908765A4032C04F66CD0135401A57B7D507765A402B9B83B1CF01354087D4FE1804765A4028277F9CD5013540ECCA1DEC03765A40FE03F6E2D50135403494241903765A40EB0896D9D6013540D002FE3A01765A40BBACD392D801354036E84B6FFF755A40AEB6627FD90135405B26C3F1FC755A40DEF24707DA013540C30078FAF7755A40435C9434DA013540CA709758F4755A40844B2256DA0135409E8E119AEE755A409C03BAE5D90135402775B80CEE755A4049A93A9AD901354045D61A4AED755A40D278D8FAD80135402E3BC43FEC755A40E51714BCD7013540AB483B24EB755A40CE37A27BD601354011A1B6B2E9755A40E07AB9F4D40135402560CF32E6755A40120BC6D2D101354079C3222BE4755A40AE1D7BACCF01354068305750E2755A407A443B5DCC01354087C267EBE0755A4088EAF70EC80135400A5F0432E0755A4007600322C4013540163BD0F9DF755A40FDDD9623BF013540F9DC09F6DF755A408F064BD0BA013540101FD8F1DF755A407E175BADB8013540A5B09CCEDF755A40220A1CBFA601354005A2CCABDF755A406C55B71F950135404C68379FDF755A40FBD813138A013540356E2013DF755A402D9D6A8885013540A05225CADE755A40DA1A118C8301354023D51CC5DE755A40BE558D148001354011983DBFDE755A40FA7E6ABC7401354029DA0BBBDE755A40ABB8CC446C013540411CDAB6DE755A40B5650AE764013540ED1D7FB3DE755A40F910548D5E0135409A1F24B0DE755A4050B7FD3C5701354070A076AEDE755A402844C021540135405342B0AADE755A4097CADB114E013540	502.2932176922423	1
36	Đường nội bộ	0105000020E6100000010000000102000000030000005646239F57765A400EAA6807B700354049754BBC4D765A4049940733B70035409D3127C34C765A407313B534B7003540	73.66356110752821	1
37	Đường nội bộ	0105000020E6100000010000000102000000030000008F92B2A00B765A40A8C3AFFD09013540416898350C765A408449F1F10901354023BF7E880D765A40365085E409013540	12.926672784983381	1
38	Đường nội bộ	0105000020E6100000010000000102000000040000008F92B2A00B765A40A8C3AFFD09013540786D252A0A765A40A0FA07910C01354024A8D02F00765A406AE10DC40D0135407231AB1CFF755A4058D240E20D013540	85.8509697839057	1
39	Đường nội bộ	0105000020E6100000010000000102000000030000008F92B2A00B765A40A8C3AFFD09013540CB82893F0A765A40EBBEAD0507013540DCCA5C2A00765A40F6381D1208013540	79.04431895216543	1
40	Đường nội bộ	0105000020E61000000100000001020000000200000024A8D02F00765A406AE10DC40D013540DCCA5C2A00765A40F6381D1208013540	9.659059735180188	1
41	Đường nội bộ	0105000020E610000001000000010200000004000000857588241F765A40BCEF73D76D0135405A1EB5D320765A40A47F93B76D0135407890E8AF21765A40DA081FA56D013540DB49E93E25765A40042CA85E6D013540	41.40702203766884	1
42	Đường nội bộ	0105000020E610000001000000010200000005000000BCC568C21B765A40A67C08AA46013540332779BF1B765A402562A5DD4301354021EA99B91B765A403ECA880B40013540C8B83D9C1B765A40B8AD2D3C2F013540107FA88F1B765A4062AE563728013540	51.652967403928685	1
43	Đường nội bộ	0105000020E610000001000000010200000002000000664E97C544765A4092A1197A7A01354089940B3A46765A4029345A5881013540	15.266340432203364	1
44	Đường nội bộ	0105000020E610000001000000010200000002000000DEEC6A4D4E765A400068DEBB17013540F8B6AA3649765A40CF0B1C7519013540	34.643302753287095	1
45	Đường nội bộ	0105000020E61000000100000001020000000600000043E1B375F0755A405330197DBB013540BB2BBB60F0755A4004F170F1A6013540F0CB4F60F0755A4063416150A60135408B790C45F0755A407D27C1768B013540F6B93544F0755A4024100AA58A013540A3A4D12EF0755A408D4C762277013540	115.9332287360959	1
46	Đường nội bộ	0105000020E610000001000000010200000004000000A3A4D12EF0755A408D4C76227701354065EA09A6F5755A4005696BE97601354099E08A7AF7755A403AF2F6D6760135406808C72CFB755A407C8560B076013540	74.56698559905276	1
47	Đường nội bộ	0105000020E610000001000000010200000005000000A90E5E60FB755A404169030BBB013540A46BCB25FA755A408E626F18BB013540F3E90CE7F5755A40CA4C0E44BB01354094409479F5755A4047CA1649BB01354043E1B375F0755A405330197DBB013540	74.05577584001246	1
48	Đường nội bộ	0105000020E610000001000000010200000005000000A9E04B3CFB755A40EC25D75E5501354008D27B19FB755A409E40D829560135401B9FC9FEF9755A40B99DC7725C013540286D6061F7755A400404CEAD6B01354065EA09A6F5755A4005696BE976013540	68.37113681892717	1
49	Đường nội bộ	0105000020E61000000100000001020000000400000029DA0BBBDE755A40ABB8CC446C01354070A65368EA755A409F52CA106C01354078C02B38F2755A4046F35BCF6B013540DDCAB7E3F2755A40C97553CA6B013540	136.74806981678563	1
50	Đường nội bộ	0105000020E610000001000000010200000004000000411CDAB6DE755A40B5650AE764013540BE88B663EA755A40CD1DA2766401354079E008F7EF755A409738F24064013540BA70D696F0755A40F03B3C3A64013540	121.25805497000127	1
51	Đường nội bộ	0105000020E610000001000000010200000004000000ED1D7FB3DE755A40F910548D5E0135406A8A5B60EA755A40C4CF7F0F5E01354039B29712EE755A40DCE33BE75D013540CD40C0B5EE755A4035E785E05D013540	108.59995054174557	1
52	Đường nội bộ	0105000020E61000000100000001020000000600000017A3096FEA755A4048C08D3974013540B883C76DEA755A406C6E96DC7201354070A65368EA755A409F52CA106C013540BE88B663EA755A40CD1DA276640135406A8A5B60EA755A40C4CF7F0F5E01354082CC295CEA755A40D4DDD0EF56013540	49.67061996717684	1
53	Đường nội bộ	0105000020E6100000010000000102000000020000009A53138EEA755A40A43C4E2C4B01354064B37E8EEA755A40DDE632DA4F013540	7.935332382782788	1
54	Đường nội bộ	0105000020E61000000100000001020000000300000064B37E8EEA755A40DDE632DA4F013540691CEA77E1755A407EDEF9EA4F0135409F6692A2DF755A40CC5367FF4D013540	74.50461636306255	1
55	Đường nội bộ	0105000020E610000001000000010200000007000000107FA88F1B765A4062AE5637280135403F90172D1B765A402313F06B240135404CB49A641A765A40A36021CE1E013540F312AD2619765A4041FB479517013540AC0727FD18765A40D173B0A316013540B870C56A18765A4079904369140135400352AC6411765A4031766792FD003540	101.47535379219421	1
56	Đường nội bộ	0105000020E6100000010000000102000000050000000C0ADEEBFF755A4077F28EF8BA0135406F7B270B04765A40D6FAC7E7BA01354032E13C4107765A4089015CDABA0135408FEED6E80B765A40BE8AE7C7BA0135404D2ABFB10C765A406B8C8CC4BA013540	86.64464979195984	1
57	Đường nội bộ	0105000020E610000001000000010200000002000000F013AC16FD755A40AA413D224B013540A9E04B3CFB755A40EC25D75E55013540	21.43284710856567	1
58	Đường nội bộ	0105000020E610000001000000010200000002000000C9D17712EC755A40FED87FF85401354064B37E8EEA755A40DDE632DA4F013540	13.454641755596198	1
59	Đường nội bộ	0105000020E610000001000000010200000002000000AB9C514E0F765A40D07932A42F013540B2B38DE417765A40ACA34F502F013540	58.25060054962193	1
60	Đường nội bộ	0105000020E610000001000000010200000002000000995F72480F765A40B003E78C280135406BD619DF17765A402D25CB4928013540	58.26075990666679	1
61	Đường nội bộ	0105000020E6100000010000000102000000020000006BD619DF17765A402D25CB4928013540CF1F894D1A765A4009AB0C3E28013540	16.493211083232804	1
62	Đường nội bộ	0105000020E610000001000000010200000002000000B2B38DE417765A40ACA34F502F013540E15C68531A765A405FAAE3422F013540	16.50438099068372	1
63	Đường nội bộ	0105000020E610000001000000010200000002000000E15C68531A765A405FAAE3422F013540C8B83D9C1B765A40B8AD2D3C2F013540	8.713411005570226	1
64	Đường nội bộ	0105000020E610000001000000010200000002000000CF1F894D1A765A4009AB0C3E28013540107FA88F1B765A4062AE563728013540	8.535590969252652	1
65	Đường nội bộ	0105000020E610000001000000010200000002000000A90E5E60FB755A404169030BBB0135406CB98ECCFE755A40F46F97FDBA013540	23.217107346260637	1
66	Đường nội bộ	0105000020E6100000010000000102000000020000006CB98ECCFE755A40F46F97FDBA0135400C0ADEEBFF755A4077F28EF8BA013540	7.613094510403314	1
67	Đường nội bộ	0105000020E6100000010000000102000000040000009ABBF14902765A40984572439D01354076583C5002765A407B21D390A70135407C7A11120E765A400AAEA877A70135406A238DC00E765A40E02EFB75A7013540	101.84876254072421	1
68	Đường nội bộ	0105000020E61000000100000001020000000200000065EA09A6F5755A4005696BE976013540DDCAB7E3F2755A40C97553CA6B013540	26.570508631014143	1
69	Đường nội bộ	0105000020E61000000100000001020000000300000014A3F84212765A405C14877D4C013540D3E17C4512765A403646A11B50013540C7C0954712765A407CD2890453013540	11.070119680344673	1
70	Đường nội bộ	0105000020E6100000010000000102000000030000007AF53B5E12765A40E911FEA089013540D9147E5F12765A4036D71F178B013540F772446312765A40D43208628F013540	9.758915624211893	1
71	Đường nội bộ	0105000020E6100000010000000102000000060000009B77F75B16765A40138DFF4CCE003540253328E414765A4069D48DC1D4003540E44636FC13765A408BB26D07D90035409781148612765A4041EEC792DE003540D9A4EC3E11765A40C33C75F6DF003540C2C47AFE0F765A40E07DFA74E1003540	55.80805674378529	1
72	Đường nội bộ	0105000020E610000001000000010200000011000000997917940E765A401C45D61A4A013540ABB6F6990E765A40EF3DB72B4F013540C914BD9D0E765A40A699EE75520135402834FF9E0E765A404C06369D5301354004D149A50E765A40856863DB58013540BD0ADFB10E765A406E5D20F76301354052E1BEC40E765A401E41E03774013540703F85C80E765A40E6D3BE1479013540DB96B7D90E765A40752ACF728F013540ECD396DF0E765A4045C318479B013540DB96B7D90E765A40E3EAB6FAA00135406A238DC00E765A40E02EFB75A7013540938B31B00E765A4020FEABD8A90135406AC768780E765A406CA3F08FAD01354052FB63100E765A40529731AAB1013540FF16AE580D765A4079324976B60135404D2ABFB10C765A406B8C8CC4BA013540	194.39684023337338	1
73	Đường nội bộ	0105000020E6100000010000000102000000050000002A74B91C0A765A403AA9D491C8013540C57D9A490A765A40B38982CFC50135407E2A5DB00A765A40D77F42E2C301354024DCBF0D0C765A403AD4A535BC0135404D2ABFB10C765A406B8C8CC4BA013540	30.03849761283344	1
74	Đường nội bộ	0105000020E6100000010000000102000000050000004D2ABFB10C765A406B8C8CC4BA01354041DBC58F0C765A408799C7ABBD0135401EC3633F0B765A40FA69920EC5013540D13FC1C50A765A40A0466B56C70135402A74B91C0A765A403AA9D491C8013540	30.355015847956086	1
75	Đường nội bộ	0105000020E610000001000000010200000003000000771783E222765A40256AB3FB9F013540426CFAFD2C765A40EA23F0879F01354000A8E2C62D765A401AA88C7F9F013540	73.8897857292351	1
76	Đường nội bộ	0105000020E610000001000000010200000004000000711B0DE02D765A4024534F30AD013540B3DF24172D765A40F5CEB238AD0135402A21B30E22765A402A1087B6AD0135409C244C0721765A404E8A45C2AD013540	87.149455140405	1
77	Đường nội bộ	0105000020E6100000010000000102000000040000008BE255D636765A40B02D4D5B6D0135400C981B672E765A40CEFE40B96D0135405F515B342E765A40F77DEEBA6D013540A115736B2D765A40C8F951C36D013540	63.886418165669696	1
78	Đường nội bộ	0105000020E610000001000000010200000007000000849ECDAA4F765A407B4CA4349B01354066CA3D1350765A40053C1F549801354037A5619D4F765A406578A2DA960135407E9C7AEE4E765A40250516C09401354049449D5E4E765A406770A5E89201354020F69DBA4D765A40759A6093900135403AA6385849765A40FFB4AC5681013540	65.66156082371923	1
79	Đường nội bộ	0105000020E610000001000000010200000004000000AAD381AC27765A404BC4002E6D013540D8005B142C765A40D4EFC2D66C013540BA5ADDA02C765A40DAF4B1CC6C0135407896C5692D765A40637C98BD6C013540	38.93911585378444	1
80	Đường nội bộ	0105000020E61000000100000001020000000500000047C19D5530765A402B5492D0F1003540E10F9AB830765A407F2A1323F0003540408B000231765A40BB48FCE5EE00354046031D5231765A4033F55F8CED003540B383A5153A765A4052D735B5C7003540	97.33076469083309	1
81	Đường nội bộ	0105000020E61000000100000001020000000600000046031D5231765A4033F55F8CED00354087EF0E3A32765A40B56BE7A0F0003540DEF7B9EB36765A405FEE93A3000135404FF8B6AA36765A401D6F97A2010135409779066836765A40CFE5BCB50201354044F174F835765A4099840B7904013540	59.06744601642697	1
82	Đường nội bộ	0105000020E6100000010000000102000000020000009B159BA017765A40657506A117013540CBD01D6915765A402FEC7AB317013540	15.037603655998629	1
83	Đường nội bộ	0105000020E610000001000000010200000002000000CBD01D6915765A402FEC7AB3170135407F6D58AE12765A404D614AC917013540	18.51632109163231	1
84	Đường nội bộ	0105000020E610000001000000010200000002000000F312AD2619765A4041FB4795170135409B159BA017765A40657506A117013540	10.336219780566186	1
85	Đường nội bộ	0105000020E6100000010000000102000000040000002AF812CFFE755A40B4F85E8DFD00354018175811FF755A40063C7A0D0B0135407231AB1CFF755A4058D240E20D0135407764AC36FF755A40738B547314013540	38.929875580326396	1
86	Đường nội bộ	0105000020E6100000010000000102000000030000007764AC36FF755A40738B5473140135406655DF54FF755A4039B69E211C013540A7165B52FF755A40B3637EC921013540	22.641574704123613	1
87	Đường nội bộ	0105000020E6100000010000000102000000020000009C7CD8A8FE755A402BE1071BF70035404E5BC8C8FE755A40491A9249FC003540	8.828185726441172	1
\.


--
-- Data for Name: search_histories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.search_histories (id, session_ip, start_location, end_location, route_distance_meters, created_at) FROM stdin;
a39bbb28-23a5-4239-81c3-755e7dfa01ef	0:0:0:0:0:0:0:1	21.00801021575463,105.84230661392213	21.00538668063241,105.84315419197084	469.01	2026-04-19 10:43:08.672884
7cd13798-a99f-4512-ac46-e554e11fecb8	0:0:0:0:0:0:0:1	21.00426472045559,105.84357261657716	21.00460017755973,105.8445006608963	408.43	2026-04-19 10:43:22.802935
bb0cbb4a-e404-4d0a-beab-83657edc4282	0:0:0:0:0:0:0:1	21.00541660005722,105.84414124488832	21.004815784116225,105.84259629249573	425.99	2026-04-19 10:44:55.947272
b2b20c38-df7e-466f-8ee5-2396bc6cba2b	0:0:0:0:0:0:0:1	21.00554632445682,105.84222614765169	21.004715195819585,105.84254801273347	143.54	2026-04-19 10:47:10.505808
24d9cf35-fa05-4279-84c0-f6bc47b9f0f2	0:0:0:0:0:0:0:1	21.006983540671175,105.8420330286026	21.006988547407953,105.84205985069276	0	2026-04-19 10:47:22.326102
f381e46f-60ee-41dc-a236-497c9ab8c27f	0:0:0:0:0:0:0:1	21.006983540671175,105.8420330286026	21.006988547407953,105.84205985069276	0	2026-04-19 10:47:24.080859
7da7314d-c053-4ca6-b6de-f7c65aba008b	0:0:0:0:0:0:0:1	21.00476231653255,105.84500212927553	21.00485351123865,105.84254701881287	400.08	2026-04-19 10:48:42.800545
163e6730-fb6c-42c8-805d-4ebe558f1507	0:0:0:0:0:0:0:1	21.004555281007438,105.84525704383852	21.00320343393568,105.84674835205078	220.71	2026-04-19 10:57:59.213728
6745de50-6104-4efc-87b9-2b6f5ec2046d	0:0:0:0:0:0:0:1	21.00310325771551,105.84670543670656	21.00755930285343,105.84212422370912	651.26	2026-04-19 10:58:40.335437
2e29ee67-3f1e-49ea-96d7-0e287afe60b1	0:0:0:0:0:0:0:1	21.00523618614585,105.84608316421509	21.007018594691825,105.84208130836488	626.21	2026-04-19 10:58:48.820629
2930aa2a-5493-477c-af7e-f4090815fccf	0:0:0:0:0:0:0:1	21.004014523047445,105.84888339042664	21.005296267679558,105.84419488906862	313.42	2026-04-19 10:58:54.929125
e24f9d01-b897-4a4f-8da9-07e076ddfe60	0:0:0:0:0:0:0:1	21.00455985521018,105.84524095058443	21.003908967427968,105.84760665893556	293.09	2026-04-19 10:59:26.891364
6c303759-14c5-4ec4-93cc-4532f5e54863	0:0:0:0:0:0:0:1	21.006091953162652,105.84623873233795	21.003798836363362,105.84773540496828	252.07	2026-04-19 10:59:46.220556
639d4842-2a3b-4739-b449-ca957dca83f5	0:0:0:0:0:0:0:1	21.005656980691164,105.84221005439758	21.00397469267031,105.84886193275452	633.21	2026-04-19 11:06:31.988923
5d327421-69d0-44fb-ba88-f43a7358bd19	0:0:0:0:0:0:0:1	21.007379303539793,105.84348678588869	21.00319362392826,105.84682345390321	991.72	2026-04-19 11:14:02.18254
e7390db2-7a4a-4bde-bfae-6553ed4f2d6c	0:0:0:0:0:0:0:1	21.00395363584892,105.8476147055626	21.004595193632518,105.84525704383852	1182.49	2026-04-19 11:14:45.84823
150b0ea0-c2af-4364-b110-dfc7a506f0fa	0:0:0:0:0:0:0:1	21.007479437977604,105.84310054779054	21.002522702642352,105.84744572639465	1711.27	2026-04-19 11:20:31.608081
03f24582-77c5-4792-97e7-c951fd801242	0:0:0:0:0:0:0:1	21.00492598882168,105.8449673652649	21.004585525632745,105.8449673652649	911.91	2026-04-19 11:46:22.253506
1c8e78aa-6c6e-4268-8a0b-285af7859df1	0:0:0:0:0:0:0:1	21.00415768740735,105.84692033920133	21.003875489693918,105.8476788659255	0	2026-04-19 12:05:03.304859
bec28e59-0bdf-4542-952b-6bd7b0e13398	0:0:0:0:0:0:0:1	21.005233185426462,105.84605893600643	21.003845289590053,105.84768693643436	0	2026-04-19 12:05:22.489326
9c9e0a4e-5d42-4aef-8ca2-bd5a6e37ee8b	0:0:0:0:0:0:0:1	21.00673508731024,105.84750724142489	21.003840065337457,105.84421367928225	563.06	2026-04-19 12:05:56.819931
89dc2208-715a-4c72-8fa1-d15146dd72a1	0:0:0:0:0:0:0:1	21.00327123208356,105.84677493356685	21.006061578410776,105.84424304942186	439.51	2026-04-19 12:06:13.385806
f44c384b-044a-4bcf-bd4f-d16142b98c26	0:0:0:0:0:0:0:1	21.00446326317467,105.84406599272103	21.006226862308772,105.84310046069218	449.12	2026-04-19 12:06:41.013415
6f620c2a-eb58-43ba-871a-85e1c9eb3f52	0:0:0:0:0:0:0:1	21.005880833472673,105.84221000522918	21.005452721063715,105.84396140131997	488.05	2026-04-19 12:07:05.031517
8a94c534-a294-42d3-8bb0-717d3b80d3ed	0:0:0:0:0:0:0:1	21.006291854090104,105.84262569775566	21.006184134901222,105.84262301572225	0	2026-04-19 12:07:21.135362
0fba46f9-831d-47a2-a5cd-1d07b7370af8	0:0:0:0:0:0:0:1	21.00548521083312,105.8422555771446	21.006372017156927,105.84421882560322	576.76	2026-04-19 12:07:35.51967
dcc8bd0f-617c-47c9-9b4c-aed88d8764b5	0:0:0:0:0:0:0:1	21.001958467375637,105.8488616286127	21.00545511632614,105.84404987874595	442.83	2026-04-19 12:09:23.7204
0c18e578-5ae7-4682-8875-c3f2bdba26de	0:0:0:0:0:0:0:1	21.006952645435508,105.84415708597864	21.00621113830952,105.84408735310987	220.42	2026-04-19 12:11:49.500597
ecaf42a2-018e-4585-bc35-3520ef26961b	0:0:0:0:0:0:0:1	21.005564821660215,105.84222065785418	21.006075862963417,105.84423754698103	603.07	2026-04-19 12:12:04.438869
5e835782-9ebf-4a57-b42a-fc55300a4b7d	0:0:0:0:0:0:0:1	21.00555480122504,105.84223675005464	21.00604580175874,105.84425363918152	603.07	2026-04-19 12:12:12.41401
e2da6a35-e20a-42f1-b084-1b3bf8aa199f	0:0:0:0:0:0:0:1	21.007253255382732,105.84278388487097	21.005289259446904,105.84413562971132	224.44	2026-04-19 12:12:59.157959
35109aae-e809-4eaf-adb4-d2c1384d6383	0:0:0:0:0:0:0:1	21.005237675019742,105.84411963602331	21.00410285396783,105.8441223180567	127.49	2026-04-19 12:20:46.026378
9cccdc5f-0e4d-4743-9bcc-6fe533ae1800	0:0:0:0:0:0:0:1	21.004714038864563,105.84258015060004	21.005240113767243,105.84411427371246	394.42	2026-04-19 12:20:52.57613
d1fced68-eefb-4658-b8af-83bcc750f75e	0:0:0:0:0:0:0:1	21.00476231653255,105.84500212927553	21.006206013689134,105.84397477408238	444.97	2026-04-19 12:23:15.776732
4058cdb8-dc28-488b-91f6-0e13ccef81e0	0:0:0:0:0:0:0:1	21.005650153238797,105.84552498869442	21.00605598006704,105.84424297672284	401.37	2026-04-19 12:23:26.108761
fdd4458b-94b0-4302-8af9-580a7c2f312d	0:0:0:0:0:0:0:1	21.00601088825174,105.84801927976886	21.005800459600188,105.84401768591611	617.07	2026-04-19 12:23:33.546313
12869b1c-9525-41c5-a898-143a4fd002af	0:0:0:0:0:0:0:1	21.00415768740735,105.84692033920133	21.004859408721842,105.8458895664891	0	2026-04-19 12:31:28.73898
30d0847c-a2b5-4c9d-aeaf-e1d1898f7de9	0:0:0:0:0:0:0:1	21.004009607549435,105.84901615580223	21.004859408721842,105.8458895664891	0	2026-04-19 12:31:37.591811
d64a83e3-d575-48b9-8c5f-603eb54bc3e9	0:0:0:0:0:0:0:1	21.004009607549435,105.84901615580223	21.004859408721842,105.8458895664891	0	2026-04-19 12:31:38.999467
7800e01c-d1f7-4ade-8eaa-250694621b98	0:0:0:0:0:0:0:1	21.005660922007046,105.84614189922627	21.003852223716624,105.84767602233869	151.72	2026-04-19 12:31:53.485736
8467b674-81a0-4719-92e6-e01374310a6a	0:0:0:0:0:0:0:1	21.00476231653255,105.84500212927553	21.005203940762843,105.84689816384889	294.86	2026-04-19 12:33:00.636515
7c1cea8b-eb0c-40c2-b0b5-313024473901	0:0:0:0:0:0:0:1	21.0055805571701,105.8468124160085	21.00320414707193,105.84682483365441	166.3	2026-04-19 12:34:17.968262
1a87c1e4-e6fb-46c5-8f74-18188ea6a6e8	0:0:0:0:0:0:0:1	21.0055805571701,105.8468124160085	21.00320414707193,105.84682483365441	166.3	2026-04-19 12:34:19.814765
7e2d0577-67d6-4d90-b2a1-6cf3877859d9	0:0:0:0:0:0:0:1	21.00320414707193,105.84682483365441	21.00415768740735,105.84692033920133	92.79	2026-04-19 12:34:27.646237
651410ff-1772-4cff-9d83-b87e7dcc8b0f	0:0:0:0:0:0:0:1	21.00320414707193,105.84682483365441	21.00415768740735,105.84692033920133	92.79	2026-04-19 12:34:29.111312
bf76ea9d-a9b8-47b3-9f6c-0cc9ce8623e3	0:0:0:0:0:0:0:1	21.003552189349147,105.84706742359222	21.004368863570924,105.84690381955399	0	2026-04-19 12:34:50.826376
dac67c2c-9277-4e4c-a684-2008628b506b	0:0:0:0:0:0:0:1	21.00476231653255,105.84500212927553	21.004009607549435,105.84901615580223	294.86	2026-04-19 12:37:14.713047
4da617d9-5b7e-47ca-b939-5e622569e6d4	0:0:0:0:0:0:0:1	21.00415768740735,105.84692033920133	21.00476231653255,105.84500212927553	294.86	2026-04-19 12:38:27.169034
ff6d696a-5756-4d20-8567-984a9c644be9	0:0:0:0:0:0:0:1	21.00415768740735,105.84692033920133	21.00476231653255,105.84500212927553	294.86	2026-04-19 12:38:32.446789
7b47fa06-0839-4db1-a0d1-44f8a00ba470	0:0:0:0:0:0:0:1	21.004082655280197,105.84489534902224	21.004091414549627,105.84323951903419	536.83	2026-04-19 12:39:46.854156
f40e7754-5e68-4c70-b031-eb04232d9acc	0:0:0:0:0:0:0:1	21.004423854747806,105.84413148671321	21.004859408721842,105.8458895664891	388.81	2026-04-19 12:40:00.066376
1473be28-367d-48be-bae5-ce96ce7470c1	0:0:0:0:0:0:0:1	21.004423854747806,105.84413148671321	21.004859408721842,105.8458895664891	388.81	2026-04-19 12:40:05.276605
5be484ae-f13e-4410-8b4d-e2097e6cc4be	0:0:0:0:0:0:0:1	21.005512633875426,105.84355328032704	21.00320414707193,105.84682483365441	454.4	2026-04-19 12:40:18.698626
51f9106d-30ba-4acf-807d-e1453106001e	0:0:0:0:0:0:0:1	21.00525005298163,105.84691452591308	21.005227472626302,105.84694138804034	0	2026-04-19 12:41:14.699599
46d2188a-34b3-4a8f-8332-dd38ce1e61cd	0:0:0:0:0:0:0:1	21.00320414707193,105.84682483365441	21.004532675961897,105.84527962836924	195.3	2026-04-19 12:43:08.204623
a310519a-c95d-49b2-9abe-5ea9cf3b713e	0:0:0:0:0:0:0:1	21.006255788385594,105.8431537705272	21.006013726328884,105.84622250509993	454.96	2026-04-19 12:44:30.224804
310876fc-a7d8-4d5c-985e-5a88d5926188	0:0:0:0:0:0:0:1	21.006456922615172,105.84622250246589	21.004503214759154,105.84415716886254	506.05	2026-04-19 12:44:44.114186
83dcded7-bf99-422f-a303-d39878f3b1c1	0:0:0:0:0:0:0:1	21.006682075368804,105.84418673936347	21.006215770904102,105.8430142450852	154.71	2026-04-19 12:54:35.16697
53ee24c8-321a-42b7-b31c-32baea4a7024	0:0:0:0:0:0:0:1	21.005557662195855,105.84518712009091	21.006340497944993,105.84420400597584	430.4	2026-04-19 12:58:01.945882
48438298-a1ed-4c48-a4d7-5e8c5260e67b	0:0:0:0:0:0:0:1	21.006574732917574,105.84378709864914	21.00564283587202,105.84527294516013	412.95	2026-04-19 12:58:09.841885
f23c1215-e81b-4781-b461-bc6e5dd0442e	0:0:0:0:0:0:0:1	21.00432285240487,105.8438193285309	21.006145609841592,105.8492043613455	630.11	2026-04-19 12:58:38.105483
c3e55d03-3d91-4139-aff8-1635ca7585f0	0:0:0:0:0:0:0:1	21.00476231653255,105.84500212927553	21.00524983557354,105.84597571904234	294.86	2026-04-19 13:01:46.712824
08ba0038-3eb2-468f-b4b9-3b3368f74ad2	0:0:0:0:0:0:0:1	21.005605757005082,105.84749110269	21.004754017844053,105.84505313431725	368.38	2026-04-19 13:01:56.806516
47fa094f-3eaf-4be3-a560-bb7f8bc9f11f	0:0:0:0:0:0:0:1	21.005605757005082,105.84749110269	21.0045489611691,105.84493667189855	380.05	2026-04-19 13:02:01.612379
44f50474-cd1f-41a7-ac15-fbb5342221b0	0:0:0:0:0:0:0:1	21.005605757005082,105.84749110269	21.00471620357811,105.84329145497004	584.14	2026-04-19 13:02:10.075221
4e69eb31-5030-4627-ba65-60f2b246ea4f	0:0:0:0:0:0:0:1	21.0056504644748,105.84621697473843	21.005625413399915,105.84751507891053	104.7	2026-04-19 13:02:22.442372
bff423e2-ddc8-4732-b159-a3b6e57267cc	0:0:0:0:0:0:0:1	21.00618633906284,105.84503691708848	21.006567221074814,105.8440659604103	209.19	2026-04-19 13:25:07.219326
09de063f-b9de-4936-9687-f5eed352982e	0:0:0:0:0:0:0:1	21.00577550237888,105.84405261082578	21.006567221074814,105.8440659604103	298.77	2026-04-19 13:25:13.000321
76607eec-7583-4286-8a89-389a556794b3	0:0:0:0:0:0:0:1	21.005429293992812,105.84585750078196	21.006567221074814,105.8440659604103	568.38	2026-04-19 13:25:18.906017
84d89123-9228-426c-b9bc-aa08281d3bd5	0:0:0:0:0:0:0:1	21.00568982530859,105.84591650551707	21.006250968136023,105.84308964229935	669.62	2026-04-19 13:25:27.946265
3d95ad84-f69f-473c-89bf-fb18c26d8d53	0:0:0:0:0:0:0:1	21.00439141544965,105.84416794669144	21.003847810747317,105.84419477721048	0	2026-04-19 14:53:58.270682
cfacbae0-5743-42b2-9095-ac4d120896b7	0:0:0:0:0:0:0:1	21.00637180776017,105.84429936457266	21.003860445139544,105.84422159034492	387.71	2026-04-19 15:32:08.533366
e7db3626-5014-4cfa-a29f-151a3bebb963	0:0:0:0:0:0:0:1	21.00604424295033,105.84678322076799	21.005341383804037,105.84747169391159	125.95	2026-04-19 17:41:38.699713
aec51fd9-3ba7-4fc1-a655-05cf9e1a2564	0:0:0:0:0:0:0:1	21.006059266688105,105.84613144397737	21.006187928428957,105.84502158788234	613.4	2026-04-19 17:43:44.8546
fe2a018b-abae-494e-a7e1-67a032b933e3	0:0:0:0:0:0:0:1	21.006993239416186,105.84371209144594	21.00620700002896,105.84414124488832	220.42	2026-04-19 17:52:45.182258
c19cb004-b021-46fd-af06-cd622a1c5dfc	0:0:0:0:0:0:0:1	21.006161928855718,105.84424316883089	21.00620700002896,105.84414124488832	0	2026-04-19 17:52:55.550283
9fe153ee-e7bd-4028-804c-4140b15fc259	0:0:0:0:0:0:0:1	21.006161928855718,105.84424316883089	21.006236149999996,105.8461438	660.41	2026-04-19 17:53:05.964532
6b966d4b-dc02-4459-b315-9afb7520f345	0:0:0:0:0:0:0:1	21.006577216268692,105.84400689702433	21.006386967630036,105.84224487025875	167.83	2026-04-19 18:16:14.329568
8c877679-32c0-4fb6-91d4-aa7413fc9cbd	0:0:0:0:0:0:0:1	21.006565675411604,105.84398864773107	21.006386967630036,105.84224487025875	167.83	2026-04-19 18:16:20.246419
d95f50b6-6e20-4d33-b1ce-fed19074b89b	0:0:0:0:0:0:0:1	21.00415768740735,105.84692033920133	21.006386967630036,105.84224487025875	485.76	2026-04-19 18:16:25.517262
1cafcc57-5da1-4640-8718-2ca301a838c2	0:0:0:0:0:0:0:1	21.00415768740735,105.84692033920133	21.004859408721842,105.8458895664891	0	2026-04-19 18:16:30.381374
96a7efa8-e4c7-44fb-a935-3c9ac49a2b16	0:0:0:0:0:0:0:1	21.006216565010593,105.84710207912913	21.005575258601983,105.84505836966817	357.4	2026-04-19 18:16:40.47375
ad054e4d-9bbe-4d5c-ad29-bfe8fd6b785d	0:0:0:0:0:0:0:1	21.007035408203237,105.84314863491794	21.006911331379765,105.84206906757319	0	2026-04-19 18:17:11.9985
f998f08d-984f-4028-9b1a-adaba82f87dc	0:0:0:0:0:0:0:1	21.006374446731925,105.8443020239535	21.005434394116648,105.84224422277148	576.76	2026-04-19 18:23:39.754051
\.


--
-- Data for Name: spatial_ref_sys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spatial_ref_sys (srid, auth_name, auth_srid, srtext, proj4text) FROM stdin;
\.


--
-- Data for Name: water_layer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.water_layer (id, name, geom) FROM stdin;
0	Hồ Tiền	0106000020E6100000010000000103000000010000001C00000090C01F7EFE755A40C1655FC31D013540BFE8972DFE755A40F672E9A91F01354037C071BEFD755A40A8453305210135401FC65A32FD755A40ADBAB31B220135409D46FF70FC755A40B97CDA9722013540642C89A2F6755A40F3A2C04C25013540AC23A2F3F5755A4047318A2F24013540F448CD68F5755A406B836E8A220135401D554D10F5755A40EA20544E20013540F49084D8F4755A40F792C6681D013540008459B2F4755A40E89BD953170135401E86FB6DF4755A40FE91335E040135401E86FB6DF4755A40BEF6CC9200013540E2E07778F4755A407E271C30FE003540F46272B4F4755A4091FAA188FB0035407181BA37F5755A40B638190BF9003540BE6081F9F5755A402E2D3421F7003540B741EDB7F6755A40ED855D6FF6003540C7246DF4FB755A408FF92587F400354043B6E2D1FC755A408203B573F5003540C6D9194BFD755A40B29BBE43F600354037925F9AFD755A40B16774ACF7003540C6A86BEDFD755A40801F1F3EFA003540D10E6E21FE755A40BAE9E0AAFC003540195F0F81FE755A40BA7FD18A140135401371299DFE755A40168497851B013540BF72CE99FE755A401BE5AAC31B01354090C01F7EFE755A40C1655FC31D013540
1	Đài phun nước Bách Khoa	0106000020E610000001000000010300000001000000140000001148D3EAF5755A40C7C90E3B9D013540D6181989F5755A4086DA80199D013540D6A5EB2EF5755A4009A52F849C0135400CEA5BE6F4755A40F220E28B9B013540B2A1F6B6F4755A40B1C1C2499A013540474AC4A5F4755A4088765FDF98013540F46272B4F4755A4035AC4E73970135408F6C53E1F4755A40A14ED42D960135406549CA27F5755A40BA4E232D95013540059DB580F5755A406D9D6E8F9401354041CC6FE2F5755A400734226294013540A67AD745F6755A40D80BAAB29401354052EFA99CF6755A400DA9A27895013540178F41DDF6755A4089963C9E96013540B79D1100F7755A400CE5E9019801354016BD5301F7755A40FFA6C17E99013540FF4C73E1F6755A40D4F3C9E59A0135402E8CF4A2F6755A40F8DD19129C013540AC96CF4DF6755A40FDF675E09C0135401148D3EAF5755A40C7C90E3B9D013540
2	Bể bơi Bách khoa	0106000020E61000000100000001030000000100000005000000ACA972C234765A4080D6F34DEA003540ACA972C234765A40F0C8F34DEA00354004AA72C234765A40F0C8F34DEA00354004AA72C234765A4080D6F34DEA003540ACA972C234765A4080D6F34DEA003540
3		0106000020E6100000010000000103000000010000000500000084C345D934765A40C849B8F8E9003540A8C945D934765A40C849B8F8E9003540A8C945D934765A40645AB8F8E900354084C345D934765A40645AB8F8E900354084C345D934765A40C849B8F8E9003540
4	\N	0106000020E61000000100000001030000000100000005000000D09BDFC434765A40080531F4E9003540B4C22C353A765A40442F1450D40035400C48CA6F3C765A404492E4A2DC003540043B501637765A40A03D899CF1003540D09BDFC434765A40080531F4E9003540
\.


--
-- Name: building_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.building_details_id_seq', 375, true);


--
-- Name: building_details building_details_building_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.building_details
    ADD CONSTRAINT building_details_building_name_key UNIQUE (building_name);


--
-- Name: building_details building_details_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.building_details
    ADD CONSTRAINT building_details_pkey PRIMARY KEY (id);


--
-- Name: search_histories search_histories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.search_histories
    ADD CONSTRAINT search_histories_pkey PRIMARY KEY (id);


--
-- Name: idx_base_layer_geom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_base_layer_geom ON public.base_layer USING gist (geom);


--
-- Name: idx_building_layer_geom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_building_layer_geom ON public.building_layer USING gist (geom);


--
-- Name: idx_building_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_building_name ON public.building_details USING btree (building_name);


--
-- Name: idx_landscape_layer_geom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_landscape_layer_geom ON public.landscape_layer USING gist (geom);


--
-- Name: idx_poi_layer_geom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_poi_layer_geom ON public.poi_layer USING gist (geom);


--
-- Name: idx_road_layer_geom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_road_layer_geom ON public.road_layer USING gist (geom);


--
-- Name: idx_water_layer_geom; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_water_layer_geom ON public.water_layer USING gist (geom);


--
-- Name: ix_base_layer_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_base_layer_id ON public.base_layer USING btree (id);


--
-- Name: ix_building_layer_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_building_layer_id ON public.building_layer USING btree (id);


--
-- Name: ix_landscape_layer_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_landscape_layer_id ON public.landscape_layer USING btree (id);


--
-- Name: ix_poi_layer_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_poi_layer_id ON public.poi_layer USING btree (id);


--
-- Name: ix_road_layer_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_road_layer_id ON public.road_layer USING btree (id);


--
-- Name: ix_water_layer_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_water_layer_id ON public.water_layer USING btree (id);


--
-- PostgreSQL database dump complete
--

\unrestrict 7Cluz6fbTCUHrNipIcYPQ3QkPOzgphB6cURY7MEyzuem3XGv0Al2uFWq1AtOOnD


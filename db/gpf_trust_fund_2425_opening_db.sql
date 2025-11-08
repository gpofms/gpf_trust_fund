--
-- PostgreSQL database dump
--

-- Dumped from database version 14.2
-- Dumped by pg_dump version 14.2

-- Started on 2024-12-30 17:56:17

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

--
-- TOC entry 4 (class 2615 OID 37551724)
-- Name: gpf; Type: SCHEMA; Schema: -; Owner: gmbports
--

CREATE SCHEMA gpf;


ALTER SCHEMA gpf OWNER TO gmbports;

--
-- TOC entry 7 (class 2615 OID 83165276)
-- Name: gpf_2425; Type: SCHEMA; Schema: -; Owner: gmbports
--

CREATE SCHEMA gpf_2425;


ALTER SCHEMA gpf_2425 OWNER TO gmbports;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 228 (class 1259 OID 38007903)
-- Name: entries; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.entries (
    id bigint NOT NULL,
    tag_id bigint,
    entrytype_id bigint NOT NULL,
    number bigint,
    date date NOT NULL,
    dr_total numeric(25,2) DEFAULT 0.00 NOT NULL,
    cr_total numeric(25,2) DEFAULT 0.00 NOT NULL,
    narration character varying(500) NOT NULL
);


ALTER TABLE gpf.entries OWNER TO gmbports;

--
-- TOC entry 227 (class 1259 OID 38007902)
-- Name: entries_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.entries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.entries_id_seq OWNER TO gmbports;

--
-- TOC entry 3634 (class 0 OID 0)
-- Dependencies: 227
-- Name: entries_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.entries_id_seq OWNED BY gpf.entries.id;


--
-- TOC entry 230 (class 1259 OID 38007914)
-- Name: entryitems; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.entryitems (
    id bigint NOT NULL,
    entry_id bigint NOT NULL,
    ledger_id bigint NOT NULL,
    amount numeric(25,2) DEFAULT 0.00 NOT NULL,
    dc character(1) NOT NULL,
    reconciliation_date date
);


ALTER TABLE gpf.entryitems OWNER TO gmbports;

--
-- TOC entry 229 (class 1259 OID 38007913)
-- Name: entryitems_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.entryitems_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.entryitems_id_seq OWNER TO gmbports;

--
-- TOC entry 3635 (class 0 OID 0)
-- Dependencies: 229
-- Name: entryitems_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.entryitems_id_seq OWNED BY gpf.entryitems.id;


--
-- TOC entry 224 (class 1259 OID 38007879)
-- Name: entrytypes; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.entrytypes (
    id bigint NOT NULL,
    label character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255) NOT NULL,
    base_type integer DEFAULT 0 NOT NULL,
    numbering integer DEFAULT 1 NOT NULL,
    prefix character varying(255) NOT NULL,
    suffix character varying(255) NOT NULL,
    zero_padding integer DEFAULT 0 NOT NULL,
    restriction_bankcash integer DEFAULT 1 NOT NULL
);


ALTER TABLE gpf.entrytypes OWNER TO gmbports;

--
-- TOC entry 223 (class 1259 OID 38007878)
-- Name: entrytypes_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.entrytypes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.entrytypes_id_seq OWNER TO gmbports;

--
-- TOC entry 3636 (class 0 OID 0)
-- Dependencies: 223
-- Name: entrytypes_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.entrytypes_id_seq OWNED BY gpf.entrytypes.id;


--
-- TOC entry 220 (class 1259 OID 38007846)
-- Name: groups; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.groups (
    id bigint NOT NULL,
    parent_id bigint DEFAULT '0'::bigint,
    name character varying(255) NOT NULL,
    code character varying(255) DEFAULT NULL::character varying,
    affects_gross integer DEFAULT 0 NOT NULL
);


ALTER TABLE gpf.groups OWNER TO gmbports;

--
-- TOC entry 219 (class 1259 OID 38007845)
-- Name: groups_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.groups_id_seq OWNER TO gmbports;

--
-- TOC entry 3637 (class 0 OID 0)
-- Dependencies: 219
-- Name: groups_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.groups_id_seq OWNED BY gpf.groups.id;


--
-- TOC entry 222 (class 1259 OID 38007862)
-- Name: ledgers; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.ledgers (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    code character varying(255) DEFAULT NULL::character varying,
    op_balance numeric(25,2) DEFAULT 0.00 NOT NULL,
    op_balance_dc character(1) NOT NULL,
    type integer DEFAULT 0 NOT NULL,
    reconciliation integer DEFAULT 0 NOT NULL,
    notes character varying(500) NOT NULL
);


ALTER TABLE gpf.ledgers OWNER TO gmbports;

--
-- TOC entry 221 (class 1259 OID 38007861)
-- Name: ledgers_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.ledgers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.ledgers_id_seq OWNER TO gmbports;

--
-- TOC entry 3638 (class 0 OID 0)
-- Dependencies: 221
-- Name: ledgers_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.ledgers_id_seq OWNED BY gpf.ledgers.id;


--
-- TOC entry 234 (class 1259 OID 38007943)
-- Name: logs; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.logs (
    id bigint NOT NULL,
    date timestamp without time zone NOT NULL,
    level integer NOT NULL,
    host_ip character varying(25) NOT NULL,
    "user" character varying(25) NOT NULL,
    url character varying(255) NOT NULL,
    user_agent character varying(100) NOT NULL,
    message character varying(255) NOT NULL
);


ALTER TABLE gpf.logs OWNER TO gmbports;

--
-- TOC entry 233 (class 1259 OID 38007942)
-- Name: logs_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.logs_id_seq OWNER TO gmbports;

--
-- TOC entry 3639 (class 0 OID 0)
-- Dependencies: 233
-- Name: logs_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.logs_id_seq OWNED BY gpf.logs.id;


--
-- TOC entry 232 (class 1259 OID 38007922)
-- Name: settings; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.settings (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    address character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    fy_start date NOT NULL,
    fy_end date NOT NULL,
    currency_symbol character varying(100) NOT NULL,
    currency_format character varying(100) NOT NULL,
    decimal_places integer DEFAULT 2 NOT NULL,
    date_format character varying(100) NOT NULL,
    timezone character varying(100) NOT NULL,
    manage_inventory integer DEFAULT 0 NOT NULL,
    account_locked integer DEFAULT 0 NOT NULL,
    email_use_default integer DEFAULT 0 NOT NULL,
    email_protocol character varying(10) NOT NULL,
    email_host character varying(255) NOT NULL,
    email_port integer NOT NULL,
    email_tls integer DEFAULT 0 NOT NULL,
    email_username character varying(255) NOT NULL,
    email_password character varying(255) NOT NULL,
    email_from character varying(255) NOT NULL,
    print_paper_height numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_paper_width numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_top numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_bottom numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_left numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_right numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_orientation character(1) NOT NULL,
    print_page_format character(1) NOT NULL,
    database_version integer NOT NULL,
    settings character varying(2048) DEFAULT NULL::character varying
);


ALTER TABLE gpf.settings OWNER TO gmbports;

--
-- TOC entry 231 (class 1259 OID 38007921)
-- Name: settings_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.settings_id_seq OWNER TO gmbports;

--
-- TOC entry 3640 (class 0 OID 0)
-- Dependencies: 231
-- Name: settings_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.settings_id_seq OWNED BY gpf.settings.id;


--
-- TOC entry 226 (class 1259 OID 38007894)
-- Name: tags; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.tags (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    color character(6) NOT NULL,
    background character(6) NOT NULL
);


ALTER TABLE gpf.tags OWNER TO gmbports;

--
-- TOC entry 225 (class 1259 OID 38007893)
-- Name: tags_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.tags_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.tags_id_seq OWNER TO gmbports;

--
-- TOC entry 3641 (class 0 OID 0)
-- Dependencies: 225
-- Name: tags_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.tags_id_seq OWNED BY gpf.tags.id;


--
-- TOC entry 212 (class 1259 OID 37551726)
-- Name: wzaccounts; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.wzaccounts (
    id integer NOT NULL,
    label character varying(255) NOT NULL,
    db_datasource character varying(255) DEFAULT NULL::character varying,
    db_database character varying(255) DEFAULT NULL::character varying,
    db_host character varying(255) DEFAULT NULL::character varying,
    db_port integer,
    db_login character varying(255) DEFAULT NULL::character varying,
    db_password character varying(255) DEFAULT NULL::character varying,
    db_prefix character varying(255) DEFAULT NULL::character varying,
    db_persistent character varying(255) DEFAULT NULL::character varying,
    db_schema character varying(255) DEFAULT NULL::character varying,
    db_unixsocket character varying(255) DEFAULT NULL::character varying,
    db_settings character varying(255) DEFAULT NULL::character varying,
    ssl_key character varying(255) DEFAULT NULL::character varying,
    ssl_cert character varying(255) DEFAULT NULL::character varying,
    ssl_ca character varying(255) DEFAULT NULL::character varying,
    hidden integer DEFAULT 0 NOT NULL,
    others character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE gpf.wzaccounts OWNER TO gmbports;

--
-- TOC entry 211 (class 1259 OID 37551725)
-- Name: wzaccounts_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.wzaccounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.wzaccounts_id_seq OWNER TO gmbports;

--
-- TOC entry 3642 (class 0 OID 0)
-- Dependencies: 211
-- Name: wzaccounts_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.wzaccounts_id_seq OWNED BY gpf.wzaccounts.id;


--
-- TOC entry 216 (class 1259 OID 37551771)
-- Name: wzsettings; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.wzsettings (
    id integer NOT NULL,
    sitename character varying(255) DEFAULT NULL::character varying,
    drcr_toby character varying(255) DEFAULT NULL::character varying,
    enable_logging integer DEFAULT 0 NOT NULL,
    row_count integer DEFAULT 10 NOT NULL,
    user_registration integer DEFAULT 0 NOT NULL,
    admin_verification integer DEFAULT 0 NOT NULL,
    email_verification integer DEFAULT 0 NOT NULL,
    email_protocol character varying(255) DEFAULT NULL::character varying,
    email_host character varying(255) DEFAULT NULL::character varying,
    email_port integer DEFAULT 0,
    email_tls integer DEFAULT 0,
    email_username character varying(255) DEFAULT NULL::character varying,
    email_password character varying(255) DEFAULT NULL::character varying,
    email_from character varying(255) DEFAULT NULL::character varying,
    others character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE gpf.wzsettings OWNER TO gmbports;

--
-- TOC entry 215 (class 1259 OID 37551770)
-- Name: wzsettings_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.wzsettings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.wzsettings_id_seq OWNER TO gmbports;

--
-- TOC entry 3643 (class 0 OID 0)
-- Dependencies: 215
-- Name: wzsettings_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.wzsettings_id_seq OWNED BY gpf.wzsettings.id;


--
-- TOC entry 218 (class 1259 OID 37551795)
-- Name: wzuseraccounts; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.wzuseraccounts (
    id integer NOT NULL,
    wzuser_id integer NOT NULL,
    wzaccount_id integer NOT NULL,
    role character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE gpf.wzuseraccounts OWNER TO gmbports;

--
-- TOC entry 217 (class 1259 OID 37551794)
-- Name: wzuseraccounts_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.wzuseraccounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.wzuseraccounts_id_seq OWNER TO gmbports;

--
-- TOC entry 3644 (class 0 OID 0)
-- Dependencies: 217
-- Name: wzuseraccounts_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.wzuseraccounts_id_seq OWNED BY gpf.wzuseraccounts.id;


--
-- TOC entry 214 (class 1259 OID 37551750)
-- Name: wzusers; Type: TABLE; Schema: gpf; Owner: gmbports
--

CREATE TABLE gpf.wzusers (
    id integer NOT NULL,
    username character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    fullname character varying(255) DEFAULT NULL::character varying,
    email character varying(255) DEFAULT NULL::character varying,
    timezone character varying(255) DEFAULT NULL::character varying,
    role character varying(255) DEFAULT NULL::character varying,
    status integer DEFAULT 0 NOT NULL,
    verification_key character varying(255) DEFAULT NULL::character varying,
    email_verified integer DEFAULT 0 NOT NULL,
    admin_verified integer DEFAULT 0 NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    all_accounts integer DEFAULT 0 NOT NULL,
    default_account integer DEFAULT 0 NOT NULL,
    others character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE gpf.wzusers OWNER TO gmbports;

--
-- TOC entry 213 (class 1259 OID 37551749)
-- Name: wzusers_id_seq; Type: SEQUENCE; Schema: gpf; Owner: gmbports
--

CREATE SEQUENCE gpf.wzusers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf.wzusers_id_seq OWNER TO gmbports;

--
-- TOC entry 3645 (class 0 OID 0)
-- Dependencies: 213
-- Name: wzusers_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf; Owner: gmbports
--

ALTER SEQUENCE gpf.wzusers_id_seq OWNED BY gpf.wzusers.id;


--
-- TOC entry 244 (class 1259 OID 83165335)
-- Name: entries; Type: TABLE; Schema: gpf_2425; Owner: gmbports
--

CREATE TABLE gpf_2425.entries (
    id bigint NOT NULL,
    tag_id bigint,
    entrytype_id bigint NOT NULL,
    number bigint,
    date date NOT NULL,
    dr_total numeric(25,2) DEFAULT 0.00 NOT NULL,
    cr_total numeric(25,2) DEFAULT 0.00 NOT NULL,
    narration character varying(500) NOT NULL
);


ALTER TABLE gpf_2425.entries OWNER TO gmbports;

--
-- TOC entry 243 (class 1259 OID 83165334)
-- Name: entries_id_seq; Type: SEQUENCE; Schema: gpf_2425; Owner: gmbports
--

CREATE SEQUENCE gpf_2425.entries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf_2425.entries_id_seq OWNER TO gmbports;

--
-- TOC entry 3646 (class 0 OID 0)
-- Dependencies: 243
-- Name: entries_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf_2425; Owner: gmbports
--

ALTER SEQUENCE gpf_2425.entries_id_seq OWNED BY gpf_2425.entries.id;


--
-- TOC entry 246 (class 1259 OID 83165346)
-- Name: entryitems; Type: TABLE; Schema: gpf_2425; Owner: gmbports
--

CREATE TABLE gpf_2425.entryitems (
    id bigint NOT NULL,
    entry_id bigint NOT NULL,
    ledger_id bigint NOT NULL,
    amount numeric(25,2) DEFAULT 0.00 NOT NULL,
    dc character(1) NOT NULL,
    reconciliation_date date
);


ALTER TABLE gpf_2425.entryitems OWNER TO gmbports;

--
-- TOC entry 245 (class 1259 OID 83165345)
-- Name: entryitems_id_seq; Type: SEQUENCE; Schema: gpf_2425; Owner: gmbports
--

CREATE SEQUENCE gpf_2425.entryitems_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf_2425.entryitems_id_seq OWNER TO gmbports;

--
-- TOC entry 3647 (class 0 OID 0)
-- Dependencies: 245
-- Name: entryitems_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf_2425; Owner: gmbports
--

ALTER SEQUENCE gpf_2425.entryitems_id_seq OWNED BY gpf_2425.entryitems.id;


--
-- TOC entry 240 (class 1259 OID 83165311)
-- Name: entrytypes; Type: TABLE; Schema: gpf_2425; Owner: gmbports
--

CREATE TABLE gpf_2425.entrytypes (
    id bigint NOT NULL,
    label character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255) NOT NULL,
    base_type integer DEFAULT 0 NOT NULL,
    numbering integer DEFAULT 1 NOT NULL,
    prefix character varying(255) NOT NULL,
    suffix character varying(255) NOT NULL,
    zero_padding integer DEFAULT 0 NOT NULL,
    restriction_bankcash integer DEFAULT 1 NOT NULL
);


ALTER TABLE gpf_2425.entrytypes OWNER TO gmbports;

--
-- TOC entry 239 (class 1259 OID 83165310)
-- Name: entrytypes_id_seq; Type: SEQUENCE; Schema: gpf_2425; Owner: gmbports
--

CREATE SEQUENCE gpf_2425.entrytypes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf_2425.entrytypes_id_seq OWNER TO gmbports;

--
-- TOC entry 3648 (class 0 OID 0)
-- Dependencies: 239
-- Name: entrytypes_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf_2425; Owner: gmbports
--

ALTER SEQUENCE gpf_2425.entrytypes_id_seq OWNED BY gpf_2425.entrytypes.id;


--
-- TOC entry 236 (class 1259 OID 83165278)
-- Name: groups; Type: TABLE; Schema: gpf_2425; Owner: gmbports
--

CREATE TABLE gpf_2425.groups (
    id bigint NOT NULL,
    parent_id bigint DEFAULT '0'::bigint,
    name character varying(255) NOT NULL,
    code character varying(255) DEFAULT NULL::character varying,
    affects_gross integer DEFAULT 0 NOT NULL
);


ALTER TABLE gpf_2425.groups OWNER TO gmbports;

--
-- TOC entry 235 (class 1259 OID 83165277)
-- Name: groups_id_seq; Type: SEQUENCE; Schema: gpf_2425; Owner: gmbports
--

CREATE SEQUENCE gpf_2425.groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf_2425.groups_id_seq OWNER TO gmbports;

--
-- TOC entry 3649 (class 0 OID 0)
-- Dependencies: 235
-- Name: groups_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf_2425; Owner: gmbports
--

ALTER SEQUENCE gpf_2425.groups_id_seq OWNED BY gpf_2425.groups.id;


--
-- TOC entry 238 (class 1259 OID 83165294)
-- Name: ledgers; Type: TABLE; Schema: gpf_2425; Owner: gmbports
--

CREATE TABLE gpf_2425.ledgers (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    code character varying(255) DEFAULT NULL::character varying,
    op_balance numeric(25,2) DEFAULT 0.00 NOT NULL,
    op_balance_dc character(1) NOT NULL,
    type integer DEFAULT 0 NOT NULL,
    reconciliation integer DEFAULT 0 NOT NULL,
    notes character varying(500) NOT NULL
);


ALTER TABLE gpf_2425.ledgers OWNER TO gmbports;

--
-- TOC entry 237 (class 1259 OID 83165293)
-- Name: ledgers_id_seq; Type: SEQUENCE; Schema: gpf_2425; Owner: gmbports
--

CREATE SEQUENCE gpf_2425.ledgers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf_2425.ledgers_id_seq OWNER TO gmbports;

--
-- TOC entry 3650 (class 0 OID 0)
-- Dependencies: 237
-- Name: ledgers_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf_2425; Owner: gmbports
--

ALTER SEQUENCE gpf_2425.ledgers_id_seq OWNED BY gpf_2425.ledgers.id;


--
-- TOC entry 250 (class 1259 OID 83165375)
-- Name: logs; Type: TABLE; Schema: gpf_2425; Owner: gmbports
--

CREATE TABLE gpf_2425.logs (
    id bigint NOT NULL,
    date timestamp without time zone NOT NULL,
    level integer NOT NULL,
    host_ip character varying(25) NOT NULL,
    "user" character varying(25) NOT NULL,
    url character varying(255) NOT NULL,
    user_agent character varying(100) NOT NULL,
    message character varying(255) NOT NULL
);


ALTER TABLE gpf_2425.logs OWNER TO gmbports;

--
-- TOC entry 249 (class 1259 OID 83165374)
-- Name: logs_id_seq; Type: SEQUENCE; Schema: gpf_2425; Owner: gmbports
--

CREATE SEQUENCE gpf_2425.logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf_2425.logs_id_seq OWNER TO gmbports;

--
-- TOC entry 3651 (class 0 OID 0)
-- Dependencies: 249
-- Name: logs_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf_2425; Owner: gmbports
--

ALTER SEQUENCE gpf_2425.logs_id_seq OWNED BY gpf_2425.logs.id;


--
-- TOC entry 248 (class 1259 OID 83165354)
-- Name: settings; Type: TABLE; Schema: gpf_2425; Owner: gmbports
--

CREATE TABLE gpf_2425.settings (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    address character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    fy_start date NOT NULL,
    fy_end date NOT NULL,
    currency_symbol character varying(100) NOT NULL,
    currency_format character varying(100) NOT NULL,
    decimal_places integer DEFAULT 2 NOT NULL,
    date_format character varying(100) NOT NULL,
    timezone character varying(100) NOT NULL,
    manage_inventory integer DEFAULT 0 NOT NULL,
    account_locked integer DEFAULT 0 NOT NULL,
    email_use_default integer DEFAULT 0 NOT NULL,
    email_protocol character varying(10) NOT NULL,
    email_host character varying(255) NOT NULL,
    email_port integer NOT NULL,
    email_tls integer DEFAULT 0 NOT NULL,
    email_username character varying(255) NOT NULL,
    email_password character varying(255) NOT NULL,
    email_from character varying(255) NOT NULL,
    print_paper_height numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_paper_width numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_top numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_bottom numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_left numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_margin_right numeric(10,3) DEFAULT 0.0 NOT NULL,
    print_orientation character(1) NOT NULL,
    print_page_format character(1) NOT NULL,
    database_version integer NOT NULL,
    settings character varying(2048) DEFAULT NULL::character varying
);


ALTER TABLE gpf_2425.settings OWNER TO gmbports;

--
-- TOC entry 247 (class 1259 OID 83165353)
-- Name: settings_id_seq; Type: SEQUENCE; Schema: gpf_2425; Owner: gmbports
--

CREATE SEQUENCE gpf_2425.settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf_2425.settings_id_seq OWNER TO gmbports;

--
-- TOC entry 3652 (class 0 OID 0)
-- Dependencies: 247
-- Name: settings_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf_2425; Owner: gmbports
--

ALTER SEQUENCE gpf_2425.settings_id_seq OWNED BY gpf_2425.settings.id;


--
-- TOC entry 242 (class 1259 OID 83165326)
-- Name: tags; Type: TABLE; Schema: gpf_2425; Owner: gmbports
--

CREATE TABLE gpf_2425.tags (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    color character(6) NOT NULL,
    background character(6) NOT NULL
);


ALTER TABLE gpf_2425.tags OWNER TO gmbports;

--
-- TOC entry 241 (class 1259 OID 83165325)
-- Name: tags_id_seq; Type: SEQUENCE; Schema: gpf_2425; Owner: gmbports
--

CREATE SEQUENCE gpf_2425.tags_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE gpf_2425.tags_id_seq OWNER TO gmbports;

--
-- TOC entry 3653 (class 0 OID 0)
-- Dependencies: 241
-- Name: tags_id_seq; Type: SEQUENCE OWNED BY; Schema: gpf_2425; Owner: gmbports
--

ALTER SEQUENCE gpf_2425.tags_id_seq OWNED BY gpf_2425.tags.id;


--
-- TOC entry 3323 (class 2604 OID 38007906)
-- Name: entries id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.entries ALTER COLUMN id SET DEFAULT nextval('gpf.entries_id_seq'::regclass);


--
-- TOC entry 3326 (class 2604 OID 38007917)
-- Name: entryitems id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.entryitems ALTER COLUMN id SET DEFAULT nextval('gpf.entryitems_id_seq'::regclass);


--
-- TOC entry 3317 (class 2604 OID 38007882)
-- Name: entrytypes id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.entrytypes ALTER COLUMN id SET DEFAULT nextval('gpf.entrytypes_id_seq'::regclass);


--
-- TOC entry 3308 (class 2604 OID 38007849)
-- Name: groups id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.groups ALTER COLUMN id SET DEFAULT nextval('gpf.groups_id_seq'::regclass);


--
-- TOC entry 3312 (class 2604 OID 38007865)
-- Name: ledgers id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.ledgers ALTER COLUMN id SET DEFAULT nextval('gpf.ledgers_id_seq'::regclass);


--
-- TOC entry 3341 (class 2604 OID 38007946)
-- Name: logs id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.logs ALTER COLUMN id SET DEFAULT nextval('gpf.logs_id_seq'::regclass);


--
-- TOC entry 3332 (class 2604 OID 38007925)
-- Name: settings id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.settings ALTER COLUMN id SET DEFAULT nextval('gpf.settings_id_seq'::regclass);


--
-- TOC entry 3322 (class 2604 OID 38007897)
-- Name: tags id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.tags ALTER COLUMN id SET DEFAULT nextval('gpf.tags_id_seq'::regclass);


--
-- TOC entry 3261 (class 2604 OID 37551729)
-- Name: wzaccounts id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.wzaccounts ALTER COLUMN id SET DEFAULT nextval('gpf.wzaccounts_id_seq'::regclass);


--
-- TOC entry 3290 (class 2604 OID 37551774)
-- Name: wzsettings id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.wzsettings ALTER COLUMN id SET DEFAULT nextval('gpf.wzsettings_id_seq'::regclass);


--
-- TOC entry 3306 (class 2604 OID 37551798)
-- Name: wzuseraccounts id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.wzuseraccounts ALTER COLUMN id SET DEFAULT nextval('gpf.wzuseraccounts_id_seq'::regclass);


--
-- TOC entry 3277 (class 2604 OID 37551753)
-- Name: wzusers id; Type: DEFAULT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.wzusers ALTER COLUMN id SET DEFAULT nextval('gpf.wzusers_id_seq'::regclass);


--
-- TOC entry 3357 (class 2604 OID 83165338)
-- Name: entries id; Type: DEFAULT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entries ALTER COLUMN id SET DEFAULT nextval('gpf_2425.entries_id_seq'::regclass);


--
-- TOC entry 3360 (class 2604 OID 83165349)
-- Name: entryitems id; Type: DEFAULT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entryitems ALTER COLUMN id SET DEFAULT nextval('gpf_2425.entryitems_id_seq'::regclass);


--
-- TOC entry 3351 (class 2604 OID 83165314)
-- Name: entrytypes id; Type: DEFAULT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entrytypes ALTER COLUMN id SET DEFAULT nextval('gpf_2425.entrytypes_id_seq'::regclass);


--
-- TOC entry 3342 (class 2604 OID 83165281)
-- Name: groups id; Type: DEFAULT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.groups ALTER COLUMN id SET DEFAULT nextval('gpf_2425.groups_id_seq'::regclass);


--
-- TOC entry 3346 (class 2604 OID 83165297)
-- Name: ledgers id; Type: DEFAULT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.ledgers ALTER COLUMN id SET DEFAULT nextval('gpf_2425.ledgers_id_seq'::regclass);


--
-- TOC entry 3375 (class 2604 OID 83165378)
-- Name: logs id; Type: DEFAULT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.logs ALTER COLUMN id SET DEFAULT nextval('gpf_2425.logs_id_seq'::regclass);


--
-- TOC entry 3362 (class 2604 OID 83165357)
-- Name: settings id; Type: DEFAULT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.settings ALTER COLUMN id SET DEFAULT nextval('gpf_2425.settings_id_seq'::regclass);


--
-- TOC entry 3356 (class 2604 OID 83165329)
-- Name: tags id; Type: DEFAULT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.tags ALTER COLUMN id SET DEFAULT nextval('gpf_2425.tags_id_seq'::regclass);


--
-- TOC entry 3606 (class 0 OID 38007903)
-- Dependencies: 228
-- Data for Name: entries; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (1, 1, 4, 1, '2023-04-03', 253000.00, 253000.00, 'SBI-JV/03-Apr-23/1');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (2, 1, 4, 2, '2023-04-03', 209000.00, 209000.00, 'SBI-JV/03-Apr-23/2');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (3, 1, 4, 3, '2023-04-03', 367000.00, 367000.00, 'SBI-JV/03-Apr-23/3');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (4, 1, 4, 4, '2023-04-03', 1041000.00, 1041000.00, 'SBI-JV/03-Apr-23/4');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (5, 1, 4, 5, '2023-04-03', 1976298.00, 1976298.00, 'SBI-JV/03-Apr-23/5');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (6, 1, 4, 6, '2023-04-03', 142186.00, 142186.00, 'SBI-JV/03-Apr-23/6');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (7, 1, 4, 7, '2023-04-03', 1265717.00, 1265717.00, 'SBI-JV/03-Apr-23/7');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (8, 1, 4, 8, '2023-04-03', 650778.00, 650778.00, 'SBI-JV/03-Apr-23/8');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (9, 1, 4, 9, '2023-04-03', 222389.00, 222389.00, 'SBI-JV/03-Apr-23/9');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (10, 1, 4, 10, '2023-04-03', 568500.00, 568500.00, 'SBI-JV/03-Apr-23/10');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (12, 1, 4, 12, '2023-04-03', 470000.00, 470000.00, 'SBI-JV/03-Apr-23/12');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (13, 1, 4, 13, '2023-04-03', 7500.00, 7500.00, 'SBI-JV/03-Apr-23/13');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (14, 1, 4, 14, '2023-04-03', 1185500.00, 1185500.00, 'SBI-JV/03-Apr-23/14');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (15, 1, 4, 15, '2023-05-01', 250000.00, 250000.00, 'SBI-JV/01-May-23/15');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (16, 1, 4, 16, '2023-05-01', 209000.00, 209000.00, 'SBI-JV/01-May-23/16');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (17, 1, 4, 17, '2023-05-01', 322000.00, 322000.00, 'SBI-JV/01-May-23/17');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (18, 1, 4, 18, '2023-05-01', 1015000.00, 1015000.00, 'SBI-JV/01-May-23/18');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (19, 1, 4, 19, '2023-05-01', 2014798.00, 2014798.00, 'SBI-JV/01-May-23/19');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (20, 1, 4, 20, '2023-05-01', 137186.00, 137186.00, 'SBI-JV/01-May-23/20');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (21, 1, 4, 21, '2023-05-01', 1630117.00, 1630117.00, 'SBI-JV/01-May-23/21');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (22, 1, 4, 22, '2023-05-01', 650778.00, 650778.00, 'SBI-JV/01-May-23/22');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (23, 1, 4, 23, '2023-05-01', 222389.00, 222389.00, 'SBI-JV/01-May-23/23');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (24, 1, 4, 24, '2023-05-01', 543500.00, 543500.00, 'SBI-JV/01-May-23/24');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (25, 1, 4, 25, '2023-05-01', 435500.00, 435500.00, 'SBI-JV/01-May-23/25');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (26, 1, 4, 26, '2023-05-01', 481000.00, 481000.00, 'SBI-JV/01-May-23/26');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (27, 1, 4, 27, '2023-05-01', 7500.00, 7500.00, 'SBI-JV/01-May-23/27');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (28, 1, 4, 28, '2023-05-01', 1145500.00, 1145500.00, 'SBI-JV/01-May-23/28');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (29, 1, 4, 29, '2023-06-01', 250000.00, 250000.00, 'SBI-JV/01-Jun-23/29');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (30, 1, 4, 30, '2023-06-01', 209000.00, 209000.00, 'SBI-JV/01-Jun-23/30');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (31, 1, 4, 31, '2023-06-01', 332000.00, 332000.00, 'SBI-JV/01-Jun-23/31');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (32, 1, 4, 32, '2023-06-01', 975000.00, 975000.00, 'SBI-JV/01-Jun-23/32');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (33, 1, 4, 33, '2023-06-01', 1973798.00, 1973798.00, 'SBI-JV/01-Jun-23/33');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (34, 1, 4, 34, '2023-06-01', 137186.00, 137186.00, 'SBI-JV/01-Jun-23/34');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (36, 1, 4, 36, '2023-06-01', 655778.00, 655778.00, 'SBI-JV/01-Jun-23/36');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (37, 1, 4, 37, '2023-06-01', 222389.00, 222389.00, 'SBI-JV/01-Jun-23/37');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (38, 1, 4, 38, '2023-06-01', 535500.00, 535500.00, 'SBI-JV/01-Jun-23/38');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (39, 1, 4, 39, '2023-06-01', 424000.00, 424000.00, 'SBI-JV/01-Jun-23/39');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (40, 1, 4, 40, '2023-06-01', 481000.00, 481000.00, 'SBI-JV/01-Jun-23/40');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (41, 1, 4, 41, '2023-06-01', 7500.00, 7500.00, 'SBI-JV/01-Jun-23/41');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (42, 1, 4, 42, '2023-06-01', 1091500.00, 1091500.00, 'SBI-JV/01-Jun-23/42');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (43, 1, 4, 43, '2023-07-01', 250000.00, 250000.00, 'SBI-JV/01-Jul-23/43');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (44, 1, 4, 44, '2023-07-01', 209000.00, 209000.00, 'SBI-JV/01-Jul-23/44');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (45, 1, 4, 45, '2023-07-01', 341000.00, 341000.00, 'SBI-JV/01-Jul-23/45');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (46, 1, 4, 46, '2023-07-01', 941500.00, 941500.00, 'SBI-JV/01-Jul-23/46');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (47, 1, 4, 47, '2023-07-01', 1907298.00, 1907298.00, 'SBI-JV/01-Jul-23/47');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (48, 1, 4, 48, '2023-07-01', 131186.00, 131186.00, 'SBI-JV/01-Jul-23/48');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (49, 1, 4, 49, '2023-07-01', 1357377.00, 1357377.00, 'SBI-JV/01-Jul-23/49');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (50, 1, 4, 50, '2023-07-01', 647778.00, 647778.00, 'SBI-JV/01-Jul-23/50');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (51, 1, 4, 51, '2023-07-01', 204389.00, 204389.00, 'SBI-JV/01-Jul-23/51');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (52, 1, 4, 52, '2023-07-01', 520500.00, 520500.00, 'SBI-JV/01-Jul-23/52');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (53, 1, 4, 53, '2023-07-01', 429000.00, 429000.00, 'SBI-JV/01-Jul-23/53');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (54, 1, 4, 54, '2023-07-01', 496000.00, 496000.00, 'SBI-JV/01-Jul-23/54');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (55, 1, 4, 55, '2023-07-01', 7500.00, 7500.00, 'SBI-JV/01-Jul-23/55');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (56, 1, 4, 56, '2023-07-01', 1063505.00, 1063505.00, 'SBI-JV/01-Jul-23/56');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (57, 1, 4, 57, '2023-08-01', 252000.00, 252000.00, 'SBI-JV/01-Aug-23/57');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (58, 1, 4, 58, '2023-08-01', 209000.00, 209000.00, 'SBI-JV/01-Aug-23/58');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (59, 1, 4, 59, '2023-08-01', 331000.00, 331000.00, 'SBI-JV/01-Aug-23/59');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (60, 1, 4, 60, '2023-08-01', 936500.00, 936500.00, 'SBI-JV/01-Aug-23/60');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (61, 1, 4, 61, '2023-08-01', 1757298.00, 1757298.00, 'SBI-JV/01-Aug-23/61');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (62, 1, 4, 62, '2023-08-01', 131186.00, 131186.00, 'SBI-JV/01-Aug-23/62');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (64, 1, 4, 64, '2023-08-01', 647778.00, 647778.00, 'SBI-JV/01-Aug-23/64');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (65, 1, 4, 65, '2023-08-01', 209389.00, 209389.00, 'SBI-JV/01-Aug-23/65');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (66, 1, 4, 66, '2023-08-01', 520500.00, 520500.00, 'SBI-JV/01-Aug-23/66');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (67, 1, 4, 67, '2023-08-01', 417500.00, 417500.00, 'SBI-JV/01-Aug-23/67');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (68, 1, 4, 68, '2023-08-01', 506000.00, 506000.00, 'SBI-JV/01-Aug-23/68');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (69, 1, 4, 69, '2023-08-01', 7500.00, 7500.00, 'SBI-JV/01-Aug-23/69');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (70, 1, 4, 70, '2023-08-01', 1100000.00, 1100000.00, 'SBI-JV/01-Aug-23/70');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (71, 1, 4, 71, '2023-09-01', 252000.00, 252000.00, 'SBI-JV/01-Sep-23/71');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (72, 1, 4, 72, '2023-09-01', 209000.00, 209000.00, 'SBI-JV/01-Sep-23/72');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (73, 1, 4, 73, '2023-09-01', 336000.00, 336000.00, 'SBI-JV/01-Sep-23/73');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (74, 1, 4, 74, '2023-09-01', 926500.00, 926500.00, 'SBI-JV/01-Sep-23/74');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (75, 1, 4, 75, '2023-09-01', 1725798.00, 1725798.00, 'SBI-JV/01-Sep-23/75');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (76, 1, 4, 76, '2023-09-01', 131186.00, 131186.00, 'SBI-JV/01-Sep-23/76');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (78, 1, 4, 78, '2023-09-01', 652778.00, 652778.00, 'SBI-JV/01-Sep-23/78');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (79, 1, 4, 79, '2023-09-01', 217389.00, 217389.00, 'SBI-JV/01-Sep-23/79');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (80, 1, 4, 80, '2023-09-01', 523500.00, 523500.00, 'SBI-JV/01-Sep-23/80');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (81, 1, 4, 81, '2023-09-01', 429500.00, 429500.00, 'SBI-JV/01-Sep-23/81');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (35, 1, 4, 35, '2023-06-01', 1347217.00, 1347217.00, 'SBI-JV/01-Jun-23/35');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (63, 1, 4, 63, '2023-08-01', 1341117.00, 1341117.00, 'SBI-JV/01-Aug-23/63');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (77, 1, 4, 77, '2023-09-01', 1301677.00, 1301677.00, 'SBI-JV/01-Sep-23/77');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (82, 1, 4, 82, '2023-09-01', 501000.00, 501000.00, 'SBI-JV/01-Sep-23/82');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (83, 1, 4, 83, '2023-09-01', 7500.00, 7500.00, 'SBI-JV/01-Sep-23/83');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (84, 1, 4, 84, '2023-09-01', 1053000.00, 1053000.00, 'SBI-JV/01-Sep-23/84');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (85, 1, 4, 85, '2023-10-01', 242000.00, 242000.00, 'SBI-JV/01-Oct-23/85');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (86, 1, 4, 86, '2023-10-01', 209000.00, 209000.00, 'SBI-JV/01-Oct-23/86');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (87, 1, 4, 87, '2023-10-01', 316000.00, 316000.00, 'SBI-JV/01-Oct-23/87');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (88, 1, 4, 88, '2023-10-01', 917500.00, 917500.00, 'SBI-JV/01-Oct-23/88');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (89, 1, 4, 89, '2023-10-01', 1740898.00, 1740898.00, 'SBI-JV/01-Oct-23/89');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (90, 1, 4, 90, '2023-10-01', 123000.00, 123000.00, 'SBI-JV/01-Oct-23/90');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (91, 1, 4, 91, '2023-10-01', 1295017.00, 1295017.00, 'SBI-JV/01-Oct-23/91');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (92, 1, 4, 92, '2023-10-01', 642778.00, 642778.00, 'SBI-JV/01-Oct-23/92');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (93, 1, 4, 93, '2023-10-01', 222389.00, 222389.00, 'SBI-JV/01-Oct-23/93');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (94, 1, 4, 94, '2023-10-01', 523500.00, 523500.00, 'SBI-JV/01-Oct-23/94');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (95, 1, 4, 95, '2023-10-01', 423000.00, 423000.00, 'SBI-JV/01-Oct-23/95');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (96, 1, 4, 96, '2023-10-01', 501000.00, 501000.00, 'SBI-JV/01-Oct-23/96');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (97, 1, 4, 97, '2023-10-01', 7500.00, 7500.00, 'SBI-JV/01-Oct-23/97');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (98, 1, 4, 98, '2023-10-01', 1008000.00, 1008000.00, 'SBI-JV/01-Oct-23/98');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (99, 1, 4, 99, '2023-11-01', 242000.00, 242000.00, 'SBI-JV/01-Nov-23/99');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (100, 1, 4, 100, '2023-11-01', 209000.00, 209000.00, 'SBI-JV/01-Nov-23/100');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (101, 1, 4, 101, '2023-11-01', 316000.00, 316000.00, 'SBI-JV/01-Nov-23/101');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (102, 1, 4, 102, '2023-11-01', 876500.00, 876500.00, 'SBI-JV/01-Nov-23/102');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (103, 1, 4, 103, '2023-11-01', 1749898.00, 1749898.00, 'SBI-JV/01-Nov-23/103');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (104, 1, 4, 104, '2023-11-01', 123000.00, 123000.00, 'SBI-JV/01-Nov-23/104');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (105, 1, 4, 105, '2023-11-01', 1268809.00, 1268809.00, 'SBI-JV/01-Nov-23/105');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (106, 1, 4, 106, '2023-11-01', 589000.00, 589000.00, 'SBI-JV/01-Nov-23/106');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (107, 1, 4, 107, '2023-11-01', 222889.00, 222889.00, 'SBI-JV/01-Nov-23/107');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (108, 1, 4, 108, '2023-11-01', 523500.00, 523500.00, 'SBI-JV/01-Nov-23/108');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (109, 1, 4, 109, '2023-11-01', 413000.00, 413000.00, 'SBI-JV/01-Nov-23/109');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (110, 1, 4, 110, '2023-11-01', 501000.00, 501000.00, 'SBI-JV/01-Nov-23/110');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (111, 1, 4, 111, '2023-11-01', 7500.00, 7500.00, 'SBI-JV/01-Nov-23/111');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (112, 1, 4, 112, '2023-11-01', 971387.00, 971387.00, 'SBI-JV/01-Nov-23/112');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (113, 1, 4, 113, '2023-12-01', 242000.00, 242000.00, 'SBI-JV/01-Dec-23/113');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (114, 1, 4, 114, '2023-12-01', 213000.00, 213000.00, 'SBI-JV/01-Dec-23/114');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (115, 1, 4, 115, '2023-12-01', 326056.00, 326056.00, 'SBI-JV/01-Dec-23/115');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (116, 1, 4, 116, '2023-12-01', 830000.00, 830000.00, 'SBI-JV/01-Dec-23/116');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (117, 1, 4, 117, '2023-12-01', 1681011.00, 1681011.00, 'SBI-JV/01-Dec-23/117');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (118, 1, 4, 118, '2023-12-01', 123000.00, 123000.00, 'SBI-JV/01-Dec-23/118');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (119, 1, 4, 119, '2023-12-01', 1255517.00, 1255517.00, 'SBI-JV/01-Dec-23/119');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (120, 1, 4, 120, '2023-12-01', 590500.00, 590500.00, 'SBI-JV/01-Dec-23/120');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (121, 1, 4, 121, '2023-12-01', 222889.00, 222889.00, 'SBI-JV/01-Dec-23/121');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (122, 1, 4, 122, '2023-12-01', 523500.00, 523500.00, 'SBI-JV/01-Dec-23/122');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (123, 1, 4, 123, '2023-12-01', 423600.00, 423600.00, 'SBI-JV/01-Dec-23/123');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (124, 1, 4, 124, '2023-12-01', 460000.00, 460000.00, 'SBI-JV/01-Dec-23/124');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (125, 1, 4, 125, '2023-12-01', 7500.00, 7500.00, 'SBI-JV/01-Dec-23/125');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (126, 1, 4, 126, '2023-12-01', 957000.00, 957000.00, 'SBI-JV/01-Dec-23/126');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (127, 1, 4, 127, '2024-01-01', 242000.00, 242000.00, 'SBI-JV/01-Jan-24/127');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (128, 1, 4, 128, '2024-01-01', 208000.00, 208000.00, 'SBI-JV/01-Jan-24/128');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (129, 1, 4, 129, '2024-01-01', 331056.00, 331056.00, 'SBI-JV/01-Jan-24/129');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (130, 1, 4, 130, '2024-01-01', 804500.00, 804500.00, 'SBI-JV/01-Jan-24/130');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (131, 1, 4, 131, '2024-01-01', 1698211.00, 1698211.00, 'SBI-JV/01-Jan-24/131');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (132, 1, 4, 132, '2024-01-01', 118000.00, 118000.00, 'SBI-JV/01-Jan-24/132');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (133, 1, 4, 133, '2024-01-01', 1408617.00, 1408617.00, 'SBI-JV/01-Jan-24/133');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (134, 1, 4, 134, '2024-01-01', 570500.00, 570500.00, 'SBI-JV/01-Jan-24/134');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (135, 1, 4, 135, '2024-01-01', 245889.00, 245889.00, 'SBI-JV/01-Jan-24/135');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (136, 1, 4, 136, '2024-01-01', 541000.00, 541000.00, 'SBI-JV/01-Jan-24/136');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (137, 1, 4, 137, '2024-01-01', 432100.00, 432100.00, 'SBI-JV/01-Jan-24/137');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (138, 1, 4, 138, '2024-01-01', 430000.00, 430000.00, 'SBI-JV/01-Jan-24/138');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (139, 1, 4, 139, '2024-01-01', 7500.00, 7500.00, 'SBI-JV/01-Jan-24/139');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (140, 1, 4, 140, '2024-01-01', 964000.00, 964000.00, 'SBI-JV/01-Jan-24/140');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (141, 1, 4, 141, '2024-02-01', 242000.00, 242000.00, 'SBI-JV/01-Feb-24/141');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (142, 1, 4, 142, '2024-02-01', 191000.00, 191000.00, 'SBI-JV/01-Feb-24/142');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (143, 1, 4, 143, '2024-02-01', 336056.00, 336056.00, 'SBI-JV/01-Feb-24/143');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (144, 1, 4, 144, '2024-02-01', 753000.00, 753000.00, 'SBI-JV/01-Feb-24/144');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (145, 1, 4, 145, '2024-02-01', 1689211.00, 1689211.00, 'SBI-JV/01-Feb-24/145');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (146, 1, 4, 146, '2024-02-01', 113000.00, 113000.00, 'SBI-JV/01-Feb-24/146');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (148, 1, 4, 148, '2024-02-01', 570500.00, 570500.00, 'SBI-JV/01-Feb-24/148');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (149, 1, 4, 149, '2024-02-01', 244500.00, 244500.00, 'SBI-JV/01-Feb-24/149');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (150, 1, 4, 150, '2024-02-01', 541000.00, 541000.00, 'SBI-JV/01-Feb-24/150');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (151, 1, 4, 151, '2024-02-01', 432100.00, 432100.00, 'SBI-JV/01-Feb-24/151');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (152, 1, 4, 152, '2024-02-01', 420000.00, 420000.00, 'SBI-JV/01-Feb-24/152');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (153, 1, 4, 153, '2024-02-01', 7500.00, 7500.00, 'SBI-JV/01-Feb-24/153');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (154, 1, 4, 154, '2024-02-01', 940871.00, 940871.00, 'SBI-JV/01-Feb-24/154');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (155, 1, 4, 155, '2024-03-01', 232000.00, 232000.00, 'SBI-JV/01-Mar-24/155');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (156, 1, 4, 156, '2024-03-01', 191000.00, 191000.00, 'SBI-JV/01-Mar-24/156');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (157, 1, 4, 157, '2024-03-01', 336056.00, 336056.00, 'SBI-JV/01-Mar-24/157');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (158, 1, 4, 158, '2024-03-01', 763000.00, 763000.00, 'SBI-JV/01-Mar-24/158');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (159, 1, 4, 159, '2024-03-01', 1634211.00, 1634211.00, 'SBI-JV/01-Mar-24/159');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (160, 1, 4, 160, '2024-03-01', 113350.00, 113350.00, 'SBI-JV/01-Mar-24/160');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (161, 1, 4, 161, '2024-03-01', 1348117.00, 1348117.00, 'SBI-JV/01-Mar-24/161');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (162, 1, 4, 162, '2024-03-01', 575500.00, 575500.00, 'SBI-JV/01-Mar-24/162');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (163, 1, 4, 163, '2024-03-01', 243500.00, 243500.00, 'SBI-JV/01-Mar-24/163');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (164, 1, 4, 164, '2024-03-01', 530000.00, 530000.00, 'SBI-JV/01-Mar-24/164');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (165, 1, 4, 165, '2024-03-01', 427100.00, 427100.00, 'SBI-JV/01-Mar-24/165');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (166, 1, 4, 166, '2024-03-01', 420000.00, 420000.00, 'SBI-JV/01-Mar-24/166');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (167, 1, 4, 167, '2024-03-01', 917000.00, 917000.00, 'SBI-JV/01-Mar-24/167');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (168, 1, 4, 168, '2023-04-03', 660000.00, 660000.00, 'SBI-JV/03-Apr-23/168');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (169, 1, 4, 169, '2023-05-01', 8728000.00, 8728000.00, 'SBI-JV/01-May-23/169');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (170, 1, 4, 170, '2023-06-01', 120000.00, 120000.00, 'SBI-JV/01-Jun-23/170');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (171, 1, 4, 171, '2023-06-01', 4801000.00, 4801000.00, 'SBI-JV/01-Jun-23/171');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (172, 1, 4, 172, '2023-06-01', 11976602.00, 11976602.00, 'SBI-JV/01-Jun-23/172');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (173, 1, 4, 173, '2023-07-01', 1065000.00, 1065000.00, 'SBI-JV/01-Jul-23/173');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (174, 1, 4, 174, '2023-07-01', 30000.00, 30000.00, 'SBI-JV/01-Jul-23/174');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (175, 1, 4, 175, '2023-07-01', 26612689.00, 26612689.00, 'SBI-JV/01-Jul-23/175');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (176, 1, 4, 176, '2023-08-01', 2858000.00, 2858000.00, 'SBI-JV/01-Aug-23/176');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (177, 1, 4, 177, '2023-08-01', 23297909.00, 23297909.00, 'SBI-JV/01-Aug-23/177');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (178, 1, 4, 178, '2023-09-01', 4215000.00, 4215000.00, 'SBI-JV/01-Sep-23/178');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (179, 1, 4, 179, '2023-09-01', 26546881.00, 26546881.00, 'SBI-JV/01-Sep-23/179');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (180, 1, 4, 180, '2023-10-01', 5470000.00, 5470000.00, 'SBI-JV/01-Oct-23/180');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (181, 1, 4, 181, '2023-10-01', 6591406.00, 6591406.00, 'SBI-JV/01-Oct-23/181');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (182, 1, 4, 182, '2023-11-01', 3706500.00, 3706500.00, 'SBI-JV/01-Nov-23/182');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (183, 1, 4, 183, '2023-11-01', 449000.00, 449000.00, 'SBI-JV/01-Nov-23/183');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (184, 1, 4, 184, '2023-12-01', 4679000.00, 4679000.00, 'SBI-JV/01-Dec-23/184');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (185, 1, 4, 185, '2023-12-01', 29425492.00, 29425492.00, 'SBI-JV/01-Dec-23/185');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (186, 1, 4, 186, '2024-01-01', 5844000.00, 5844000.00, 'SBI-JV/01-Jan-24/186');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (188, 1, 4, 188, '2024-01-01', 184000.00, 184000.00, 'SBI-JV/01-Jan-24/188');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (193, 1, 4, 193, '2024-03-01', 12046593.00, 12046593.00, 'SBI-JV/01-Mar-24/193');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (210, NULL, 4, 209, '2024-03-31', 9707.00, 9707.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (211, 1, 4, 210, '2023-04-03', 15500000.00, 15500000.00, 'RTGS to  HDFC to SBI');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (212, NULL, 4, 211, '2023-06-30', 3311.00, 3311.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (194, 1, 4, 194, '2023-04-03', 4000000.00, 4000000.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (214, NULL, 4, 213, '2023-10-01', 481.00, 481.00, 'Credit Interest Capitalised');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (213, NULL, 4, 212, '2023-09-29', 698945.00, 698945.00, 'Being Interest Credited');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (218, NULL, 4, 217, '2024-03-28', 14681964.00, 14681964.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (196, NULL, 4, 196, '2023-06-30', 8574.00, 8574.00, 'Credit Interest Capitalised');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (216, 1, 4, 215, '2023-12-04', 2200000.00, 2200000.00, 'RTGS  HDFC to SBI');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (217, NULL, 4, 216, '2024-01-01', 9694.00, 9694.00, 'Credit Interest capitalised');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (219, NULL, 4, 218, '2024-03-31', 6022.00, 6022.00, 'Credit Interest Capitalised');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (220, NULL, 4, 219, '2023-06-30', 2398.00, 2398.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (221, NULL, 4, 220, '2023-09-30', 2377.00, 2377.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (222, NULL, 4, 221, '2023-12-31', 2359.00, 2359.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (223, NULL, 4, 222, '2024-03-31', 2362.00, 2362.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (236, NULL, 4, 235, '2023-09-13', 59665.00, 59665.00, 'INTEREST ON SBI');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (224, NULL, 4, 223, '2023-04-10', 360000000.00, 360000000.00, 'RTGS SBI to GSFS LTD');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (237, NULL, 4, 236, '2023-09-13', 8000000.00, 8000000.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (197, 1, 4, 197, '2023-07-11', 3500000.00, 3500000.00, 'RTGS  HDFC to SBI ');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (206, NULL, 4, 198, '2023-08-18', 1770.00, 1770.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (195, NULL, 4, 195, '2023-06-05', 3448965.00, 3448965.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (209, NULL, 4, 208, '2024-03-26', 1262100.00, 1262100.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (201, 1, 4, 201, '2023-09-29', 4000000.00, 4000000.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (202, NULL, 4, 202, '2023-09-30', 5353.00, 5353.00, 'Credit Interset Capitalised');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (207, NULL, 4, 206, '2024-03-21', 2782080.00, 2782080.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (204, NULL, 4, 204, '2024-01-01', 8246.00, 8246.00, 'Credit Interset Capitalised');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (205, 1, 4, 205, '2024-01-23', 3500000.00, 3500000.00, 'RTGS HDFC to SBI');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (244, NULL, 4, 242, '2024-03-26', 30570585.00, 30570585.00, 'RTGS GSFS TO SBI');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (208, NULL, 4, 207, '2024-03-23', 1770.00, 1770.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (203, NULL, 4, 203, '2023-12-05', 3448965.00, 3448965.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (229, NULL, 4, 228, '2023-05-09', 12000000.00, 12000000.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (239, NULL, 4, 238, '2023-10-16', 10000000.00, 10000000.00, 'RTGS SBI to GSFS Ltd');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (231, NULL, 4, 230, '2023-07-11', 17000000.00, 17000000.00, 'RTGS SBI to GSFS LtD ');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (228, NULL, 4, 227, '2023-06-25', 440773.00, 440773.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (226, NULL, 4, 225, '2023-06-21', 0.00, 0.00, 'RTGS  GSFS Ltd TO SBI');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (233, NULL, 4, 232, '2023-08-11', 11500000.00, 11500000.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (234, NULL, 4, 233, '2023-08-10', 88.50, 88.50, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (11, 1, 4, 11, '2023-04-03', 435500.00, 435500.00, 'SBI-JV/03-Apr-23/11');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (242, NULL, 4, 241, '2023-12-25', 39468.00, 39468.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (187, 1, 4, 187, '2024-01-01', 15779336.00, 15779336.00, 'SBI-JV/01-Jan-24/187');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (240, NULL, 4, 239, '2023-12-19', 20843280.00, 20843280.00, 'Withdrawal from GSFS with Interest ');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (190, 1, 4, 190, '2024-02-01', 6925834.00, 6925834.00, 'SBI-JV/01-Feb-24/190');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (147, 1, 4, 147, '2024-02-01', 1382257.00, 1382257.00, 'SBI-JV/01-Feb-24/147');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (189, 1, 4, 189, '2024-02-01', 6730000.00, 6730000.00, 'SBI-JV/01-Feb-24/189');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (247, 1, 4, 245, '2024-03-03', 150000.00, 150000.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (192, 1, 4, 192, '2024-03-01', 970000.00, 970000.00, 'SBI-JV/01-Mar-24/192');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (248, NULL, 4, 246, '2024-03-04', 70000.00, 70000.00, 'Reverse Entry Due to incorrect A/c No.');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (246, NULL, 4, 244, '2024-03-25', 48446.00, 48446.00, 'interest');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (249, NULL, 4, 247, '2023-04-01', 2383565.00, 2383565.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (250, NULL, 4, 248, '2024-03-31', 2398138.00, 2398138.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (198, NULL, 4, 199, '2023-09-21', 2782080.00, 2782080.00, '8.28% Gsec Interest');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (200, NULL, 4, 200, '2023-09-25', 1262100.00, 1262100.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (245, NULL, 4, 243, '2024-03-27', 254181136.00, 254181136.00, 'RTGS GSFS TO SBI');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (243, NULL, 4, 240, '2024-01-20', 20952009.00, 20952009.00, 'Withdrawal from GSFS with interest ');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (238, NULL, 4, 237, '2023-10-07', 10285571.00, 10285571.00, 'Withdrawal from  GSFS with interest ');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (235, NULL, 4, 234, '2023-09-01', 30684138.00, 30684138.00, 'Withdrawal from GSFS with interest  ');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (232, NULL, 4, 231, '2023-08-03', 29208308.00, 29208308.00, 'Withdrawal from GSFS with interest ');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (230, NULL, 4, 229, '2023-06-23', 30319315.00, 30319315.00, 'Withdrawal from GSFS with interest ');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (225, NULL, 4, 224, '2023-06-21', 10103562.00, 10103562.00, 'Withdrawal from GSFS with interest ');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (251, NULL, 4, 249, '2024-03-31', 325046.00, 325046.00, '');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (215, NULL, 4, 214, '2023-10-18', 10724931.00, 10724931.00, 'SREI Equipment Finance Limited is under Insolvency and Bankruptcy Code, 2016 vide NCLT, Kolkata Order dt. 08.10.2021. SREI Equipment Finance Limited is under Insolvency and Bankruptcy Code, 2016 vide NCLT, Kolkata Order dt. 08.10.2021. As per NCLT order, the final resolution plan is approved on 11.08.2023 and accordingly, the payment has been received as per resolution plan. ');
INSERT INTO gpf.entries (id, tag_id, entrytype_id, number, date, dr_total, cr_total, narration) VALUES (252, NULL, 4, 250, '2024-03-31', 39039044.00, 39039044.00, 'Provisional Interest on Contribution / GPF fund balance.');


--
-- TOC entry 3608 (class 0 OID 38007914)
-- Dependencies: 230
-- Data for Name: entryitems; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (1, 1, 4, 253000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (2, 1, 43, 253000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (3, 2, 4, 209000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (4, 2, 44, 209000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (5, 3, 4, 367000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (6, 3, 45, 357000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (7, 3, 59, 10000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (8, 4, 4, 1041000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (9, 4, 46, 1041000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (10, 5, 4, 1976298.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (11, 5, 47, 1912520.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (12, 5, 61, 63778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (13, 6, 4, 142186.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (14, 6, 48, 141000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (15, 6, 62, 1186.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (16, 7, 4, 1265717.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (17, 7, 49, 1245700.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (18, 7, 63, 20017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (19, 8, 4, 650778.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (20, 8, 50, 638000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (21, 8, 64, 12778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (22, 9, 4, 222389.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (23, 9, 51, 221000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (24, 9, 65, 1389.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (25, 10, 4, 568500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (26, 10, 52, 568500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (30, 12, 4, 470000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (31, 12, 54, 470000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (32, 13, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (33, 13, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (34, 14, 4, 1185500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (35, 14, 56, 1185500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (36, 15, 4, 250000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (37, 15, 43, 250000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (38, 16, 4, 209000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (39, 16, 44, 209000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (40, 17, 4, 322000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (41, 17, 45, 312000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (42, 17, 59, 10000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (43, 18, 4, 1015000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (44, 18, 46, 1015000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (45, 19, 4, 2014798.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (46, 19, 47, 1951020.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (47, 19, 61, 63778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (48, 20, 4, 137186.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (49, 20, 48, 136000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (50, 20, 62, 1186.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (51, 21, 4, 1630117.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (52, 21, 49, 1610100.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (53, 21, 63, 20017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (54, 22, 4, 650778.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (55, 22, 50, 638000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (56, 22, 64, 12778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (57, 23, 4, 222389.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (58, 23, 51, 221000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (59, 23, 65, 1389.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (60, 24, 4, 543500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (61, 24, 52, 543500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (62, 25, 4, 435500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (63, 25, 53, 422000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (64, 25, 67, 13500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (65, 26, 4, 481000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (66, 26, 54, 481000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (67, 27, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (68, 27, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (69, 28, 4, 1145500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (70, 28, 56, 1145500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (71, 29, 4, 250000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (72, 29, 43, 250000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (73, 30, 4, 209000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (74, 30, 44, 209000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (75, 31, 4, 332000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (76, 31, 45, 302000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (77, 31, 59, 30000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (78, 32, 4, 975000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (79, 32, 46, 975000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (80, 33, 4, 1973798.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (81, 33, 47, 1910020.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (82, 33, 61, 63778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (83, 34, 4, 137186.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (84, 34, 48, 136000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (85, 34, 62, 1186.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (89, 36, 4, 655778.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (90, 36, 50, 643000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (91, 36, 64, 12778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (92, 37, 4, 222389.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (93, 37, 51, 221000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (94, 37, 65, 1389.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (95, 38, 4, 535500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (96, 38, 52, 535500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (97, 39, 4, 424000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (98, 39, 53, 397000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (99, 39, 67, 27000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (100, 40, 4, 481000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (101, 40, 54, 481000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (102, 41, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (103, 41, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (104, 42, 4, 1091500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (105, 42, 56, 1091500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (106, 43, 4, 250000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (107, 43, 43, 250000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (108, 44, 4, 209000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (109, 44, 44, 209000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (110, 45, 4, 341000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (111, 45, 45, 331000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (112, 45, 59, 10000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (113, 46, 4, 941500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (114, 46, 46, 941500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (115, 47, 4, 1907298.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (116, 47, 47, 1843520.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (117, 47, 61, 63778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (118, 48, 4, 131186.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (119, 48, 48, 130000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (120, 48, 62, 1186.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (121, 49, 4, 1357377.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (122, 49, 49, 1342360.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (123, 49, 63, 15017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (124, 50, 4, 647778.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (125, 50, 50, 645000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (126, 50, 64, 2778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (127, 51, 4, 204389.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (128, 51, 51, 203000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (129, 51, 65, 1389.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (130, 52, 4, 520500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (131, 52, 52, 520500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (132, 53, 4, 429000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (133, 53, 53, 402000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (134, 53, 67, 27000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (135, 54, 4, 496000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (136, 54, 54, 496000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (137, 55, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (138, 55, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (139, 56, 4, 1063505.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (140, 56, 56, 1063505.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (141, 57, 4, 252000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (142, 57, 43, 252000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (143, 58, 4, 209000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (144, 58, 44, 209000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (145, 59, 4, 331000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (146, 59, 45, 321000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (147, 59, 59, 10000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (148, 60, 4, 936500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (149, 60, 46, 936500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (150, 61, 4, 1757298.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (151, 61, 47, 1693520.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (152, 61, 61, 63778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (153, 62, 4, 131186.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (154, 62, 48, 130000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (155, 62, 62, 1186.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (159, 64, 4, 647778.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (160, 64, 50, 645000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (161, 64, 64, 2778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (162, 65, 4, 209389.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (163, 65, 51, 208000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (164, 65, 65, 1389.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (165, 66, 4, 520500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (166, 66, 52, 520500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (167, 67, 4, 417500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (168, 67, 53, 417500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (169, 68, 4, 506000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (170, 68, 54, 506000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (171, 69, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (172, 69, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (173, 70, 4, 1100000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (174, 70, 56, 1100000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (175, 71, 4, 252000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (176, 71, 43, 252000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (177, 72, 4, 209000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (178, 72, 44, 209000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (179, 73, 4, 336000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (180, 73, 45, 326000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (181, 73, 59, 10000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (182, 74, 4, 926500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (183, 74, 46, 926500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (184, 75, 4, 1725798.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (185, 75, 47, 1662020.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (186, 75, 61, 63778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (187, 76, 4, 131186.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (188, 76, 48, 130000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (189, 76, 62, 1186.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (193, 78, 4, 652778.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (194, 78, 50, 650000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (195, 78, 64, 2778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (196, 79, 4, 217389.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (197, 79, 51, 216000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (198, 79, 65, 1389.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (199, 80, 4, 523500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (200, 80, 52, 523500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (201, 81, 4, 429500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (202, 81, 53, 429500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (203, 82, 4, 501000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (204, 82, 54, 501000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (205, 83, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (206, 83, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (207, 84, 4, 1053000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (208, 84, 56, 1053000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (209, 85, 4, 242000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (210, 85, 43, 242000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (211, 86, 4, 209000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (212, 86, 44, 209000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (213, 87, 4, 316000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (214, 87, 45, 306000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (215, 87, 59, 10000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (216, 88, 4, 917500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (217, 88, 46, 917500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (218, 89, 4, 1740898.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (219, 89, 47, 1682120.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (220, 89, 61, 58778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (221, 90, 4, 123000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (222, 90, 48, 123000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (223, 91, 4, 1295017.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (224, 91, 49, 1280000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (225, 91, 63, 15017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (226, 92, 4, 642778.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (227, 92, 50, 640000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (228, 92, 64, 2778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (229, 93, 4, 222389.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (230, 93, 51, 221000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (231, 93, 65, 1389.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (232, 94, 4, 523500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (233, 94, 52, 523500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (234, 95, 4, 423000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (235, 95, 53, 423000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (236, 96, 4, 501000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (237, 96, 54, 501000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (238, 97, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (239, 97, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (240, 98, 4, 1008000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (241, 98, 56, 1008000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (242, 99, 4, 242000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (243, 99, 43, 242000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (244, 100, 4, 209000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (245, 100, 44, 209000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (246, 101, 4, 316000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (247, 101, 45, 306000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (248, 101, 59, 10000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (249, 102, 4, 876500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (250, 102, 46, 876500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (251, 103, 4, 1749898.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (252, 103, 47, 1691120.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (253, 103, 61, 58778.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (254, 104, 4, 123000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (255, 104, 48, 123000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (256, 105, 4, 1268809.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (257, 105, 49, 1253792.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (258, 105, 63, 15017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (259, 106, 4, 589000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (260, 106, 50, 589000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (261, 107, 4, 222889.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (262, 107, 51, 221500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (263, 107, 65, 1389.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (264, 108, 4, 523500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (265, 108, 52, 523500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (266, 109, 4, 413000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (267, 109, 53, 413000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (268, 110, 4, 501000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (269, 110, 54, 501000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (270, 111, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (271, 111, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (272, 112, 4, 971387.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (273, 112, 56, 971387.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (274, 113, 4, 242000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (275, 113, 43, 242000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (276, 114, 4, 213000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (277, 114, 44, 213000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (278, 115, 4, 326056.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (279, 115, 45, 308000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (280, 115, 59, 18056.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (281, 116, 4, 830000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (282, 116, 46, 830000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (283, 117, 4, 1681011.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (284, 117, 47, 1621400.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (285, 117, 61, 59611.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (286, 118, 4, 123000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (287, 118, 48, 123000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (288, 119, 4, 1255517.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (289, 119, 49, 1240500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (290, 119, 63, 15017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (291, 120, 4, 590500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (292, 120, 50, 590500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (293, 121, 4, 222889.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (294, 121, 51, 221500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (295, 121, 65, 1389.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (296, 122, 4, 523500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (297, 122, 52, 523500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (298, 123, 4, 423600.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (299, 123, 53, 407000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (300, 123, 67, 16600.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (301, 124, 4, 460000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (302, 124, 54, 460000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (303, 125, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (304, 125, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (305, 126, 4, 957000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (306, 126, 56, 957000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (307, 127, 4, 242000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (308, 127, 43, 242000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (309, 128, 4, 208000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (310, 128, 44, 208000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (311, 129, 4, 331056.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (312, 129, 45, 313000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (313, 129, 59, 18056.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (314, 130, 4, 804500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (315, 130, 46, 804500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (316, 131, 4, 1698211.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (317, 131, 47, 1658600.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (318, 131, 61, 39611.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (319, 132, 4, 118000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (320, 132, 48, 118000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (321, 133, 4, 1408617.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (322, 133, 49, 1393600.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (323, 133, 63, 15017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (324, 134, 4, 570500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (325, 134, 50, 570500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (326, 135, 4, 245889.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (327, 135, 51, 244500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (328, 135, 65, 1389.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (329, 136, 4, 541000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (330, 136, 52, 541000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (331, 137, 4, 432100.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (332, 137, 53, 415500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (333, 137, 67, 16600.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (334, 138, 4, 430000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (335, 138, 54, 430000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (336, 139, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (337, 139, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (338, 140, 4, 964000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (339, 140, 56, 964000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (340, 141, 4, 242000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (341, 141, 43, 242000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (342, 142, 4, 191000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (343, 142, 44, 191000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (344, 143, 4, 336056.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (345, 143, 45, 318000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (346, 143, 59, 18056.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (347, 144, 4, 753000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (348, 144, 46, 753000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (349, 145, 4, 1689211.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (350, 145, 47, 1649600.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (351, 145, 61, 39611.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (352, 146, 4, 113000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (353, 146, 48, 113000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (357, 148, 4, 570500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (358, 148, 50, 570500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (359, 149, 4, 244500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (360, 149, 51, 244500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (361, 150, 4, 541000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (362, 150, 52, 541000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (363, 151, 4, 432100.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (364, 151, 53, 415500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (365, 151, 67, 16600.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (366, 152, 4, 420000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (367, 152, 54, 420000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (368, 153, 4, 7500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (369, 153, 55, 7500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (370, 154, 4, 940871.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (371, 154, 56, 940871.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (372, 155, 4, 232000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (373, 155, 43, 232000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (374, 156, 4, 191000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (375, 156, 44, 191000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (376, 157, 4, 336056.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (377, 157, 45, 318000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (378, 157, 59, 18056.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (379, 158, 4, 763000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (380, 158, 46, 763000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (381, 159, 4, 1634211.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (382, 159, 47, 1594600.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (383, 159, 61, 39611.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (384, 160, 4, 113350.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (385, 160, 48, 113350.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (386, 161, 4, 1348117.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (387, 161, 49, 1333100.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (388, 161, 63, 15017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (389, 162, 4, 575500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (390, 162, 50, 575500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (391, 163, 4, 243500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (392, 163, 51, 243500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (393, 164, 4, 530000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (394, 164, 52, 530000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (395, 165, 4, 427100.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (396, 165, 53, 410500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (397, 165, 67, 16600.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (398, 166, 4, 420000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (399, 166, 54, 420000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (400, 167, 4, 917000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (401, 167, 56, 917000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (402, 168, 75, 660000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (403, 168, 4, 660000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (404, 169, 74, 680000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (405, 169, 75, 6473000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (406, 169, 78, 100000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (407, 169, 80, 370000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (408, 169, 81, 740000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (409, 169, 82, 365000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (410, 169, 4, 8728000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (411, 170, 59, 90000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (412, 170, 61, 30000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (413, 170, 4, 120000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (414, 171, 71, 150000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (415, 171, 74, 138000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (416, 171, 75, 1747000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (417, 171, 77, 1105000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (418, 171, 79, 687000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (419, 171, 80, 49000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (420, 171, 84, 925000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (421, 171, 4, 4801000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (422, 172, 85, 2170225.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (423, 172, 88, 2400694.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (424, 172, 89, 3758225.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (425, 172, 91, 385498.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (426, 172, 95, 1516881.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (427, 172, 98, 1745079.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (428, 172, 4, 11976602.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (429, 173, 72, 120000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (430, 173, 75, 100000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (431, 173, 76, 110000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (432, 173, 77, 575000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (433, 173, 80, 160000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (434, 173, 4, 1065000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (435, 174, 62, 30000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (436, 174, 4, 30000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (437, 175, 88, 4739202.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (438, 175, 89, 14517288.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (439, 175, 91, 2267598.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (440, 175, 95, 1121253.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (441, 175, 96, 131499.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (442, 175, 98, 3835849.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (443, 175, 4, 26612689.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (444, 176, 71, 160000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (445, 176, 74, 550000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (446, 176, 75, 380000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (447, 176, 77, 482000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (448, 176, 78, 316000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (449, 176, 82, 470000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (450, 176, 84, 500000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (451, 176, 4, 2858000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (452, 177, 87, 4195993.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (453, 177, 88, 846807.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (454, 177, 89, 12259032.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (455, 177, 94, 1036845.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (456, 177, 96, 2730002.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (457, 177, 98, 2229230.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (458, 177, 4, 23297909.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (459, 178, 71, 280000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (460, 178, 72, 410000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (461, 178, 77, 1645000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (462, 178, 78, 160000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (463, 178, 80, 520000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (464, 178, 84, 1200000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (465, 178, 4, 4215000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (466, 179, 85, 807154.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (467, 179, 86, 364768.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (468, 179, 88, 2512188.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (469, 179, 89, 4473503.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (470, 179, 90, 2053083.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (471, 179, 91, 6476024.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (472, 179, 94, 521853.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (473, 179, 96, 5893245.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (474, 179, 98, 3445063.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (475, 179, 4, 26546881.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (476, 180, 71, 250000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (477, 180, 72, 530000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (478, 180, 73, 125000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (479, 180, 74, 600000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (480, 180, 75, 1865000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (481, 180, 77, 475000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (482, 180, 78, 1066000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (483, 180, 80, 30000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (484, 180, 81, 150000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (485, 180, 82, 39000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (486, 180, 84, 340000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (487, 180, 4, 5470000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (488, 181, 88, 3357760.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (489, 181, 89, 149311.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (490, 181, 91, 661349.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (491, 181, 95, 158927.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (492, 181, 98, 2264059.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (493, 181, 4, 6591406.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (494, 182, 73, 990000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (495, 182, 75, 75000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (496, 182, 77, 975000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (497, 182, 78, 530000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (498, 182, 80, 700000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (499, 182, 81, 150000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (500, 182, 82, 186500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (501, 182, 84, 100000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (502, 182, 4, 3706500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (503, 183, 59, 200000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (504, 183, 67, 249000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (505, 183, 4, 449000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (506, 184, 72, 490000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (507, 184, 73, 176000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (508, 184, 75, 2033000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (509, 184, 76, 1000000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (510, 184, 77, 380000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (511, 184, 78, 250000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (512, 184, 82, 350000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (513, 184, 4, 4679000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (514, 185, 88, 1787024.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (515, 185, 89, 10505345.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (516, 185, 90, 709856.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (517, 185, 91, 8880576.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (518, 185, 92, 1557647.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (519, 185, 94, 277411.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (520, 185, 96, 1861172.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (521, 185, 98, 3846461.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (522, 185, 4, 29425492.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (523, 186, 71, 135000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (524, 186, 72, 100000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (525, 186, 74, 260000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (526, 186, 75, 1669000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (527, 186, 77, 1130000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (528, 186, 78, 1000000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (529, 186, 79, 100000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (530, 186, 81, 1330000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (531, 186, 84, 120000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (532, 186, 4, 5844000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (540, 188, 61, 184000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (541, 188, 4, 184000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (561, 193, 85, 485503.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (562, 193, 88, 4254463.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (563, 193, 89, 4644850.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (564, 193, 90, 501013.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (565, 193, 91, 1675397.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (566, 193, 92, 257813.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (567, 193, 96, 227554.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (568, 193, 4, 12046593.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (607, 211, 6, 15500000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (608, 211, 4, 15500000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (613, 212, 6, 3311.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (614, 212, 31, 3311.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (619, 214, 6, 481.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (620, 214, 31, 481.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (621, 213, 6, 698945.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (622, 213, 34, 698945.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (633, 216, 6, 2200000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (634, 216, 4, 2200000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (637, 217, 6, 9694.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (638, 217, 31, 9694.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (641, 219, 6, 6022.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (642, 219, 31, 6022.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (645, 220, 8, 2398.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (646, 220, 37, 2398.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (647, 221, 8, 2377.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (648, 221, 37, 2377.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (649, 222, 8, 2359.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (650, 222, 37, 2359.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (651, 223, 8, 2362.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (652, 223, 37, 2362.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (669, 194, 7, 4000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (670, 194, 4, 4000000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (673, 196, 7, 8574.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (674, 196, 31, 8574.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (675, 197, 7, 3500000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (676, 197, 4, 3500000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (677, 206, 7, 1770.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (678, 206, 39, 1770.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (683, 201, 7, 4000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (684, 201, 4, 4000000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (685, 202, 7, 5353.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (686, 202, 31, 5353.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (689, 204, 7, 8246.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (690, 204, 31, 8246.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (691, 205, 7, 3500000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (692, 205, 4, 3500000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (695, 208, 7, 1770.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (696, 208, 39, 1770.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (699, 210, 7, 9707.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (700, 210, 31, 9707.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (701, 224, 4, 360000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (702, 224, 99, 360000000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (703, 229, 99, 12000000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (704, 229, 4, 12000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (713, 231, 4, 17000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (714, 231, 99, 17000000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (715, 228, 4, 440773.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (716, 228, 33, 440773.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (721, 233, 4, 11500000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (722, 233, 99, 11500000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (723, 234, 4, 88.50, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (724, 234, 39, 88.50, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (727, 236, 4, 59665.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (728, 236, 33, 59665.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (729, 237, 4, 8000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (730, 237, 99, 8000000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (739, 11, 4, 435500.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (740, 11, 67, 13500.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (741, 11, 53, 422000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (742, 35, 4, 1347217.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (743, 35, 49, 1332200.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (744, 35, 63, 15017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (745, 63, 4, 1341117.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (746, 63, 49, 1326100.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (747, 63, 63, 15017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (748, 77, 4, 1301677.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (749, 77, 49, 1286660.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (750, 77, 63, 15017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (751, 242, 4, 39468.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (752, 242, 33, 39468.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (759, 187, 88, 4785490.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (760, 187, 91, 193416.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (761, 187, 92, 1745607.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (762, 187, 94, 3901787.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (763, 187, 96, 588756.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (764, 187, 98, 4564280.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (765, 187, 4, 15779336.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (775, 147, 4, 1382257.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (776, 147, 49, 1367240.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (777, 147, 63, 15017.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (778, 189, 74, 80000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (779, 189, 75, 3007000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (780, 189, 77, 1045000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (781, 189, 76, 130000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (782, 189, 80, 590000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (783, 189, 81, 138000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (784, 189, 82, 530000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (785, 189, 84, 1210000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (786, 189, 4, 6730000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (787, 190, 88, 2872093.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (788, 190, 91, 2836665.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (789, 190, 95, 1163411.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (790, 190, 4, 6925834.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (791, 190, 96, 53665.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (798, 247, 4, 150000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (799, 247, 57, 150000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (800, 192, 74, 324000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (801, 192, 77, 40000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (802, 192, 81, 536000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (803, 192, 4, 970000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (804, 192, 82, 70000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (805, 248, 4, 70000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (806, 248, 82, 70000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (807, 246, 4, 48446.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (808, 246, 33, 48446.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (811, 249, 34, 11241.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (812, 249, 22, 11241.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (813, 249, 30, 27662.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (814, 249, 23, 27662.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (815, 249, 30, 152443.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (816, 249, 24, 152443.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (817, 249, 30, 2192219.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (818, 249, 25, 2192219.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (819, 250, 23, 34578.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (820, 250, 30, 34578.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (821, 250, 24, 152443.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (822, 250, 30, 152443.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (823, 250, 25, 2211117.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (824, 250, 30, 2211117.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (829, 198, 7, 2782080.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (830, 198, 30, 2782080.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (831, 195, 7, 3448965.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (832, 195, 30, 3448965.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (833, 218, 6, 14681964.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (834, 218, 18, 14000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (835, 218, 34, 681964.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (836, 200, 7, 1262100.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (837, 200, 30, 1262100.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (838, 209, 7, 1262100.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (839, 209, 30, 1262100.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (840, 203, 7, 3448965.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (841, 203, 30, 3448965.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (842, 207, 7, 2782080.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (843, 207, 30, 2782080.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (847, 245, 4, 254181136.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (848, 245, 99, 240000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (849, 245, 36, 14181136.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (850, 244, 4, 30570585.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (851, 244, 99, 29500000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (852, 244, 36, 1070585.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (853, 243, 4, 20952009.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (854, 243, 99, 20000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (855, 243, 36, 952009.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (856, 240, 4, 20843280.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (857, 240, 99, 20000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (858, 240, 36, 843280.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (859, 238, 4, 10285571.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (860, 238, 99, 10000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (861, 238, 36, 285571.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (862, 235, 4, 30684138.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (863, 235, 99, 30000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (864, 235, 36, 684138.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (865, 232, 4, 29208308.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (866, 232, 99, 29000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (867, 232, 36, 208308.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (868, 230, 4, 30319315.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (869, 230, 99, 30000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (870, 230, 36, 319315.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (871, 225, 4, 10103562.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (872, 225, 99, 10000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (873, 225, 36, 103562.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (874, 239, 4, 10000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (875, 239, 99, 10000000.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (876, 251, 41, 310766.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (877, 251, 19, 310766.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (878, 251, 38, 14280.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (879, 251, 27, 14280.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (880, 215, 6, 1496606.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (881, 215, 1, 8503394.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (882, 215, 20, 10000000.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (883, 215, 3, 724931.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (884, 215, 29, 724931.00, 'C', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (885, 252, 40, 39039044.00, 'D', NULL);
INSERT INTO gpf.entryitems (id, entry_id, ledger_id, amount, dc, reconciliation_date) VALUES (886, 252, 1, 39039044.00, 'C', NULL);


--
-- TOC entry 3602 (class 0 OID 38007879)
-- Dependencies: 224
-- Data for Name: entrytypes; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (1, 'receipt', 'Receipt', 'Received in Bank account or Cash account', 1, 1, '', '', 0, 2);
INSERT INTO gpf.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (2, 'payment', 'Payment', 'Payment made from Bank account or Cash account', 1, 1, '', '', 0, 3);
INSERT INTO gpf.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (3, 'contra', 'Contra', 'Transfer between Bank account and Cash account', 1, 1, '', '', 0, 4);
INSERT INTO gpf.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (4, 'journal', 'Journal', 'Transaction that does not involve a Bank account or Cash account', 1, 1, '', '', 0, 5);


--
-- TOC entry 3598 (class 0 OID 38007846)
-- Dependencies: 220
-- Data for Name: groups; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (1, NULL, 'Assets', NULL, 0);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (2, NULL, 'Liabilities and Owners Equity', NULL, 0);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (3, NULL, 'Incomes', NULL, 0);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (4, NULL, 'Expenses', NULL, 0);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (5, 1, 'Fixed Assets', NULL, 0);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (18, 8, 'Contribution by GPF Subscriber', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (27, 18, 'GPF Regular Contribution', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (8, 2, 'Capital Account', NULL, 0);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (9, 2, 'Current Liabilities', NULL, 0);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (30, 8, 'GPF Final Payment ', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (28, 8, 'GPF Loan / Advance', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (29, 8, 'GPF Part withdrawal', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (17, 1, 'BANK', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (19, 1, 'INVESTMENT', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (20, 19, 'CATEGORY - A', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (21, 19, 'CATEGORY - B', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (22, 19, 'CATEGORY - C', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (23, 1, 'ACCRUED INTEREST', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (24, 1, 'Curent Assets', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (25, 1, 'GUJARAT MARITIME BOARD,GPF-GANDHINAGAR', NULL, 1);
INSERT INTO gpf.groups (id, parent_id, name, code, affects_gross) VALUES (26, 25, 'Gujarat Maritime Board,Jamnagar', NULL, 1);


--
-- TOC entry 3600 (class 0 OID 38007862)
-- Dependencies: 222
-- Data for Name: ledgers; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (3, 2, 'Provision Of  Interest Receivable on SREI Equp.', NULL, 724931.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (4, 17, 'State Bank Of India,Gandhinagar-10005450337', NULL, 344696810.41, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (5, 17, 'Axis Bank.', NULL, 1308.54, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (6, 17, 'HDFC Bank--777', NULL, 15545052.90, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (8, 17, 'Indusind Bank', NULL, 212382.01, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (15, 20, '8.28 GOI-2027', NULL, 67220000.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (16, 20, 'central Government Security 6.01% 2028', NULL, 42000000.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (17, 20, '8.97% GOI - 2030', NULL, 76900000.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (18, 20, 'APSFC - NON SLR BONDS-9.85% -2024', NULL, 14000000.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (19, 20, 'Premium Paid on GOI - 8.97 (2030)', NULL, 1864602.59, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (20, 21, 'SREI Equipment Finace Ltd', NULL, 10000000.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (21, 22, 'Aditya Birla fund.', NULL, 22693946.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (22, 23, 'Accrued Interest on APSFC -9.85% 2024', NULL, 11241.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (23, 23, 'Accrued Interest on G SEC. 6.01%', NULL, 27662.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (24, 23, 'Accrued Interest on GOI -2027 8.28%', NULL, 152443.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (25, 23, 'Accrued Interest on 8.97%', NULL, 2192219.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (26, 24, 'TDS Receivable 2010-11', NULL, 66930.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (28, 26, 'JAMNAGAR-XEN(M)-II', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (10, 18, 'GPF For D.A.Difference A/c', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (12, 29, 'GPF Part Final Control A/c', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (9, 30, 'GPF Final Payment', NULL, 1761285181.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (27, 20, 'Premium Paid on G Sec.', NULL, 71400.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (43, 27, 'Alang GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (44, 27, 'Alang Notified GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (45, 27, 'Bharuch GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (46, 27, 'Bhavnagar GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (47, 27, 'Gandhinagar GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (48, 27, 'Jafrabad GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (49, 27, 'Jamnagar GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (50, 27, 'Magdalla (Surat) GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (51, 27, 'Mandvi GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (52, 27, 'Navlakhi GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (53, 27, 'Okha GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (54, 27, 'Porbandar GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (55, 27, 'Port & Transport Department GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (56, 27, 'Veraval GPF Contribution', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (57, 28, 'Alang Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (58, 28, 'Alang Notified Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (59, 28, 'Bharuch Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (60, 28, 'Bhavnagar Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (61, 28, 'Gandhinagar Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (62, 28, 'Jafrabad Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (63, 28, 'Jamnagar Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (64, 28, 'Magdalla (Surat) Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (65, 28, 'Mandvi Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (66, 28, 'Navlakhi Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (67, 28, 'Okha Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (68, 28, 'Porbandar Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (69, 28, 'Port & Transport Department Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (70, 28, 'Veraval Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (71, 29, 'GPF withdrawal Payment - Alang', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (72, 29, 'GPF withdrawal Payment - Alang Notified', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (73, 29, 'GPF withdrawal Payment - Bharuch', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (74, 29, 'GPF withdrawal Payment - Bhavnagar', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (75, 29, 'GPF withdrawal Payment - Gandhinagar', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (76, 29, 'GPF withdrawal Payment - Jafrabad', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (41, 4, 'Amortisation of premium of Gsec 8.97%', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (7, 17, 'HDFC Bank A/c -105', NULL, 4073052.83, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (34, 3, 'Interest on APSFC Bonds', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (35, 3, 'Interest on AXIS Bank', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (30, 3, 'Interest on Gsec', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (39, 4, 'Bank Charges', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (33, 3, 'Interest on S.B.I. Saving A/c', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (32, 3, 'Interest on PFC', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (36, 3, 'Interest on Liquid Deposite on GSFS', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (38, 4, 'Amortisation of Premium paid on Gsec. 6.01 Bond', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (37, 3, 'Interest on Indusind saving Bank Account', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (31, 3, 'Interest on HDFC Saving A/c', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (2, 2, 'Profit & Loss - Previous Year', NULL, 45653644.96, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (13, 27, 'GPF Regular contribution', NULL, 1244599189.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (29, 24, 'Interest Receivable', NULL, 724931.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (1, 8, 'G.P.F. Fund', NULL, 1164068687.24, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (14, 18, 'GPF For D.A.Difference and Other Payment A/c', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (11, 28, 'GPF Loan[Advance] Control A/c', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (40, 4, 'Interest on GPF Balance', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (77, 29, 'GPF withdrawal Payment - Jamnagar', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (78, 29, 'GPF withdrawal Payment - Magdalla (Surat)', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (79, 29, 'GPF withdrawal Payment - Mandvi', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (80, 29, 'GPF withdrawal Payment - Navlakhi', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (81, 29, 'GPF withdrawal Payment - Okha', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (82, 29, 'GPF withdrawal Payment - Porbandar', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (83, 29, 'GPF withdrawal Payment - Port & Transport Department', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (84, 29, 'GPF withdrawal Payment - Veraval', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (85, 30, 'GPF final Payment - Alang', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (86, 30, 'GPF final Payment - Alang Notified', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (87, 30, 'GPF final Payment - Bharuch', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (88, 30, 'GPF final Payment - Bhavnagar', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (89, 30, 'GPF final Payment - Gandhinagar', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (90, 30, 'GPF final Payment - Jafrabad', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (91, 30, 'GPF final Payment - Jamnagar', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (92, 30, 'GPF final Payment - Magdalla (Surat)', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (93, 30, 'GPF final Payment - Mandvi', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (94, 30, 'GPF final Payment - Navlakhi', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (95, 30, 'GPF final Payment - Okha', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (96, 30, 'GPF final Payment - Porbandar', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (97, 30, 'GPF final Payment - Port & Transport Department', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (98, 30, 'GPF final Payment - Veraval', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (99, 22, 'GSFS Ltd', NULL, 0.00, 'D', 0, 0, '');


--
-- TOC entry 3612 (class 0 OID 38007943)
-- Dependencies: 234
-- Data for Name: logs; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (1, '2024-07-05 06:08:35', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF Regular Deductions');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (2, '2024-07-05 06:08:55', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF Loan[Advance] Control A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (3, '2024-07-05 06:10:04', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF Part Final Control A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (4, '2024-07-05 06:10:33', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF Final Payment Control A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (5, '2024-07-05 06:10:56', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/9', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF Final Payment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (6, '2024-07-05 06:11:16', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/11', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF Loan[Advance] Control A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (7, '2024-07-05 06:11:51', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/12', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF Part Final Control A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (8, '2024-07-05 06:12:07', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/13', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF Regular Ded.');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (9, '2024-07-05 06:13:54', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Alang GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (10, '2024-07-05 06:14:04', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Alang Notified GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (11, '2024-07-05 06:14:25', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Bharuch GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (12, '2024-07-05 06:14:39', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Bhavnagar GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (13, '2024-07-05 06:14:52', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Gandhinagar GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (14, '2024-07-05 06:15:03', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Jafrabad GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (15, '2024-07-05 06:15:14', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Jamnagar GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (16, '2024-07-05 06:15:24', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Magdalla (Surat) GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (17, '2024-07-05 06:15:34', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Mandvi GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (18, '2024-07-05 06:15:46', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Navlakhi GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (19, '2024-07-05 06:15:55', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Okha GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (20, '2024-07-05 06:16:04', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Porbandar GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (21, '2024-07-05 06:16:19', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Port & Transport Department GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (22, '2024-07-05 06:16:28', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Veraval GPF Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (23, '2024-07-05 06:20:24', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Alang Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (24, '2024-07-05 06:24:38', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Alang Notified Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (25, '2024-07-05 06:24:49', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Bharuch Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (26, '2024-07-05 06:25:00', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Bhavnagar Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (27, '2024-07-05 06:25:10', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Gandhinagar Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (28, '2024-07-05 06:25:20', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Jafrabad Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (29, '2024-07-05 06:25:31', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Jamnagar Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (30, '2024-07-05 06:25:41', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Magdalla (Surat) Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (31, '2024-07-05 06:25:51', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Mandvi Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (32, '2024-07-05 06:26:02', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Navlakhi Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (33, '2024-07-05 06:26:11', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Okha Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (34, '2024-07-05 06:26:21', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Porbandar Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (35, '2024-07-05 06:26:31', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Port & Transport Department Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (36, '2024-07-05 06:26:42', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : Veraval Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (37, '2024-07-05 06:39:13', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Alang');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (38, '2024-07-05 06:39:28', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Alang Notified');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (39, '2024-07-05 06:39:45', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Bharuch');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (40, '2024-07-05 06:39:58', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Bhavnagar');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (41, '2024-07-05 06:40:14', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Gandhinagar');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (42, '2024-07-05 06:40:32', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Jafrabad');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (43, '2024-07-05 06:40:47', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Jamnagar');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (44, '2024-07-05 06:41:04', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Magdalla (Surat)');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (45, '2024-07-05 06:41:18', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Mandvi');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (46, '2024-07-05 06:41:31', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Navlakhi');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (47, '2024-07-05 06:41:50', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Okha');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (48, '2024-07-05 06:42:04', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Porbandar');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (49, '2024-07-05 06:42:22', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Port & Transport Department');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (50, '2024-07-05 06:44:15', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF withdrawal Payment - Veraval Loan Repayment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (51, '2024-07-05 06:45:29', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Alang');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (52, '2024-07-05 06:45:43', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Alang Notified');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (53, '2024-07-05 06:45:58', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Bharuch');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (54, '2024-07-05 06:46:12', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Bhavnagar');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (55, '2024-07-05 06:46:24', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Gandhinagar');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (56, '2024-07-05 06:46:36', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Jafrabad');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (57, '2024-07-05 06:46:50', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Jamnagar');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (58, '2024-07-05 06:47:03', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Magdalla (Surat)');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (59, '2024-07-05 06:47:16', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Mandvi');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (60, '2024-07-05 06:47:29', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Navlakhi');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (61, '2024-07-05 06:47:42', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Okha');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (62, '2024-07-05 06:47:55', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Porbandar');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (63, '2024-07-05 06:48:10', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Port & Transport Department');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (64, '2024-07-05 06:48:28', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Group : GPF final Payment - Veraval');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (65, '2024-07-05 09:30:58', 1, '172.16.14.26', 'admin', 'http://172.16.14.26/gpf_trust_fund/tags/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Tag : SBI');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (66, '2024-07-06 07:11:44', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 194');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (67, '2024-07-06 07:13:14', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/7', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Ledger : HDFC Bank A/c -105');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (68, '2024-07-06 07:17:27', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 195');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (69, '2024-07-06 07:35:46', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 196');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (70, '2024-07-06 07:54:11', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 197');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (71, '2024-07-06 08:08:30', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 199');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (72, '2024-07-06 08:13:31', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 200');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (73, '2024-07-06 08:20:46', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/delete/journal/199', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Deleted Journal entry numbered 200');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (74, '2024-07-06 08:33:35', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 200');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (75, '2024-07-06 08:51:15', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 201');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (76, '2024-07-06 09:09:54', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 202');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (77, '2024-07-06 09:28:11', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 203');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (78, '2024-07-06 10:05:28', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 204');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (79, '2024-07-06 10:19:21', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 205');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (80, '2024-07-06 10:22:06', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 198');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (81, '2024-07-06 10:23:37', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/206', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 198');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (82, '2024-07-06 10:32:54', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 206');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (83, '2024-07-06 10:44:09', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 207');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (84, '2024-07-06 10:45:55', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 208');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (85, '2024-07-06 10:47:58', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 209');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (86, '2024-07-06 10:58:27', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 210');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (87, '2024-07-06 11:00:45', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/211', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 210');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (88, '2024-07-06 11:25:53', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 211');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (89, '2024-07-06 11:29:48', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 212');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (90, '2024-07-06 11:32:57', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/212', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 211');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (91, '2024-07-06 11:34:29', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/213', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 212');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (92, '2024-07-06 11:36:28', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 213');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (93, '2024-07-06 11:37:23', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/214', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 213');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (94, '2024-07-06 11:39:53', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/213', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 212');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (95, '2024-07-06 11:46:51', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 214');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (96, '2024-07-06 11:48:09', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/215', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 214');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (97, '2024-07-06 11:50:49', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 215');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (98, '2024-07-06 11:52:41', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/216', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 215');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (99, '2024-07-06 11:55:21', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/216', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 215');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (100, '2024-07-06 11:59:33', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/216', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 215');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (101, '2024-07-06 12:02:16', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 216');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (102, '2024-07-06 12:06:09', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/217', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 216');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (103, '2024-07-06 12:10:58', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 217');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (104, '2024-07-06 12:13:36', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 218');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (105, '2024-07-06 12:45:45', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 219');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (106, '2024-07-06 12:46:38', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 219');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (107, '2024-07-06 12:50:15', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 220');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (108, '2024-07-06 12:51:40', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 221');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (109, '2024-07-06 12:52:56', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 222');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (110, '2024-07-06 13:05:08', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 223');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (111, '2024-07-06 13:12:14', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 224');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (112, '2024-07-06 13:23:47', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 225');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (113, '2024-07-06 13:25:51', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/226', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 225');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (114, '2024-07-06 13:29:14', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 226');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (115, '2024-07-06 13:43:35', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 227');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (116, '2024-07-06 13:48:29', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/224', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 223');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (117, '2024-07-06 13:52:07', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/224', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 223');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (118, '2024-07-08 06:18:53', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/7', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : HDFC Bank A/c -105');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (119, '2024-07-08 06:23:11', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/194', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 194');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (120, '2024-07-08 06:24:12', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/195', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 195');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (121, '2024-07-08 06:24:55', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/196', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 196');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (122, '2024-07-08 06:25:36', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/197', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 197');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (123, '2024-07-08 06:26:17', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/206', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 198');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (124, '2024-07-08 06:26:42', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/198', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 199');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (125, '2024-07-08 06:27:11', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/200', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 200');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (126, '2024-07-08 06:28:00', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/201', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 201');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (127, '2024-07-08 06:28:53', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/202', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 202');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (128, '2024-07-08 06:29:03', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/203', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 203');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (129, '2024-07-08 06:29:46', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/204', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 204');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (130, '2024-07-08 06:30:47', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/205', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 205');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (131, '2024-07-08 06:30:56', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/207', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 206');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (132, '2024-07-08 06:31:05', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/208', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 207');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (133, '2024-07-08 06:31:16', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/209', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 208');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (134, '2024-07-08 06:31:27', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/210', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 209');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (135, '2024-07-08 07:10:37', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/add', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Ledger : GSFS Ltd');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (136, '2024-07-08 07:11:47', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/224', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 223');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (137, '2024-07-08 07:29:51', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 228');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (138, '2024-07-08 08:30:07', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/225', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 224');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (139, '2024-07-08 08:35:37', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/225', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 224');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (140, '2024-07-08 08:37:44', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/225', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 224');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (141, '2024-07-08 08:40:05', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 229');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (142, '2024-07-08 08:43:13', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 230');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (143, '2024-07-08 08:57:47', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/228', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 227');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (144, '2024-07-08 09:57:52', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/227', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 226');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (145, '2024-07-08 09:59:02', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/226', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 225');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (146, '2024-07-08 10:01:22', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/delete/journal/227', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Deleted Journal entry numbered 226');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (147, '2024-07-08 12:29:07', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 231');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (148, '2024-07-08 12:31:15', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 232');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (149, '2024-07-08 12:53:23', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 233');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (150, '2024-07-08 13:16:58', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 234');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (151, '2024-07-08 13:28:10', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 235');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (152, '2024-07-08 13:30:28', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 236');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (153, '2024-07-08 13:51:05', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 237');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (154, '2024-07-08 13:52:53', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 238');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (155, '2024-07-08 14:04:20', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 239');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (156, '2024-07-09 05:38:57', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 240');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (157, '2024-07-09 12:03:11', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 247');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (158, '2024-07-09 12:07:55', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/249', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 247');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (159, '2024-07-09 12:11:21', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Added Journal entry numbered 248');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (160, '2024-07-09 12:13:22', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/215', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 214');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (161, '2024-07-09 12:24:10', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/215', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 214');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (162, '2024-07-09 13:03:06', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/198', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 199');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (163, '2024-07-09 13:03:51', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/195', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 195');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (164, '2024-07-09 13:06:19', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/218', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 217');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (165, '2024-07-09 13:07:48', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/200', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 200');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (166, '2024-07-09 13:08:29', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/209', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 208');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (167, '2024-07-09 13:10:39', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/203', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 203');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (168, '2024-07-09 13:11:45', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/207', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 206');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (169, '2024-07-10 05:26:29', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/245', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 243');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (170, '2024-07-10 05:26:56', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/245', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 243');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (171, '2024-07-10 05:28:12', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/244', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 242');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (172, '2024-07-10 05:30:29', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/243', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 240');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (173, '2024-07-10 05:32:28', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/240', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 239');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (174, '2024-07-10 05:34:29', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/238', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 237');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (175, '2024-07-10 05:37:02', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/235', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 234');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (176, '2024-07-10 05:39:52', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/232', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 231');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (177, '2024-07-10 05:42:51', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/230', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 229');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (178, '2024-07-10 05:44:49', 1, '172.16.14.158', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/225', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0', 'Edited Journal entry numbered 224');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (179, '2024-07-11 12:01:42', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/41', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Amortisation of premium of Gsec 8.97%');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (180, '2024-07-11 12:03:01', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/34', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Interest on APSFC Bonds');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (181, '2024-07-11 12:03:20', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/35', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Interest on AXIS Bank');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (182, '2024-07-11 12:03:38', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/30', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Interest on Gsec');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (183, '2024-07-11 12:03:44', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/39', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Bank Charges');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (184, '2024-07-11 12:04:03', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Interest on S.B.I. Saving A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (185, '2024-07-11 12:04:14', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/32', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Interest on PFC');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (186, '2024-07-11 12:04:24', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/36', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Interest on Liquid Deposite on GSFS');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (187, '2024-07-11 12:04:29', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/38', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Amortisation of Premium paid on Gsec. 6.01 Bond');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (188, '2024-07-11 12:04:39', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/37', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Interest on Indusind saving Bank Account');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (189, '2024-07-11 12:04:50', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/31', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Interest on HDFC Saving A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (190, '2024-07-11 12:06:14', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : G.P.F. Fund');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (191, '2024-07-11 12:13:22', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/2', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Profit & Loss - Previous Year');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (192, '2024-07-11 12:14:57', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/29', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Interest Receivable');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (193, '2024-07-11 12:17:16', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/9', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF Final Payment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (194, '2024-07-11 12:17:45', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF For D.A.Difference A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (195, '2024-07-11 12:17:59', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/14', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF For D.A.Difference and Other Payment A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (196, '2024-07-11 12:21:02', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/11', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF Loan[Advance] Control A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (197, '2024-07-11 12:21:29', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/12', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF Part Final Control A/c');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (198, '2024-07-11 12:21:39', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/13', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF Regular Ded.');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (199, '2024-07-11 12:29:23', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/27', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Premium Paid on G Sec.');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (200, '2024-07-11 12:32:01', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/40', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Interest on GPF Balance');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (201, '2024-07-11 12:55:50', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : G.P.F. Fund');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (202, '2024-07-11 12:56:43', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/2', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Profit & Loss - Previous Year');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (203, '2024-07-11 13:00:30', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/13', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF Regular contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (204, '2024-07-11 13:01:06', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/9', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : GPF Final Payment');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (205, '2024-07-11 13:03:28', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/2', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Profit & Loss - Previous Year');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (206, '2024-07-11 13:03:52', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/2', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : Profit & Loss - Previous Year');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (207, '2024-07-11 13:18:11', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/239', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 238');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (208, '2024-07-11 13:22:34', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Journal entry numbered 249');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (209, '2024-07-11 13:27:38', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/edit/journal/215', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Journal entry numbered 214');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (210, '2024-07-11 13:29:31', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/ledgers/edit/1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Ledger : G.P.F. Fund');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (211, '2024-07-11 13:30:51', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/edit/18', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Group : Contribution by GPF Subscriber');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (212, '2024-07-11 13:31:43', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/edit/27', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Group : GPF Regular Contribution');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (213, '2024-07-11 13:33:00', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/edit/30', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Group : GPF Final Payment ');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (214, '2024-07-11 13:34:21', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/edit/28', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Group : GPF Loan / Advance');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (215, '2024-07-11 13:35:02', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/edit/29', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Group : GPF Part withdrawal');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (216, '2024-07-11 13:35:18', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/groups/edit/29', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Edited Group : GPF Part withdrawal');
INSERT INTO gpf.logs (id, date, level, host_ip, "user", url, user_agent, message) VALUES (217, '2024-07-17 08:17:06', 1, '172.16.14.11', 'admin', 'http://172.16.14.26/gpf_trust_fund/entries/add/journal', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Sa', 'Added Journal entry numbered 250');


--
-- TOC entry 3610 (class 0 OID 38007922)
-- Dependencies: 232
-- Data for Name: settings; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.settings (id, name, address, email, fy_start, fy_end, currency_symbol, currency_format, decimal_places, date_format, timezone, manage_inventory, account_locked, email_use_default, email_protocol, email_host, email_port, email_tls, email_username, email_password, email_from, print_paper_height, print_paper_width, print_margin_top, print_margin_bottom, print_margin_left, print_margin_right, print_orientation, print_page_format, database_version, settings) VALUES (1, 'GPFTRUST', 'Gandhinagar', 'dantaniprakash08@gmail.com', '2023-04-01', '2024-03-31', 'INR', '##,###.##', 2, 'd-M-Y|dd-M-yy', 'UTC', 0, 1, 1, 'Smtp', '', 0, 0, '', '', '', 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 'P', 'H', 6, NULL);


--
-- TOC entry 3604 (class 0 OID 38007894)
-- Dependencies: 226
-- Data for Name: tags; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.tags (id, title, color, background) VALUES (1, 'SBI', '000000', 'ff0000');


--
-- TOC entry 3590 (class 0 OID 37551726)
-- Dependencies: 212
-- Data for Name: wzaccounts; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.wzaccounts (id, label, db_datasource, db_database, db_host, db_port, db_login, db_password, db_prefix, db_persistent, db_schema, db_unixsocket, db_settings, ssl_key, ssl_cert, ssl_ca, hidden, others) VALUES (1, 'GMBGPF202324', 'Database/Postgres', 'gmb_gpf_trust_fund', '172.16.14.18', 5432, 'gmbports', 'gmbports', '', '0', 'gpf', '', '', NULL, NULL, NULL, 0, NULL);
INSERT INTO gpf.wzaccounts (id, label, db_datasource, db_database, db_host, db_port, db_login, db_password, db_prefix, db_persistent, db_schema, db_unixsocket, db_settings, ssl_key, ssl_cert, ssl_ca, hidden, others) VALUES (2, 'GMBGPF202425', 'Database/Postgres', 'gmb_gpf_trust_fund', '172.16.14.18', 5432, 'gmbports', 'gmbports', '', '0', 'gpf_2425', '', '', NULL, NULL, NULL, 0, NULL);


--
-- TOC entry 3594 (class 0 OID 37551771)
-- Dependencies: 216
-- Data for Name: wzsettings; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.wzsettings (id, sitename, drcr_toby, enable_logging, row_count, user_registration, admin_verification, email_verification, email_protocol, email_host, email_port, email_tls, email_username, email_password, email_from, others) VALUES (1, 'http://localhost/gpf_trust_fund/', 'drcr', 1, 10, 0, 0, 0, 'Smtp', '', 0, 0, 'prakash96', 'Gmb@2023', '', NULL);


--
-- TOC entry 3596 (class 0 OID 37551795)
-- Dependencies: 218
-- Data for Name: wzuseraccounts; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--



--
-- TOC entry 3592 (class 0 OID 37551750)
-- Dependencies: 214
-- Data for Name: wzusers; Type: TABLE DATA; Schema: gpf; Owner: gmbports
--

INSERT INTO gpf.wzusers (id, username, password, fullname, email, timezone, role, status, verification_key, email_verified, admin_verified, retry_count, all_accounts, default_account, others) VALUES (1, 'admin', 'fe7dbd63d0da60b0c7e1f20b563c0f4b620c6ac8', 'GPF-TRSUT-FUND', 'dantaniprakash08@gmail.com', 'UTC', 'admin', 1, '', 1, 1, 0, 1, 0, NULL);


--
-- TOC entry 3622 (class 0 OID 83165335)
-- Dependencies: 244
-- Data for Name: entries; Type: TABLE DATA; Schema: gpf_2425; Owner: gmbports
--



--
-- TOC entry 3624 (class 0 OID 83165346)
-- Dependencies: 246
-- Data for Name: entryitems; Type: TABLE DATA; Schema: gpf_2425; Owner: gmbports
--



--
-- TOC entry 3618 (class 0 OID 83165311)
-- Dependencies: 240
-- Data for Name: entrytypes; Type: TABLE DATA; Schema: gpf_2425; Owner: gmbports
--

INSERT INTO gpf_2425.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (1, 'receipt', 'Receipt', 'Received in Bank account or Cash account', 1, 1, '', '', 0, 2);
INSERT INTO gpf_2425.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (2, 'payment', 'Payment', 'Payment made from Bank account or Cash account', 1, 1, '', '', 0, 3);
INSERT INTO gpf_2425.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (3, 'contra', 'Contra', 'Transfer between Bank account and Cash account', 1, 1, '', '', 0, 4);
INSERT INTO gpf_2425.entrytypes (id, label, name, description, base_type, numbering, prefix, suffix, zero_padding, restriction_bankcash) VALUES (4, 'journal', 'Journal', 'Transaction that does not involve a Bank account or Cash account', 1, 1, '', '', 0, 5);


--
-- TOC entry 3614 (class 0 OID 83165278)
-- Dependencies: 236
-- Data for Name: groups; Type: TABLE DATA; Schema: gpf_2425; Owner: gmbports
--

INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (1, NULL, 'Assets', NULL, 0);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (23, 1, 'ACCRUED INTEREST', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (17, 1, 'BANK', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (24, 1, 'Curent Assets', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (5, 1, 'Fixed Assets', NULL, 0);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (25, 1, 'GUJARAT MARITIME BOARD,GPF-GANDHINAGAR', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (26, 25, 'Gujarat Maritime Board,Jamnagar', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (19, 1, 'INVESTMENT', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (20, 19, 'CATEGORY - A', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (21, 19, 'CATEGORY - B', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (22, 19, 'CATEGORY - C', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (2, NULL, 'Liabilities and Owners Equity', NULL, 0);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (8, 2, 'Capital Account', NULL, 0);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (18, 8, 'Contribution by GPF Subscriber', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (27, 18, 'GPF Regular Contribution', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (30, 8, 'GPF Final Payment ', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (28, 8, 'GPF Loan / Advance', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (29, 8, 'GPF Part withdrawal', NULL, 1);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (9, 2, 'Current Liabilities', NULL, 0);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (3, NULL, 'Incomes', NULL, 0);
INSERT INTO gpf_2425.groups (id, parent_id, name, code, affects_gross) VALUES (4, NULL, 'Expenses', NULL, 0);


--
-- TOC entry 3616 (class 0 OID 83165294)
-- Dependencies: 238
-- Data for Name: ledgers; Type: TABLE DATA; Schema: gpf_2425; Owner: gmbports
--

INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (25, 23, 'Accrued Interest on 8.97%', NULL, 2211117.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (22, 23, 'Accrued Interest on APSFC -9.85% 2024', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (23, 23, 'Accrued Interest on G SEC. 6.01%', NULL, 34578.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (24, 23, 'Accrued Interest on GOI -2027 8.28%', NULL, 152443.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (5, 17, 'Axis Bank.', NULL, 1308.54, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (6, 17, 'HDFC Bank--777', NULL, 14742075.90, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (7, 17, 'HDFC Bank A/c -105', NULL, 4091222.83, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (8, 17, 'Indusind Bank', NULL, 221878.01, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (4, 17, 'State Bank Of India,Gandhinagar-10005450337', NULL, 286116708.91, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (29, 24, 'Interest Receivable', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (26, 24, 'TDS Receivable 2010-11', NULL, 66930.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (28, 26, 'JAMNAGAR-XEN(M)-II', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (15, 20, '8.28 GOI-2027', NULL, 67220000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (17, 20, '8.97% GOI - 2030', NULL, 76900000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (18, 20, 'APSFC - NON SLR BONDS-9.85% -2024', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (16, 20, 'central Government Security 6.01% 2028', NULL, 42000000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (27, 20, 'Premium Paid on G Sec.', NULL, 57120.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (19, 20, 'Premium Paid on GOI - 8.97 (2030)', NULL, 1553836.59, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (20, 21, 'SREI Equipment Finace Ltd', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (21, 22, 'Aditya Birla fund.', NULL, 22693946.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (99, 22, 'GSFS Ltd', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (2, 2, 'Profit & Loss - Previous Year', NULL, 45653644.96, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (3, 2, 'Provision Of  Interest Receivable on SREI Equp.', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (1, 8, 'G.P.F. Fund', NULL, 1194604337.24, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (10, 18, 'GPF For D.A.Difference A/c', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (14, 18, 'GPF For D.A.Difference and Other Payment A/c', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (43, 27, 'Alang GPF Contribution', NULL, 2949000.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (44, 27, 'Alang Notified GPF Contribution', NULL, 2475000.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (45, 27, 'Bharuch GPF Contribution', NULL, 3818000.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (46, 27, 'Bhavnagar GPF Contribution', NULL, 10780000.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (47, 27, 'Gandhinagar GPF Contribution', NULL, 20870060.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (13, 27, 'GPF Regular contribution', NULL, 1244599189.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (48, 27, 'Jafrabad GPF Contribution', NULL, 1516350.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (49, 27, 'Jamnagar GPF Contribution', NULL, 16011352.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (50, 27, 'Magdalla (Surat) GPF Contribution', NULL, 7395000.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (51, 27, 'Mandvi GPF Contribution', NULL, 2686500.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (52, 27, 'Navlakhi GPF Contribution', NULL, 6394500.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (53, 27, 'Okha GPF Contribution', NULL, 4974500.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (54, 27, 'Porbandar GPF Contribution', NULL, 5667000.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (55, 27, 'Port & Transport Department GPF Contribution', NULL, 82500.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (56, 27, 'Veraval GPF Contribution', NULL, 12397263.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (9, 30, 'GPF Final Payment', NULL, 1761285181.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (85, 30, 'GPF final Payment - Alang', NULL, 3462882.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (86, 30, 'GPF final Payment - Alang Notified', NULL, 364768.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (87, 30, 'GPF final Payment - Bharuch', NULL, 4195993.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (88, 30, 'GPF final Payment - Bhavnagar', NULL, 27555721.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (89, 30, 'GPF final Payment - Gandhinagar', NULL, 50307554.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (90, 30, 'GPF final Payment - Jafrabad', NULL, 3263952.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (91, 30, 'GPF final Payment - Jamnagar', NULL, 23376523.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (92, 30, 'GPF final Payment - Magdalla (Surat)', NULL, 3561067.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (93, 30, 'GPF final Payment - Mandvi', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (94, 30, 'GPF final Payment - Navlakhi', NULL, 5737896.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (95, 30, 'GPF final Payment - Okha', NULL, 3960472.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (96, 30, 'GPF final Payment - Porbandar', NULL, 11485893.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (97, 30, 'GPF final Payment - Port & Transport Department', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (98, 30, 'GPF final Payment - Veraval', NULL, 21930021.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (57, 28, 'Alang Loan Repayment', NULL, 150000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (58, 28, 'Alang Notified Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (59, 28, 'Bharuch Loan Repayment', NULL, 117776.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (60, 28, 'Bhavnagar Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (61, 28, 'Gandhinagar Loan Repayment', NULL, 464668.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (11, 28, 'GPF Loan[Advance] Control A/c', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (62, 28, 'Jafrabad Loan Repayment', NULL, 22884.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (63, 28, 'Jamnagar Loan Repayment', NULL, 190204.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (64, 28, 'Magdalla (Surat) Loan Repayment', NULL, 49446.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (65, 28, 'Mandvi Loan Repayment', NULL, 13890.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (66, 28, 'Navlakhi Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (67, 28, 'Okha Loan Repayment', NULL, 101600.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (68, 28, 'Porbandar Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (69, 28, 'Port & Transport Department Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (70, 28, 'Veraval Loan Repayment', NULL, 0.00, 'C', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (12, 29, 'GPF Part Final Control A/c', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (71, 29, 'GPF withdrawal Payment - Alang', NULL, 975000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (72, 29, 'GPF withdrawal Payment - Alang Notified', NULL, 1650000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (73, 29, 'GPF withdrawal Payment - Bharuch', NULL, 1291000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (74, 29, 'GPF withdrawal Payment - Bhavnagar', NULL, 2632000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (75, 29, 'GPF withdrawal Payment - Gandhinagar', NULL, 18009000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (76, 29, 'GPF withdrawal Payment - Jafrabad', NULL, 1240000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (77, 29, 'GPF withdrawal Payment - Jamnagar', NULL, 7852000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (78, 29, 'GPF withdrawal Payment - Magdalla (Surat)', NULL, 3422000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (79, 29, 'GPF withdrawal Payment - Mandvi', NULL, 787000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (80, 29, 'GPF withdrawal Payment - Navlakhi', NULL, 2419000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (81, 29, 'GPF withdrawal Payment - Okha', NULL, 3044000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (82, 29, 'GPF withdrawal Payment - Porbandar', NULL, 1940500.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (83, 29, 'GPF withdrawal Payment - Port & Transport Department', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (84, 29, 'GPF withdrawal Payment - Veraval', NULL, 4395000.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (34, 3, 'Interest on APSFC Bonds', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (35, 3, 'Interest on AXIS Bank', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (30, 3, 'Interest on Gsec', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (31, 3, 'Interest on HDFC Saving A/c', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (37, 3, 'Interest on Indusind saving Bank Account', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (36, 3, 'Interest on Liquid Deposite on GSFS', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (32, 3, 'Interest on PFC', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (33, 3, 'Interest on S.B.I. Saving A/c', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (41, 4, 'Amortisation of premium of Gsec 8.97%', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (38, 4, 'Amortisation of Premium paid on Gsec. 6.01 Bond', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (39, 4, 'Bank Charges', NULL, 0.00, 'D', 0, 0, '');
INSERT INTO gpf_2425.ledgers (id, group_id, name, code, op_balance, op_balance_dc, type, reconciliation, notes) VALUES (40, 4, 'Interest on GPF Balance', NULL, 0.00, 'D', 0, 0, '');


--
-- TOC entry 3628 (class 0 OID 83165375)
-- Dependencies: 250
-- Data for Name: logs; Type: TABLE DATA; Schema: gpf_2425; Owner: gmbports
--



--
-- TOC entry 3626 (class 0 OID 83165354)
-- Dependencies: 248
-- Data for Name: settings; Type: TABLE DATA; Schema: gpf_2425; Owner: gmbports
--

INSERT INTO gpf_2425.settings (id, name, address, email, fy_start, fy_end, currency_symbol, currency_format, decimal_places, date_format, timezone, manage_inventory, account_locked, email_use_default, email_protocol, email_host, email_port, email_tls, email_username, email_password, email_from, print_paper_height, print_paper_width, print_margin_top, print_margin_bottom, print_margin_left, print_margin_right, print_orientation, print_page_format, database_version, settings) VALUES (1, 'GMBGPFTRUST', 'Gandhinagar', 'dantaniprakash08@gmail.com', '2024-04-01', '2025-03-31', 'INR', '##,###.##', 2, 'd-M-Y|dd-M-yy', 'UTC', 0, 0, 1, 'Smtp', '', 0, 0, '', '', '', 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 'P', 'H', 6, NULL);


--
-- TOC entry 3620 (class 0 OID 83165326)
-- Dependencies: 242
-- Data for Name: tags; Type: TABLE DATA; Schema: gpf_2425; Owner: gmbports
--

INSERT INTO gpf_2425.tags (id, title, color, background) VALUES (1, 'SBI', '000000', 'ff0000');


--
-- TOC entry 3654 (class 0 OID 0)
-- Dependencies: 227
-- Name: entries_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.entries_id_seq', 252, true);


--
-- TOC entry 3655 (class 0 OID 0)
-- Dependencies: 229
-- Name: entryitems_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.entryitems_id_seq', 886, true);


--
-- TOC entry 3656 (class 0 OID 0)
-- Dependencies: 223
-- Name: entrytypes_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.entrytypes_id_seq', 4, true);


--
-- TOC entry 3657 (class 0 OID 0)
-- Dependencies: 219
-- Name: groups_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.groups_id_seq', 86, true);


--
-- TOC entry 3658 (class 0 OID 0)
-- Dependencies: 221
-- Name: ledgers_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.ledgers_id_seq', 99, true);


--
-- TOC entry 3659 (class 0 OID 0)
-- Dependencies: 233
-- Name: logs_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.logs_id_seq', 217, true);


--
-- TOC entry 3660 (class 0 OID 0)
-- Dependencies: 231
-- Name: settings_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.settings_id_seq', 1, true);


--
-- TOC entry 3661 (class 0 OID 0)
-- Dependencies: 225
-- Name: tags_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.tags_id_seq', 1, true);


--
-- TOC entry 3662 (class 0 OID 0)
-- Dependencies: 211
-- Name: wzaccounts_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.wzaccounts_id_seq', 2, true);


--
-- TOC entry 3663 (class 0 OID 0)
-- Dependencies: 215
-- Name: wzsettings_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.wzsettings_id_seq', 1, false);


--
-- TOC entry 3664 (class 0 OID 0)
-- Dependencies: 217
-- Name: wzuseraccounts_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.wzuseraccounts_id_seq', 1, false);


--
-- TOC entry 3665 (class 0 OID 0)
-- Dependencies: 213
-- Name: wzusers_id_seq; Type: SEQUENCE SET; Schema: gpf; Owner: gmbports
--

SELECT pg_catalog.setval('gpf.wzusers_id_seq', 1, true);


--
-- TOC entry 3666 (class 0 OID 0)
-- Dependencies: 243
-- Name: entries_id_seq; Type: SEQUENCE SET; Schema: gpf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gpf_2425.entries_id_seq', 1, false);


--
-- TOC entry 3667 (class 0 OID 0)
-- Dependencies: 245
-- Name: entryitems_id_seq; Type: SEQUENCE SET; Schema: gpf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gpf_2425.entryitems_id_seq', 1, false);


--
-- TOC entry 3668 (class 0 OID 0)
-- Dependencies: 239
-- Name: entrytypes_id_seq; Type: SEQUENCE SET; Schema: gpf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gpf_2425.entrytypes_id_seq', 4, true);


--
-- TOC entry 3669 (class 0 OID 0)
-- Dependencies: 235
-- Name: groups_id_seq; Type: SEQUENCE SET; Schema: gpf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gpf_2425.groups_id_seq', 30, true);


--
-- TOC entry 3670 (class 0 OID 0)
-- Dependencies: 237
-- Name: ledgers_id_seq; Type: SEQUENCE SET; Schema: gpf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gpf_2425.ledgers_id_seq', 99, true);


--
-- TOC entry 3671 (class 0 OID 0)
-- Dependencies: 249
-- Name: logs_id_seq; Type: SEQUENCE SET; Schema: gpf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gpf_2425.logs_id_seq', 1, false);


--
-- TOC entry 3672 (class 0 OID 0)
-- Dependencies: 247
-- Name: settings_id_seq; Type: SEQUENCE SET; Schema: gpf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gpf_2425.settings_id_seq', 1, true);


--
-- TOC entry 3673 (class 0 OID 0)
-- Dependencies: 241
-- Name: tags_id_seq; Type: SEQUENCE SET; Schema: gpf_2425; Owner: gmbports
--

SELECT pg_catalog.setval('gpf_2425.tags_id_seq', 1, true);


--
-- TOC entry 3405 (class 2606 OID 38007912)
-- Name: entries entries_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.entries
    ADD CONSTRAINT entries_pkey PRIMARY KEY (id);


--
-- TOC entry 3407 (class 2606 OID 38007920)
-- Name: entryitems entryitems_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.entryitems
    ADD CONSTRAINT entryitems_pkey PRIMARY KEY (id);


--
-- TOC entry 3397 (class 2606 OID 38007892)
-- Name: entrytypes entrytypes_label_key; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.entrytypes
    ADD CONSTRAINT entrytypes_label_key UNIQUE (label);


--
-- TOC entry 3399 (class 2606 OID 38007890)
-- Name: entrytypes entrytypes_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.entrytypes
    ADD CONSTRAINT entrytypes_pkey PRIMARY KEY (id);


--
-- TOC entry 3385 (class 2606 OID 38007860)
-- Name: groups groups_code_key; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.groups
    ADD CONSTRAINT groups_code_key UNIQUE (code);


--
-- TOC entry 3387 (class 2606 OID 38007858)
-- Name: groups groups_name_key; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.groups
    ADD CONSTRAINT groups_name_key UNIQUE (name);


--
-- TOC entry 3389 (class 2606 OID 38007856)
-- Name: groups groups_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.groups
    ADD CONSTRAINT groups_pkey PRIMARY KEY (id);


--
-- TOC entry 3391 (class 2606 OID 38007877)
-- Name: ledgers ledgers_code_key; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.ledgers
    ADD CONSTRAINT ledgers_code_key UNIQUE (code);


--
-- TOC entry 3393 (class 2606 OID 38007875)
-- Name: ledgers ledgers_name_key; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.ledgers
    ADD CONSTRAINT ledgers_name_key UNIQUE (name);


--
-- TOC entry 3395 (class 2606 OID 38007873)
-- Name: ledgers ledgers_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.ledgers
    ADD CONSTRAINT ledgers_pkey PRIMARY KEY (id);


--
-- TOC entry 3411 (class 2606 OID 38007950)
-- Name: logs logs_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.logs
    ADD CONSTRAINT logs_pkey PRIMARY KEY (id);


--
-- TOC entry 3409 (class 2606 OID 38007941)
-- Name: settings settings_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.settings
    ADD CONSTRAINT settings_pkey PRIMARY KEY (id);


--
-- TOC entry 3401 (class 2606 OID 38007899)
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- TOC entry 3403 (class 2606 OID 38007901)
-- Name: tags tags_title_key; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.tags
    ADD CONSTRAINT tags_title_key UNIQUE (title);


--
-- TOC entry 3377 (class 2606 OID 37551748)
-- Name: wzaccounts wzaccounts_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.wzaccounts
    ADD CONSTRAINT wzaccounts_pkey PRIMARY KEY (id);


--
-- TOC entry 3381 (class 2606 OID 37551793)
-- Name: wzsettings wzsettings_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.wzsettings
    ADD CONSTRAINT wzsettings_pkey PRIMARY KEY (id);


--
-- TOC entry 3383 (class 2606 OID 37551801)
-- Name: wzuseraccounts wzuseraccounts_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.wzuseraccounts
    ADD CONSTRAINT wzuseraccounts_pkey PRIMARY KEY (id);


--
-- TOC entry 3379 (class 2606 OID 37551769)
-- Name: wzusers wzusers_pkey; Type: CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.wzusers
    ADD CONSTRAINT wzusers_pkey PRIMARY KEY (id);


--
-- TOC entry 3433 (class 2606 OID 83165344)
-- Name: entries entries_pkey; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entries
    ADD CONSTRAINT entries_pkey PRIMARY KEY (id);


--
-- TOC entry 3435 (class 2606 OID 83165352)
-- Name: entryitems entryitems_pkey; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entryitems
    ADD CONSTRAINT entryitems_pkey PRIMARY KEY (id);


--
-- TOC entry 3425 (class 2606 OID 83165324)
-- Name: entrytypes entrytypes_label_key; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entrytypes
    ADD CONSTRAINT entrytypes_label_key UNIQUE (label);


--
-- TOC entry 3427 (class 2606 OID 83165322)
-- Name: entrytypes entrytypes_pkey; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entrytypes
    ADD CONSTRAINT entrytypes_pkey PRIMARY KEY (id);


--
-- TOC entry 3413 (class 2606 OID 83165292)
-- Name: groups groups_code_key; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.groups
    ADD CONSTRAINT groups_code_key UNIQUE (code);


--
-- TOC entry 3415 (class 2606 OID 83165290)
-- Name: groups groups_name_key; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.groups
    ADD CONSTRAINT groups_name_key UNIQUE (name);


--
-- TOC entry 3417 (class 2606 OID 83165288)
-- Name: groups groups_pkey; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.groups
    ADD CONSTRAINT groups_pkey PRIMARY KEY (id);


--
-- TOC entry 3419 (class 2606 OID 83165309)
-- Name: ledgers ledgers_code_key; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.ledgers
    ADD CONSTRAINT ledgers_code_key UNIQUE (code);


--
-- TOC entry 3421 (class 2606 OID 83165307)
-- Name: ledgers ledgers_name_key; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.ledgers
    ADD CONSTRAINT ledgers_name_key UNIQUE (name);


--
-- TOC entry 3423 (class 2606 OID 83165305)
-- Name: ledgers ledgers_pkey; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.ledgers
    ADD CONSTRAINT ledgers_pkey PRIMARY KEY (id);


--
-- TOC entry 3439 (class 2606 OID 83165382)
-- Name: logs logs_pkey; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.logs
    ADD CONSTRAINT logs_pkey PRIMARY KEY (id);


--
-- TOC entry 3437 (class 2606 OID 83165373)
-- Name: settings settings_pkey; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.settings
    ADD CONSTRAINT settings_pkey PRIMARY KEY (id);


--
-- TOC entry 3429 (class 2606 OID 83165331)
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- TOC entry 3431 (class 2606 OID 83165333)
-- Name: tags tags_title_key; Type: CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.tags
    ADD CONSTRAINT tags_title_key UNIQUE (title);


--
-- TOC entry 3442 (class 2606 OID 38007951)
-- Name: groups groups_fk_check_parent_id; Type: FK CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.groups
    ADD CONSTRAINT groups_fk_check_parent_id FOREIGN KEY (parent_id) REFERENCES gpf.groups(id);


--
-- TOC entry 3443 (class 2606 OID 38007956)
-- Name: ledgers ledgers_fk_check_group_id; Type: FK CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.ledgers
    ADD CONSTRAINT ledgers_fk_check_group_id FOREIGN KEY (group_id) REFERENCES gpf.groups(id);


--
-- TOC entry 3441 (class 2606 OID 37551807)
-- Name: wzuseraccounts wzuseraccounts_wzaccount_id_fkey; Type: FK CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.wzuseraccounts
    ADD CONSTRAINT wzuseraccounts_wzaccount_id_fkey FOREIGN KEY (wzaccount_id) REFERENCES gpf.wzaccounts(id);


--
-- TOC entry 3440 (class 2606 OID 37551802)
-- Name: wzuseraccounts wzuseraccounts_wzuser_id_fkey; Type: FK CONSTRAINT; Schema: gpf; Owner: gmbports
--

ALTER TABLE ONLY gpf.wzuseraccounts
    ADD CONSTRAINT wzuseraccounts_wzuser_id_fkey FOREIGN KEY (wzuser_id) REFERENCES gpf.wzusers(id);


--
-- TOC entry 3446 (class 2606 OID 83165393)
-- Name: entries entries_fk_check_entrytype_id; Type: FK CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entries
    ADD CONSTRAINT entries_fk_check_entrytype_id FOREIGN KEY (entrytype_id) REFERENCES gpf_2425.entrytypes(id);


--
-- TOC entry 3447 (class 2606 OID 83165398)
-- Name: entries entries_fk_check_tag_id; Type: FK CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entries
    ADD CONSTRAINT entries_fk_check_tag_id FOREIGN KEY (tag_id) REFERENCES gpf_2425.tags(id);


--
-- TOC entry 3448 (class 2606 OID 83165403)
-- Name: entryitems entryitems_fk_check_entry_id; Type: FK CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entryitems
    ADD CONSTRAINT entryitems_fk_check_entry_id FOREIGN KEY (entry_id) REFERENCES gpf_2425.entries(id);


--
-- TOC entry 3449 (class 2606 OID 83165408)
-- Name: entryitems entryitems_fk_check_ledger_id; Type: FK CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.entryitems
    ADD CONSTRAINT entryitems_fk_check_ledger_id FOREIGN KEY (ledger_id) REFERENCES gpf_2425.ledgers(id);


--
-- TOC entry 3444 (class 2606 OID 83165383)
-- Name: groups groups_fk_check_parent_id; Type: FK CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.groups
    ADD CONSTRAINT groups_fk_check_parent_id FOREIGN KEY (parent_id) REFERENCES gpf_2425.groups(id);


--
-- TOC entry 3445 (class 2606 OID 83165388)
-- Name: ledgers ledgers_fk_check_group_id; Type: FK CONSTRAINT; Schema: gpf_2425; Owner: gmbports
--

ALTER TABLE ONLY gpf_2425.ledgers
    ADD CONSTRAINT ledgers_fk_check_group_id FOREIGN KEY (group_id) REFERENCES gpf_2425.groups(id);


-- Completed on 2024-12-30 17:56:18

--
-- PostgreSQL database dump complete
--


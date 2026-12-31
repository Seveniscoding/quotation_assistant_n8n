--
-- PostgreSQL database dump
--

\restrict R0hQpdAaSvduGvTsjfG8fhasfanaYiRUDOt49B1p8n9GyfeA4WVqx1HUzfZ27gH

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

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
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA public;


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: communication_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.communication_items (
    item_id bigint NOT NULL,
    communication_id bigint NOT NULL,
    product_id bigint,
    product_description text,
    quantity numeric,
    unit text,
    target_price numeric,
    quoted_price numeric,
    price_condition text,
    currency text,
    price_unit text,
    special_requirements text,
    remarks text,
    original_price_text text,
    original_quantity_text text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: communication_items_item_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.communication_items ALTER COLUMN item_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.communication_items_item_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: communications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.communications (
    communication_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    thread_id uuid,
    direction text NOT NULL,
    contact_person text,
    sales_person text,
    channel text,
    communication_type text,
    customer_intent text,
    original_message text,
    attachment_ref text,
    ai_summary text,
    general_requirements text,
    unconfirmed_info text,
    sales_notes text,
    occurred_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT communications_direction_check CHECK ((direction = ANY (ARRAY['Incoming'::text, 'Outgoing'::text])))
);


--
-- Name: communications_communication_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.communications ALTER COLUMN communication_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.communications_communication_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: customers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customers (
    customer_id bigint NOT NULL,
    company_name text NOT NULL,
    contact_person text,
    email text,
    phone text,
    contact_details text,
    customer_status text DEFAULT 'Unknown'::text,
    remarks text,
    external_customer_id text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: customers_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.customers ALTER COLUMN customer_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.customers_customer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    product_id bigint NOT NULL,
    product_name text,
    product_model text,
    category text,
    specifications text,
    remarks text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: products_product_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.products ALTER COLUMN product_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.products_product_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: communication_items communication_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.communication_items
    ADD CONSTRAINT communication_items_pkey PRIMARY KEY (item_id);


--
-- Name: communications communications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.communications
    ADD CONSTRAINT communications_pkey PRIMARY KEY (communication_id);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (customer_id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (product_id);


--
-- Name: idx_communications_customer_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_communications_customer_time ON public.communications USING btree (customer_id, occurred_at);


--
-- Name: idx_communications_thread; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_communications_thread ON public.communications USING btree (thread_id);


--
-- Name: idx_customers_company; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_customers_company ON public.customers USING btree (company_name);


--
-- Name: idx_items_communication; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_items_communication ON public.communication_items USING btree (communication_id);


--
-- Name: idx_items_product; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_items_product ON public.communication_items USING btree (product_id);


--
-- Name: idx_products_model; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_products_model ON public.products USING btree (product_model);


--
-- Name: communication_items communication_items_communication_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.communication_items
    ADD CONSTRAINT communication_items_communication_id_fkey FOREIGN KEY (communication_id) REFERENCES public.communications(communication_id);


--
-- Name: communication_items communication_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.communication_items
    ADD CONSTRAINT communication_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- Name: communications communications_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.communications
    ADD CONSTRAINT communications_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id);


--
-- PostgreSQL database dump complete
--

\unrestrict R0hQpdAaSvduGvTsjfG8fhasfanaYiRUDOt49B1p8n9GyfeA4WVqx1HUzfZ27gH


-- e.eremeev / schema.sql — схема БД коворкинга
-- Запуск: psql -v ON_ERROR_STOP=1 -f db/schema.sql

\encoding UTF8

CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA public;

SET default_tablespace = '';
SET default_table_access_method = heap;

CREATE TABLE public.office (
    office_id   bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
    code        text NOT NULL,
    city        text NOT NULL,
    address     text NOT NULL,
    opened_date date NOT NULL
);

CREATE TABLE public.room (
    room_id       bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
    office_id     bigint         NOT NULL,
    room_code     text           NOT NULL,
    title         text           NOT NULL,
    capacity      smallint       NOT NULL,
    hourly_rate   numeric(10, 2) NOT NULL,
    has_projector boolean        DEFAULT false NOT NULL,
    is_active     boolean        DEFAULT true NOT NULL
);

CREATE TABLE public.equipment (
    equipment_id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
    code         text NOT NULL,
    name         text NOT NULL,
    category     text NOT NULL
);

CREATE TABLE public.room_equipment (
    room_id      bigint   NOT NULL,
    equipment_id bigint   NOT NULL,
    quantity     smallint DEFAULT 1 NOT NULL,
    installed_at date     DEFAULT CURRENT_DATE NOT NULL
);

CREATE TABLE public.member (
    member_id       bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
    full_name       text        NOT NULL,
    email           text        NOT NULL,
    phone           text,
    membership_tier text        DEFAULT 'basic'::text NOT NULL,
    registered_at   timestamptz DEFAULT now() NOT NULL,
    is_blocked      boolean     DEFAULT false NOT NULL
);

CREATE TABLE public.booking (
    booking_id  bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
    room_id     bigint      NOT NULL,
    member_id   bigint      NOT NULL,
    period      tstzrange   NOT NULL,
    attendees   smallint    NOT NULL,
    status      text        DEFAULT 'confirmed'::text NOT NULL,
    purpose     text,
    created_at  timestamptz DEFAULT now() NOT NULL
);

ALTER TABLE ONLY public.office
    ADD CONSTRAINT pk_office PRIMARY KEY (office_id),
    ADD CONSTRAINT uq_office_code UNIQUE (code),
    ADD CONSTRAINT ck_office_code CHECK ((code ~ '^[A-Z0-9_-]{2,16}$'::text));

ALTER TABLE ONLY public.room
    ADD CONSTRAINT pk_room PRIMARY KEY (room_id),
    ADD CONSTRAINT uq_room_office_code UNIQUE (office_id, room_code),
    ADD CONSTRAINT ck_room_capacity CHECK (((capacity >= 1) AND (capacity <= 200))),
    ADD CONSTRAINT ck_room_hourly_rate CHECK ((hourly_rate >= (0)::numeric));

ALTER TABLE ONLY public.equipment
    ADD CONSTRAINT pk_equipment PRIMARY KEY (equipment_id),
    ADD CONSTRAINT uq_equipment_code UNIQUE (code),
    ADD CONSTRAINT ck_equipment_category CHECK ((category = ANY (ARRAY['av'::text, 'network'::text, 'furniture'::text, 'other'::text])));

ALTER TABLE ONLY public.room_equipment
    ADD CONSTRAINT pk_room_equipment PRIMARY KEY (room_id, equipment_id),
    ADD CONSTRAINT ck_room_equipment_qty CHECK ((quantity > 0));

ALTER TABLE ONLY public.member
    ADD CONSTRAINT pk_member PRIMARY KEY (member_id),
    ADD CONSTRAINT uq_member_email UNIQUE (email),
    ADD CONSTRAINT ck_member_email CHECK ((email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'::text)),
    ADD CONSTRAINT ck_member_tier CHECK ((membership_tier = ANY (ARRAY['basic'::text, 'pro'::text, 'enterprise'::text])));

ALTER TABLE ONLY public.booking
    ADD CONSTRAINT pk_booking PRIMARY KEY (booking_id),
    ADD CONSTRAINT ck_booking_period CHECK (((NOT isempty(period)) AND lower_inc(period) AND (NOT upper_inc(period)))),
    ADD CONSTRAINT ck_booking_attendees CHECK ((attendees > 0)),
    ADD CONSTRAINT ck_booking_status CHECK ((status = ANY (ARRAY['confirmed'::text, 'completed'::text, 'cancelled'::text]))),
    ADD CONSTRAINT ex_booking_no_overlap EXCLUDE USING gist (room_id WITH =, period WITH &&) WHERE ((status <> 'cancelled'::text));

ALTER TABLE ONLY public.room
    ADD CONSTRAINT fk_room_office FOREIGN KEY (office_id) REFERENCES public.office(office_id) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE ONLY public.room_equipment
    ADD CONSTRAINT fk_room_equipment_room FOREIGN KEY (room_id) REFERENCES public.room(room_id) ON UPDATE CASCADE ON DELETE CASCADE,
    ADD CONSTRAINT fk_room_equipment_equipment FOREIGN KEY (equipment_id) REFERENCES public.equipment(equipment_id) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE ONLY public.booking
    ADD CONSTRAINT fk_booking_room FOREIGN KEY (room_id) REFERENCES public.room(room_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    ADD CONSTRAINT fk_booking_member FOREIGN KEY (member_id) REFERENCES public.member(member_id) ON UPDATE CASCADE ON DELETE RESTRICT;

CREATE INDEX ix_room_office_id ON public.room USING btree (office_id);
CREATE INDEX ix_room_equipment_equipment_id ON public.room_equipment USING btree (equipment_id);
CREATE INDEX ix_booking_room_id ON public.booking USING btree (room_id);
CREATE INDEX ix_booking_member_id ON public.booking USING btree (member_id);
CREATE INDEX ix_room_active_capacity ON public.room USING btree (capacity DESC) WHERE (is_active = true);
CREATE INDEX ix_booking_status_period ON public.booking USING btree (status, lower(period));
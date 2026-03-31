-- Snowflake DDL for Cavy Show Data Model

-- EXHIBITOR table
CREATE TABLE exhibitor (
    exhibitor_id INTEGER AUTOINCREMENT PRIMARY KEY,
    name STRING,
    county STRING,
    age INTEGER,
    grade INTEGER,
    club STRING,
    novice BOOLEAN,
    contact_email STRING,
    contact_phone STRING
);

-- SHOW table
CREATE TABLE show (
    show_id INTEGER AUTOINCREMENT PRIMARY KEY,
    name STRING,
    show_date DATE,
    location STRING
);

-- EXHIBITOR_SHOW table
CREATE TABLE exhibitor_show (
    exhibitor_show_id INTEGER AUTOINCREMENT PRIMARY KEY,
    exhibitor_id INTEGER REFERENCES exhibitor(exhibitor_id),
    show_id INTEGER REFERENCES show(show_id),
    showmanship_level STRING,
    costume_contest BOOLEAN,
    showmanship_only BOOLEAN,
    novice BOOLEAN,
    division STRING
);

-- CAVY table
CREATE TABLE cavy (
    cavy_id INTEGER AUTOINCREMENT PRIMARY KEY,
    tag STRING,
    breed STRING,
    sex STRING,
    variety STRING,
    age_class STRING,
    owner_exhibitor_id INTEGER REFERENCES exhibitor(exhibitor_id)
);

-- EXHIBITOR_SHOW_CAVY table
CREATE TABLE exhibitor_show_cavy (
    exhibitor_show_cavy_id INTEGER AUTOINCREMENT PRIMARY KEY,
    exhibitor_show_id INTEGER REFERENCES exhibitor_show(exhibitor_show_id),
    cavy_id INTEGER REFERENCES cavy(cavy_id)
);

-- SHOWMANSHIP_RESULT table
CREATE TABLE showmanship_result (
    showmanship_result_id INTEGER AUTOINCREMENT PRIMARY KEY,
    exhibitor_show_id INTEGER REFERENCES exhibitor_show(exhibitor_show_id),
    division STRING,
    award STRING
);

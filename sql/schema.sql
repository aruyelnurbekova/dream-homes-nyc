-- 1. Boroughs
CREATE TABLE boroughs (
    borough_id int,
    borough_name varchar(30) NOT NULL UNIQUE,
    PRIMARY KEY (borough_id)
);

-- 2. Adresses
CREATE TABLE addresses (
    address_id int,
    address_line_1 varchar(250) NOT NULL,
    address_line_2 varchar(150),
    city varchar(100),
    state_code varchar(2),
    zip_code varchar(5),
    borough_id int,
    PRIMARY KEY (address_id),
    FOREIGN KEY (borough_id) REFERENCES boroughs (borough_id)
);

-- 3. Brokerages
CREATE TABLE brokerages (
    brokerage_id int,
    brokerage_name varchar(250) NOT NULL,
    PRIMARY KEY (brokerage_id)
);

-- 4. Offices
CREATE TABLE offices (
    office_id int,
    brokerage_id int NOT NULL,
    address_id int NOT NULL,
    PRIMARY KEY (office_id),
    UNIQUE (brokerage_id, address_id),
    FOREIGN KEY (brokerage_id) REFERENCES brokerages (brokerage_id),
    FOREIGN KEY (address_id) REFERENCES addresses (address_id)
);

-- 5. Agents
CREATE TABLE agents (
    agent_id int,
    agent_name varchar(200) NOT NULL,
    PRIMARY KEY (agent_id)
);

-- 6. Licenses Types
CREATE TABLE license_types (
    license_type_id int,
    license_type_name varchar(100) NOT NULL UNIQUE,
    license_group varchar(20) NOT NULL,
    PRIMARY KEY (license_type_id),
    CHECK (license_group IN ('salesperson', 'broker', 'business', 'office'))
);

-- 7. Licenses
CREATE TABLE licenses (
    license_number varchar(30),
    license_type_id int NOT NULL,
    agent_id int,
    holder_name varchar(200),
    expiration_date date,
    PRIMARY KEY (license_number),
    FOREIGN KEY (license_type_id) REFERENCES license_types (license_type_id),
    FOREIGN KEY (agent_id) REFERENCES agents (agent_id)
);

-- 8. License Offices
CREATE TABLE license_offices (
    license_number varchar(30),
    office_id int,
    PRIMARY KEY (license_number, office_id),
    FOREIGN KEY (license_number) REFERENCES licenses (license_number),
    FOREIGN KEY (office_id) REFERENCES offices (office_id)
);

-- 9. Property type
CREATE TABLE property_types (
    property_type_id int,
    property_type_name varchar(50) NOT NULL UNIQUE,
    PRIMARY KEY (property_type_id)
);

-- 10. Properties
CREATE TABLE properties (
    property_id int,
    address_id int NOT NULL,
    property_type_id int,
    bedrooms int,
    bathrooms numeric(6,2),
    square_feet numeric(12,2),
    latitude numeric(10,7),
    longitude numeric(10,7),
    PRIMARY KEY (property_id),
    FOREIGN KEY (address_id) REFERENCES addresses (address_id),
    FOREIGN KEY (property_type_id) REFERENCES property_types (property_type_id),
    CHECK (square_feet > 0),
    CHECK (latitude BETWEEN -90 AND 90),
    CHECK (longitude BETWEEN -180 AND 180)
);

-- 11. Listings
CREATE TABLE listings (
    listing_id int,
    property_id int NOT NULL,
    brokerage_id int,
    listing_type varchar(10) NOT NULL,
    listing_status varchar(20),
    price         numeric(14,2) NOT NULL,
    listing_date date,
    end_date date,
    broker_title varchar(250),
    PRIMARY KEY (listing_id),
    FOREIGN KEY (property_id) REFERENCES properties (property_id),
    FOREIGN KEY (brokerage_id) REFERENCES brokerages (brokerage_id),
    CHECK (listing_type IN ('sale', 'rental')),
    CHECK (end_date >= listing_date)
);

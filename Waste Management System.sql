CREATE TABLE waste_bins (
    bin_id SERIAL PRIMARY KEY,
    bin_code TEXT NOT NULL UNIQUE,
    location TEXT NOT NULL,
    bin_type TEXT NOT NULL,
    capacity_kg NUMERIC(8,2) NOT NULL,
    install_date DATE NOT NULL,
    zone TEXT NOT NULL,
    is_active BOOLEAN NOT NULL
);

CREATE TABLE waste_collections (
    collection_id SERIAL PRIMARY KEY,
    collection_code TEXT NOT NULL UNIQUE,
    bin_id INT NOT NULL REFERENCES waste_bins(bin_id),
    collection_date DATE NOT NULL,
    weight_kg NUMERIC(8,2) NOT NULL,
    waste_quality TEXT NOT NULL,
    driver_name TEXT NOT NULL,
    status TEXT NOT NULL
);

CREATE OR REPLACE FUNCTION validate_bin(
    p_bin_code TEXT,
    p_capacity NUMERIC,
    p_type TEXT,
    p_zone TEXT,
    p_location TEXT,
    p_install DATE
)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_bin_code IS NULL OR length(p_bin_code) < 4 THEN RETURN 'Invalid bin_code'; END IF;
    IF p_capacity <= 0 THEN RETURN 'Invalid capacity'; END IF;
    IF p_type NOT IN ('Organic','Plastic','Metal','E-waste') THEN RETURN 'Invalid type'; END IF;
    IF p_zone NOT LIKE 'Zone %' THEN RETURN 'Invalid zone'; END IF;
    IF p_location IS NULL THEN RETURN 'Invalid location'; END IF;
    IF p_install > current_date THEN RETURN 'Invalid install date'; END IF;

    RETURN 'OK';
END;
$$;

CREATE OR REPLACE FUNCTION validate_collection(
    p_code TEXT,
    p_weight NUMERIC,
    p_quality TEXT,
    p_driver TEXT,
    p_status TEXT
)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_code IS NULL OR length(p_code) < 4 THEN RETURN 'Invalid collection_code'; END IF;
    IF p_weight <= 0 THEN RETURN 'Invalid weight'; END IF;
    IF p_quality NOT IN ('Good','Mixed','Hazardous') THEN RETURN 'Invalid quality'; END IF;
    IF array_length(regexp_split_to_array(p_driver,' '),1) < 2 THEN RETURN 'Invalid driver name'; END IF;
    IF p_status NOT IN ('Completed','Pending','Rejected') THEN RETURN 'Invalid status'; END IF;

    RETURN 'OK';
END;
$$;

CREATE OR REPLACE FUNCTION total_waste_by_zone()
RETURNS TABLE(zone TEXT, total_weight NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT b.zone, SUM(c.weight_kg)
    FROM waste_bins b
    JOIN waste_collections c ON c.bin_id = b.bin_id
    GROUP BY b.zone;
END;
$$;

INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN001', 'Location 1', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN002', 'Location 2', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN003', 'Location 3', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN004', 'Location 4', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN005', 'Location 5', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN006', 'Location 6', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN007', 'Location 7', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN008', 'Location 8', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN009', 'Location 9', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN010', 'Location 10', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN011', 'Location 11', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN012', 'Location 12', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN013', 'Location 13', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN014', 'Location 14', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN015', 'Location 15', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN016', 'Location 16', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN017', 'Location 17', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN018', 'Location 18', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN019', 'Location 19', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN020', 'Location 20', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN021', 'Location 21', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN022', 'Location 22', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN023', 'Location 23', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN024', 'Location 24', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN025', 'Location 25', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN026', 'Location 26', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN027', 'Location 27', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN028', 'Location 28', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN029', 'Location 29', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN030', 'Location 30', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN031', 'Location 31', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN032', 'Location 32', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN033', 'Location 33', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN034', 'Location 34', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN035', 'Location 35', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN036', 'Location 36', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN037', 'Location 37', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN038', 'Location 38', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN039', 'Location 39', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN040', 'Location 40', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN041', 'Location 41', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN042', 'Location 42', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN043', 'Location 43', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN044', 'Location 44', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN045', 'Location 45', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN046', 'Location 46', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN047', 'Location 47', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN048', 'Location 48', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN049', 'Location 49', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);
INSERT INTO waste_bins(bin_code, location, bin_type, capacity_kg, install_date, zone, is_active) VALUES ('BIN050', 'Location 50', 'Organic', 100, '2023-01-01', 'Zone A', TRUE);

select * from waste_bins;

INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL001', 1, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL002', 2, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL003', 3, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL004', 4, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL005', 5, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL006', 6, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL007', 7, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL008', 8, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL009', 9, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL010', 10, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL011', 11, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL012', 12, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL013', 13, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL014', 14, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL015', 15, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL016', 16, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL017', 17, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL018', 18, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL019', 19, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL020', 20, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL021', 21, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL022', 22, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL023', 23, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL024', 24, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL025', 25, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL026', 26, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL027', 27, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL028', 28, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL029', 29, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL030', 30, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL031', 31, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL032', 32, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL033', 33, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL034', 34, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL035', 35, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL036', 36, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL037', 37, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL038', 38, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL039', 39, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL040', 40, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL041', 41, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL042', 42, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL043', 43, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL044', 44, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL045', 45, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL046', 46, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL047', 47, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL048', 48, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL049', 49, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');
INSERT INTO waste_collections(collection_code, bin_id, collection_date, weight_kg, waste_quality, driver_name, status) VALUES ('COL050', 50, '2024-01-01', 10, 'Good', 'Driver Name', 'Completed');

select * from waste_collections;

SELECT validate_bin('BIN999', 100, 'Organic', 'Zone A', 'Sector 1', '2022-01-01');

SELECT validate_collection('COL999', 10, 'Good', 'John Doe', 'Completed');

SELECT validate_bin(NULL, 100, 'Organic', 'Zone A', 'Sector 1', '2022-01-01'); 

SELECT validate_collection('C1', -5, 'BadQuality', 'A', 'Unknown');

SELECT validate_bin('BIN001', 0, 'Metal', 'Z', NULL, '2030-01-01');

SELECT validate_collection('COL005', 0, 'Mixed', 'OneWord', 'Rejected');



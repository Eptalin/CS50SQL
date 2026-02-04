
-- *** The Lost Letter ***
    -- Get package information
    SELECT * FROM packages
    WHERE from_address_id = (
        SELECT id FROM addresses WHERE address LIKE "900 Somerville Avenue"
    )
    AND to_address_id =(
        SELECT id FROM addresses WHERE address LIKE "2 Finnegan Street%"
    );
    -- No results. Repeated using only the from address as the client stated spelling is hard.
    -- They sent a congratulatory letter, so I can get the contents and to_address_id from this result.
    -- package_id = 384 | from_address_id = 432 | to_address_id = 854
    SELECT address FROM addresses WHERE id = 854;
    -- 2 Finnigan Street, not "Finnegan"
    -- Find where the package is by checking the package id in the scans table.
    SELECT * FROM addresses WHERE id = (
        SELECT address_id FROM scans WHERE package_id = 384 AND action LIKE "Drop"
    );
    -- The package arrived correctly.

-- *** The Devious Delivery ***
    -- Search for the delivery addresses of packages with no from address
    SELECT address, type FROM addresses
    WHERE addresses.id = (
        SELECT address_id FROM scans
        WHERE package_id = (
            SELECT id FROM packages WHERE from_address_id IS NULL
        )
        AND action LIKE "Drop"
    );
    -- Only 1 result. Police recovered the duck!
    SELECT * FROM packages WHERE from_address_id IS NULL;

-- *** The Forgotten Gift ***
    -- Find the package id
    SELECT * FROM packages
    WHERE from_address_id = (
        SELECT id FROM addresses WHERE address LIKE "109 Tileston Street"
    )
    AND to_address_id = (
        SELECT id FROM addresses WHERE address LIKE "728 Maple Place"
    );
    -- Grandpa sent flowers. Package id 9523
    -- Check delivery status in the scans table joined with the driver names from the drivers table.
    SELECT scans.id, drivers.name AS 'Driver', package_id, address_id, action, timestamp FROM scans
    JOIN drivers ON scans.driver_id = drivers.id
    WHERE package_id = 9523;
    -- The package is currently with the driver, Mikel.

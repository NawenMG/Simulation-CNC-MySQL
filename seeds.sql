USE factory_cnc;
INSERT INTO plants (name, address, geo)
VALUES (
        'Plant Milano Centro (Duomo)',
        'P.za del Duomo, Milano',
        ST_SRID(POINT(9.1900, 45.4642), 4326)
    ),
    (
        'Plant Milano Bovisa',
        'Via Durando 10, Milano',
        ST_SRID(POINT(9.1570, 45.5050), 4326)
    ),
    (
        'Plant Milano Lambrate',
        'Via Rombon 50, Milano',
        ST_SRID(POINT(9.2400, 45.4850), 4326)
    ),
    (
        'Plant Milano Ripamonti',
        'Via Ripamonti 230, Milano',
        ST_SRID(POINT(9.2050, 45.4300), 4326)
    ),
    (
        'Plant Sesto San Giovanni',
        'V.le Italia 100, Sesto SG (MI)',
        ST_SRID(POINT(9.2330, 45.5400), 4326)
    ),
    (
        'Plant Monza Est',
        'V.le Sicilia 120, Monza (MB)',
        ST_SRID(POINT(9.2720, 45.5780), 4326)
    ),
    (
        'Plant Rho Fiera',
        'Via Achille Ratti 6, Rho (MI)',
        ST_SRID(POINT(9.0450, 45.5230), 4326)
    ),
    (
        'Plant Assago',
        'Strada 4, Assago (MI)',
        ST_SRID(POINT(9.1470, 45.4030), 4326)
    ),
    (
        'Plant Segrate',
        'Via Cassanese 200, Segrate (MI)',
        ST_SRID(POINT(9.2980, 45.5010), 4326)
    ),
    (
        'Plant Cinisello Balsamo',
        'Viale Brianza 2, Cinisello (MI)',
        ST_SRID(POINT(9.2140, 45.5570), 4326)
    ),
    (
        'Plant Paderno Dugnano',
        'Via Re Resegone 15, Paderno (MI)',
        ST_SRID(POINT(9.1660, 45.5670), 4326)
    ),
    (
        'Plant Rozzano',
        'Via Pavese 12, Rozzano (MI)',
        ST_SRID(POINT(9.1580, 45.3840), 4326)
    ),
    (
        'Plant Lainate',
        'Via Manzoni 20, Lainate (MI)',
        ST_SRID(POINT(9.0000, 45.5830), 4326)
    ),
    (
        'Plant Arese',
        'V.le Luraghi 1, Arese (MI)',
        ST_SRID(POINT(9.1040, 45.5760), 4326)
    ),
    (
        'Plant Pioltello',
        'Via Milano 90, Pioltello (MI)',
        ST_SRID(POINT(9.3290, 45.4900), 4326)
    ),
    (
        'Plant Corsico',
        'Via Galilei 8, Corsico (MI)',
        ST_SRID(POINT(9.1100, 45.4390), 4326)
    ),
    (
        'Plant Pero',
        'Via Sempione 100, Pero (MI)',
        ST_SRID(POINT(9.1160, 45.5110), 4326)
    ),
    (
        'Plant Cologno Monzese',
        'Via Milano 1, Cologno Monzese (MI)',
        ST_SRID(POINT(9.2770, 45.5320), 4326)
    ),
    (
        'Plant Bresso',
        'Via XX Settembre 5, Bresso (MI)',
        ST_SRID(POINT(9.1830, 45.5420), 4326)
    ),
    (
        'Plant Cormano',
        'Via Europa 12, Cormano (MI)',
        ST_SRID(POINT(9.1650, 45.5460), 4326)
    ),
    (
        'Plant Buccinasco',
        'Via Emilia 20, Buccinasco (MI)',
        ST_SRID(POINT(9.1150, 45.4140), 4326)
    ),
    (
        'Plant San Donato Milanese',
        'Via Parri 8, San Donato (MI)',
        ST_SRID(POINT(9.2690, 45.4100), 4326)
    ),
    (
        'Plant San Giuliano Milanese',
        'Via Tolstoj 3, San Giuliano (MI)',
        ST_SRID(POINT(9.2640, 45.3940), 4326)
    ),
    (
        'Plant Cernusco sul Naviglio',
        'Via Torino 15, Cernusco (MI)',
        ST_SRID(POINT(9.3340, 45.5230), 4326)
    ),
    (
        'Plant Settimo Milanese',
        'Via Grandi 4, Settimo Milanese (MI)',
        ST_SRID(POINT(9.0860, 45.4780), 4326)
    ),
    (
        'Plant Trezzano sul Naviglio',
        'Via Leonardo 7, Trezzano (MI)',
        ST_SRID(POINT(9.0650, 45.4160), 4326)
    ),
    (
        'Plant Pavia',
        'V.le Industria 30, Pavia',
        ST_SRID(POINT(9.1520, 45.1900), 4326)
    ),
    (
        'Plant Como',
        'Via Napoleona 20, Como',
        ST_SRID(POINT(9.0910, 45.8090), 4326)
    ),
    (
        'Plant Bergamo',
        'Via Autostrada 58, Bergamo',
        ST_SRID(POINT(9.6730, 45.6980), 4326)
    ),
    (
        'Plant Novara',
        'Corso Milano 200, Novara',
        ST_SRID(POINT(8.6200, 45.4450), 4326)
    );
INSERT INTO machine_types (machine_type_id, name, axis, capability)
VALUES (
        1,
        'Centro di Lavoro 3 Assi VMC-800',
        3,
        JSON_OBJECT(
            'max_rpm',
            12000,
            'max_feed_mm_min',
            15000,
            'materials',
            JSON_ARRAY('steel', 'aluminum')
        )
    ),
    (
        2,
        'Centro di Lavoro 5 Assi UMC-750',
        5,
        JSON_OBJECT(
            'max_rpm',
            22000,
            'max_feed_mm_min',
            25000,
            'materials',
            JSON_ARRAY('aluminum', 'steel', 'titanium')
        )
    ),
    (
        3,
        'Tornio CNC 2 Assi LT-200',
        3,
        JSON_OBJECT(
            'max_rpm',
            3500,
            'max_feed_mm_min',
            5000,
            'materials',
            JSON_ARRAY('steel', 'cast_iron')
        )
    ),
    (
        4,
        'Centro 5A ad Alta Velocità HV-5A',
        5,
        JSON_OBJECT(
            'max_rpm',
            30000,
            'max_feed_mm_min',
            40000,
            'materials',
            JSON_ARRAY('aluminum', 'plastic')
        )
    ),
    (
        5,
        'Centro 4 Assi HMC-500',
        4,
        JSON_OBJECT(
            'max_rpm',
            18000,
            'max_feed_mm_min',
            20000,
            'materials',
            JSON_ARRAY('steel', 'inox', 'cast_iron')
        )
    );
INSERT INTO machines (
        machine_id,
        serial_no,
        machine_type_id,
        vendor,
        model,
        commissioning_date,
        status,
        plant_id,
        attributes
    )
VALUES (
        1,
        'SN-DMG-DMU-001',
        2,
        'DMG',
        'DMU-50',
        '2018-05-10',
        'running',
        1,
        '{"shift":"A","cnc_version":"NGC"}'
    ),
    (
        2,
        'SN-DMG-DMU-002',
        2,
        'DMG',
        'DMU-75',
        '2019-07-22',
        'maintenance',
        1,
        '{"shift":"B","cnc_version":"NGC"}'
    ),
    (
        3,
        'SN-HAAS-VMC-003',
        1,
        'Haas',
        'VF-2',
        '2020-01-15',
        'idle',
        1,
        '{"shift":"C"}'
    ),
    (
        4,
        'SN-OKUMA-LT-004',
        3,
        'Okuma',
        'LT-2000',
        '2017-09-12',
        'down',
        2,
        '{"retrofit":true}'
    ),
    (
        5,
        'SN-MAZAK-HMC-005',
        5,
        'Mazak',
        'HMC-500',
        '2021-11-03',
        'setup',
        2,
        '{"program":"PR55"}'
    ),
    (
        6,
        'SN-DMG-DMU-006',
        2,
        'DMG',
        'DMU-125',
        '2022-03-25',
        'running',
        2,
        '{"shift":"A"}'
    ),
    (
        7,
        'SN-FANUC-ROBODRILL-007',
        1,
        'Fanuc',
        'Robodrill α-D21MiB5',
        '2019-04-18',
        'idle',
        2,
        '{"high_precision":true}'
    ),
    (
        8,
        'SN-DMG-DMU-008',
        4,
        'DMG',
        'DMU-340',
        '2021-06-30',
        'maintenance',
        3,
        '{"spindle":"HSK-A63"}'
    ),
    (
        9,
        'SN-MORI-NLX-009',
        3,
        'Mori Seiki',
        'NLX-2500',
        '2016-08-20',
        'down',
        3,
        '{"bar_feeder":true}'
    ),
    (
        10,
        'SN-HAAS-UMC-010',
        2,
        'Haas',
        'UMC-750',
        '2020-12-01',
        'running',
        3,
        '{"automation":"pallet_changer"}'
    );
INSERT INTO materials (name, category, density_kg_m3, hardness_vickers)
VALUES ('Tungsteno (W)', 'metal', 19300.00, 350),
    ('Osmio (Os)', 'metal', 22590.00, 400),
    ('Oro (Au)', 'metal', 19300.00, 25),
    ('Platino (Pt)', 'metal', 21450.00, 40),
    ('Rame (Cu)', 'metal', 8960.00, 110),
    ('Ottone (Brass)', 'metal', 8500.00, 150),
    ('Bronzo (Bronze)', 'metal', 8800.00, 180),
    ('Acciaio Inox', 'metal', 8000.00, 190),
    ('Acciaio al Carbonio', 'metal', 7850.00, 200),
    ('Ghisa (Cast Iron)', 'metal', 7200.00, 220),
    ('Alluminio (Al)', 'metal', 2700.00, 30),
    ('Titanio (Ti)', 'metal', 4500.00, 200),
    ('Inconel 718', 'metal', 8400.00, 250),
    ('ABS', 'plastic', 1050.00, NULL),
    ('Nylon (PA6)', 'plastic', 1150.00, NULL),
    ('POM (Delrin)', 'plastic', 1420.00, NULL),
    ('PTFE', 'plastic', 2200.00, NULL),
    ('Policarbonato (PC)', 'plastic', 1200.00, NULL),
    ('Quercia (Oak)', 'wood', 750.00, NULL),
    ('Pino (Pine)', 'wood', 500.00, NULL),
    ('Faggio (Beech)', 'wood', 720.00, NULL),
    ('Granito', 'stone', 2700.00, NULL),
    ('Marmo', 'stone', 2700.00, NULL),
    ('Basalto', 'stone', 3000.00, NULL),
    ('Schiuma PU (rigida)', 'foam', 60.00, NULL),
    ('EPS (polistirene espanso)', 'foam', 30.00, NULL),
    ('Gesso da costruzione', 'plaster', 850.00, NULL),
    ('Gesso dentale', 'plaster', 1100.00, NULL),
    (
        'CFRP (fibra di carbonio)',
        'composite',
        1600.00,
        NULL
    ),
    (
        'GFRP (fibra di vetro)',
        'composite',
        1900.00,
        NULL
    ),
    (
        'Ceramica Allumina (Al2O3)',
        'other',
        3900.00,
        1200
    );
INSERT INTO parts_catalog (
        code,
        description,
        material_id,
        drawing,
        dimensions_mm,
        tolerance_um,
        surface_finish_ra_um
    )
VALUES (
        'PC-0001',
        'Supporto alluminio fresato per staffa sensore',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Alluminio (Al)'
        ),
        '{"drawing_no":"DRW-0001","rev":"A","format":"A3"}',
        '{"x":120,"y":60,"z":15,"holes":4}',
        30,
        1.200
    ),
    (
        'PC-0002',
        'Supporto in alluminio fresato con cave T',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Alluminio (Al)'
        ),
        '{"drawing_no":"DRW-0002","rev":"B","format":"A4"}',
        '{"x":150,"y":80,"z":20,"slots":2}',
        40,
        1.000
    ),
    (
        'PC-0003',
        'Supporto alluminio fresato per guida lineare',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Alluminio (Al)'
        ),
        '{"drawing_no":"DRW-0003","rev":"A","format":"A3"}',
        '{"x":180,"y":70,"z":18,"holes":6}',
        25,
        0.800
    ),
    (
        'PC-0004',
        'Piastra supporto alluminio fresata con lamature',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Alluminio (Al)'
        ),
        '{"drawing_no":"DRW-0004","rev":"C","format":"A3"}',
        '{"x":200,"y":100,"z":20,"countersinks":8}',
        50,
        1.600
    ),
    (
        'PC-0005',
        'Braccio supporto in alluminio fresato, alleggerito',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Alluminio (Al)'
        ),
        '{"drawing_no":"DRW-0005","rev":"A","format":"A2"}',
        '{"x":220,"y":40,"z":16,"pockets":3}',
        35,
        1.200
    ),
    (
        'PC-0006',
        'Supporto alluminio fresato per encoder',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Alluminio (Al)'
        ),
        '{"drawing_no":"DRW-0006","rev":"A","format":"A4"}',
        '{"x":90,"y":50,"z":12,"holes":3}',
        30,
        0.800
    ),
    (
        'PC-0007',
        'Flangia motore in acciaio inox',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Acciaio Inox'
        ),
        '{"drawing_no":"DRW-0101","rev":"A","format":"A3"}',
        '{"x":140,"y":140,"z":12,"bolt_circle":110,"holes":8}',
        25,
        0.800
    ),
    (
        'PC-0008',
        'Albero scanalato in acciaio al carbonio',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Acciaio al Carbonio'
        ),
        '{"drawing_no":"DRW-0102","rev":"B","format":"A2"}',
        '{"diameter":30,"length":420,"keyway":8}',
        20,
        0.400
    ),
    (
        'PC-0009',
        'Boccola guida in bronzo',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Bronzo (Bronze)'
        ),
        '{"drawing_no":"DRW-0103","rev":"A","format":"A4"}',
        '{"od":40,"id":20,"length":35}',
        40,
        1.600
    ),
    (
        'PC-0010',
        'Raccordo filettato in ottone',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Ottone (Brass)'
        ),
        '{"drawing_no":"DRW-0104","rev":"A","format":"A4"}',
        '{"thread":"G1/2","hex":24,"length":28}',
        50,
        1.600
    ),
    (
        'PC-0011',
        'Distanziatore in titanio',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Titanio (Ti)'
        ),
        '{"drawing_no":"DRW-0105","rev":"A","format":"A5"}',
        '{"od":18,"id":8,"length":20}',
        15,
        0.800
    ),
    (
        'PC-0012',
        'Staffa portacavo in acciaio inox',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Acciaio Inox'
        ),
        '{"drawing_no":"DRW-0106","rev":"C","format":"A4"}',
        '{"x":110,"y":30,"z":3,"bends":2}',
        60,
        3.200
    ),
    (
        'PC-0013',
        'Piastra base in ghisa',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Ghisa (Cast Iron)'
        ),
        '{"drawing_no":"DRW-0107","rev":"B","format":"A3"}',
        '{"x":260,"y":180,"z":30}',
        80,
        6.300
    ),
    (
        'PC-0014',
        'Slitta lineare in alluminio anodizzato',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Alluminio (Al)'
        ),
        '{"drawing_no":"DRW-0108","rev":"A","format":"A3"}',
        '{"x":300,"y":60,"z":20,"pockets":4}',
        40,
        1.200
    ),
    (
        'PC-0015',
        'Coperchio protezione in ABS',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'ABS'
        ),
        '{"drawing_no":"DRW-0109","rev":"A","format":"A4"}',
        '{"x":180,"y":140,"z":2.5,"ribs":3}',
        100,
        12.500
    ),
    (
        'PC-0016',
        'Ingranaggio modulare in POM (Delrin)',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'POM (Delrin)'
        ),
        '{"drawing_no":"DRW-0110","rev":"B","format":"A4"}',
        '{"module":1.5,"teeth":40,"face_width":18}',
        40,
        3.200
    ),
    (
        'PC-0017',
        'Anello guida in PTFE',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'PTFE'
        ),
        '{"drawing_no":"DRW-0111","rev":"A","format":"A5"}',
        '{"od":50,"id":46,"length":10}',
        150,
        6.300
    ),
    (
        'PC-0018',
        'Carter trasmissione in policarbonato',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Policarbonato (PC)'
        ),
        '{"drawing_no":"DRW-0112","rev":"A","format":"A3"}',
        '{"x":240,"y":160,"z":3}',
        120,
        6.300
    ),
    (
        'PC-0019',
        'Piastra adattatrice in Inconel 718',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Inconel 718'
        ),
        '{"drawing_no":"DRW-0113","rev":"A","format":"A3"}',
        '{"x":160,"y":120,"z":12,"holes":6}',
        20,
        0.800
    ),
    (
        'PC-0020',
        'Staffa sensore in CFRP (fibra di carbonio)',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'CFRP (fibra di carbonio)'
        ),
        '{"drawing_no":"DRW-0114","rev":"A","format":"A4"}',
        '{"x":130,"y":40,"z":4,"layers":"[0/90/0]"}',
        80,
        3.200
    ),
    (
        'PC-0021',
        'Piastra rinforzo in GFRP (fibra di vetro)',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'GFRP (fibra di vetro)'
        ),
        '{"drawing_no":"DRW-0115","rev":"B","format":"A4"}',
        '{"x":200,"y":100,"z":5,"layers":"[0/45/90]"}',
        80,
        3.200
    ),
    (
        'PC-0022',
        'Dima foratura in acciaio al carbonio',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Acciaio al Carbonio'
        ),
        '{"drawing_no":"DRW-0116","rev":"A","format":"A4"}',
        '{"x":160,"y":60,"z":10,"hole_pattern":"4x Ø6"}',
        25,
        0.800
    ),
    (
        'PC-0023',
        'Supporto guida cinghia in alluminio fresato',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Alluminio (Al)'
        ),
        '{"drawing_no":"DRW-0117","rev":"A","format":"A3"}',
        '{"x":190,"y":55,"z":14,"pockets":2}',
        35,
        1.200
    ),
    (
        'PC-0024',
        'Spessore regolazione in rame',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Rame (Cu)'
        ),
        '{"drawing_no":"DRW-0118","rev":"A","format":"A5"}',
        '{"x":60,"y":30,"z":1.5}',
        30,
        0.800
    ),
    (
        'PC-0025',
        'Perno registrazione in acciaio inox',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Acciaio Inox'
        ),
        '{"drawing_no":"DRW-0119","rev":"A","format":"A5"}',
        '{"diameter":12,"length":65,"chamfer":1}',
        15,
        0.400
    ),
    (
        'PC-0026',
        'Collettore fluido in ottone',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Ottone (Brass)'
        ),
        '{"drawing_no":"DRW-0120","rev":"B","format":"A4"}',
        '{"x":100,"y":40,"z":20,"ports":4}',
        60,
        1.600
    ),
    (
        'PC-0027',
        'Porta-utensile in acciaio al carbonio',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Acciaio al Carbonio'
        ),
        '{"drawing_no":"DRW-0121","rev":"A","format":"A3"}',
        '{"taper":"BT40","length":90}',
        10,
        0.400
    ),
    (
        'PC-0028',
        'Slitta di posizionamento in alluminio',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Alluminio (Al)'
        ),
        '{"drawing_no":"DRW-0122","rev":"C","format":"A3"}',
        '{"x":220,"y":70,"z":18,"slots":2}',
        40,
        1.200
    ),
    (
        'PC-0029',
        'Piastra base in plastica POM',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'POM (Delrin)'
        ),
        '{"drawing_no":"DRW-0123","rev":"A","format":"A4"}',
        '{"x":160,"y":110,"z":8}',
        80,
        3.200
    ),
    (
        'PC-0030',
        'Supporto alluminio fresato per quadro elettrico',
        (
            SELECT material_id
            FROM materials
            WHERE name = 'Alluminio (Al)'
        ),
        '{"drawing_no":"DRW-0124","rev":"A","format":"A3"}',
        '{"x":210,"y":140,"z":6,"bends":2}',
        50,
        1.600
    );
INSERT INTO customers (
        name,
        vat_number,
        billing_address,
        shipping_address,
        contact_email,
        contact_phone,
        created_at
    )
VALUES (
        'AeroTech Solutions',
        'VAT10001',
        'Via Roma 12, Milano',
        'Via Roma 12, Milano',
        'info@aerotech.it',
        '+39 0212345678',
        NOW() - INTERVAL 1 DAY
    ),
    (
        'Global Parts Srl',
        'VAT10002',
        'Corso Italia 45, Torino',
        'Corso Italia 47, Torino',
        'sales@globalparts.com',
        '+39 0119876543',
        NOW() - INTERVAL 2 DAY
    ),
    (
        'Meccanica Verdi',
        'VAT10003',
        'Via Milano 88, Bergamo',
        'Via Milano 90, Bergamo',
        NULL,
        '+39 035112233',
        NOW() - INTERVAL 3 DAY
    ),
    (
        'Precisione CNC Spa',
        'VAT10004',
        'Via Dante 14, Bologna',
        'Via Dante 16, Bologna',
        'contact@precisionecncs.it',
        '+39 051224466',
        NOW() - INTERVAL 5 DAY
    ),
    (
        'Aero Parts Italia',
        'VAT10005',
        'Via Garibaldi 7, Genova',
        'Via Garibaldi 7, Genova',
        'support@aeroparts.it',
        '+39 010445566',
        NOW() - INTERVAL 7 DAY
    ),
    (
        'MetalWorks Europe',
        'VAT10006',
        'Viale Europa 3, Milano',
        'Viale Europa 3, Milano',
        'info@metalworks.eu',
        '+39 022334455',
        NOW() - INTERVAL 8 DAY
    ),
    (
        'Officine Rossi',
        'VAT10007',
        'Via Piave 33, Verona',
        'Via Piave 35, Verona',
        '',
        '+39 045778899',
        NOW() - INTERVAL 9 DAY
    ),
    (
        'Fresatura Rapida',
        'VAT10008',
        'Via Marconi 10, Firenze',
        'Via Marconi 11, Firenze',
        'amministrazione@fresaturarapida.it',
        '+39 055665544',
        NOW() - INTERVAL 10 DAY
    ),
    (
        'Aero Industrial Components',
        'VAT10009',
        'Via Mazzini 20, Napoli',
        'Via Mazzini 21, Napoli',
        'sales@aeroindustrial.com',
        '+39 081778899',
        NOW() - INTERVAL 12 DAY
    ),
    (
        'Techno Parts Group',
        'VAT10010',
        'Corso Venezia 5, Milano',
        'Corso Venezia 6, Milano',
        'info@technoparts.it',
        '+39 022998877',
        NOW() - INTERVAL 13 DAY
    ),
    (
        'Macchine Utensili SRL',
        'VAT10011',
        'Via Manzoni 40, Monza',
        'Via Manzoni 40, Monza',
        NULL,
        '+39 039667788',
        NOW() - INTERVAL 15 DAY
    ),
    (
        'AeroMeccanica Spa',
        'VAT10012',
        'Via Torino 99, Torino',
        'Via Torino 100, Torino',
        'info@aeromeccanica.com',
        '+39 011667788',
        NOW() - INTERVAL 16 DAY
    ),
    (
        'Industrial Parts Provider',
        'VAT10013',
        'Via Roma 250, Bari',
        'Via Roma 250, Bari',
        'support@indparts.com',
        '+39 080445566',
        NOW() - INTERVAL 17 DAY
    ),
    (
        'Servizi CNC Padova',
        'VAT10014',
        'Via Chiesa 55, Padova',
        'Via Chiesa 55, Padova',
        'padova@servizicnc.it',
        '+39 049667788',
        NOW() - INTERVAL 18 DAY
    ),
    (
        'Aero Systems Europe',
        'VAT10015',
        'Via Trieste 80, Udine',
        'Via Trieste 81, Udine',
        'contact@aerosystems.eu',
        '+39 0432778899',
        NOW() - INTERVAL 19 DAY
    ),
    (
        'Lavorazioni di Precisione',
        'VAT10016',
        'Via Galileo 22, Modena',
        'Via Galileo 23, Modena',
        'info@lavprecisione.it',
        '+39 059667788',
        NOW() - INTERVAL 20 DAY
    ),
    (
        'Parts & Tools Italia',
        'VAT10017',
        'Corso Umberto I 45, Lecce',
        'Corso Umberto I 46, Lecce',
        'ordini@parts-tools.it',
        '+39 083267788',
        NOW() - INTERVAL 21 DAY
    ),
    (
        'CNC Global Service',
        'VAT10018',
        'Viale Kennedy 100, Catania',
        'Viale Kennedy 101, Catania',
        NULL,
        '+39 095778899',
        NOW() - INTERVAL 22 DAY
    ),
    (
        'Aero Precision Components',
        'VAT10019',
        'Via Emilia 12, Piacenza',
        'Via Emilia 13, Piacenza',
        'sales@aeroprecision.com',
        '+39 0523778899',
        NOW() - INTERVAL 23 DAY
    ),
    (
        'Nord Parts Spa',
        'VAT10020',
        'Via Garibaldi 88, Como',
        'Via Garibaldi 89, Como',
        'info@nordparts.it',
        '+39 031778899',
        NOW() - INTERVAL 24 DAY
    ),
    (
        'Officine Bianchi',
        'VAT10021',
        'Via Dante 200, Parma',
        'Via Dante 201, Parma',
        '',
        '+39 0521778899',
        NOW() - INTERVAL 25 DAY
    ),
    (
        'Aero Engines Supply',
        'VAT10022',
        'Via Garibaldi 15, Pisa',
        'Via Garibaldi 16, Pisa',
        'engines@aerosupply.com',
        '+39 050778899',
        NOW() - INTERVAL 26 DAY
    ),
    (
        'Centro Meccanico Roma',
        'VAT10023',
        'Via Appia 70, Roma',
        'Via Appia 71, Roma',
        'info@centromeccanico.it',
        '+39 067778899',
        NOW() - INTERVAL 27 DAY
    ),
    (
        'Parts World Italia',
        'VAT10024',
        'Via Milano 55, Brescia',
        'Via Milano 55, Brescia',
        'support@partsworld.it',
        '+39 030778899',
        NOW() - INTERVAL 28 DAY
    ),
    (
        'Aero Componenti Verona',
        'VAT10025',
        'Via Mantova 33, Verona',
        'Via Mantova 34, Verona',
        'info@aerocomponenti.it',
        '+39 045778899',
        NOW() - INTERVAL 29 DAY
    ),
    (
        'Macchine CNC Sud',
        'VAT10026',
        'Via Napoli 40, Salerno',
        'Via Napoli 41, Salerno',
        'contatti@cncsud.it',
        '+39 089778899',
        NOW() - INTERVAL 30 DAY
    ),
    (
        'Parts Solutions Group',
        'VAT10027',
        'Via Garibaldi 200, Ancona',
        'Via Garibaldi 201, Ancona',
        'sales@partssolutions.eu',
        '+39 071778899',
        NOW() - INTERVAL 25 DAY
    ),
    (
        'AeroKit Italia',
        'VAT10028',
        'Via Torino 120, Novara',
        'Via Torino 121, Novara',
        NULL,
        '+39 0321778899',
        NOW() - INTERVAL 18 DAY
    ),
    (
        'Industrie Meccaniche Nord',
        'VAT10029',
        'Via XX Settembre 77, Bergamo',
        'Via XX Settembre 78, Bergamo',
        'info@indnord.it',
        '+39 035778899',
        NOW() - INTERVAL 12 DAY
    ),
    (
        'Parts & Aero Supply',
        'VAT10030',
        'Via Firenze 22, Firenze',
        'Via Firenze 22, Firenze',
        'support@partsaero.it',
        '+39 055778899',
        NOW() - INTERVAL 5 DAY
    );
INSERT INTO sales_orders (customer_id, order_date, due_date, status, notes)
VALUES (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'AeroTech Solutions'
        ),
        CURDATE() - INTERVAL 80 DAY,
        CURDATE() - INTERVAL 10 DAY,
        'planned',
        'Prototipi supporti Al'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Global Parts Srl'
        ),
        CURDATE() - INTERVAL 65 DAY,
        CURDATE() - INTERVAL 5 DAY,
        'in_progress',
        'Lotti flange'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Meccanica Verdi'
        ),
        CURDATE() - INTERVAL 40 DAY,
        CURDATE() - INTERVAL 2 DAY,
        'planned',
        'Priorità media'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Precisione CNC Spa'
        ),
        CURDATE() - INTERVAL 55 DAY,
        CURDATE() - INTERVAL 1 DAY,
        'in_progress',
        'Agg. disegno rev.B'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Aero Parts Italia'
        ),
        CURDATE() - INTERVAL 30 DAY,
        CURDATE() - INTERVAL 3 DAY,
        'planned',
        'Kit staffe'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'MetalWorks Europe'
        ),
        CURDATE() - INTERVAL 25 DAY,
        CURDATE() - INTERVAL 7 DAY,
        'in_progress',
        'Linea 3 urgenza'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Officine Rossi'
        ),
        CURDATE() - INTERVAL 45 DAY,
        CURDATE() - INTERVAL 4 DAY,
        'planned',
        'Campionatura'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Fresatura Rapida'
        ),
        CURDATE() - INTERVAL 35 DAY,
        CURDATE() - INTERVAL 6 DAY,
        'in_progress',
        'Sped. parziale ok'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Aero Industrial Components'
        ),
        CURDATE() - INTERVAL 60 DAY,
        CURDATE() - INTERVAL 8 DAY,
        'planned',
        'Tratt. termico esterno'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Techno Parts Group'
        ),
        CURDATE() - INTERVAL 20 DAY,
        CURDATE() - INTERVAL 1 DAY,
        'in_progress',
        'Packing speciale'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'AeroMeccanica Spa'
        ),
        CURDATE() - INTERVAL 28 DAY,
        CURDATE() - INTERVAL 2 DAY,
        'planned',
        'Attendere ok qualità'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Industrial Parts Provider'
        ),
        CURDATE() - INTERVAL 18 DAY,
        CURDATE() - INTERVAL 1 DAY,
        'in_progress',
        'Aggiunta variante'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Servizi CNC Padova'
        ),
        CURDATE() - INTERVAL 14 DAY,
        CURDATE() + INTERVAL 10 DAY,
        'planned',
        'Schedulazione su turno B'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Aero Systems Europe'
        ),
        CURDATE() - INTERVAL 10 DAY,
        CURDATE() + INTERVAL 7 DAY,
        'in_progress',
        'Utensili speciali'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Lavorazioni di Precisione'
        ),
        CURDATE() - INTERVAL 8 DAY,
        CURDATE() + INTERVAL 9 DAY,
        'planned',
        'Materiale a magazzino'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Parts & Tools Italia'
        ),
        CURDATE() - INTERVAL 6 DAY,
        CURDATE() + INTERVAL 12 DAY,
        'planned',
        'Richieste toll. strette'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'CNC Global Service'
        ),
        CURDATE() - INTERVAL 5 DAY,
        CURDATE() + INTERVAL 6 DAY,
        'in_progress',
        'Fase 2 di lavorazione'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Aero Precision Components'
        ),
        CURDATE() - INTERVAL 4 DAY,
        CURDATE() + INTERVAL 14 DAY,
        'planned',
        'Quantitativi elevati'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Nord Parts Spa'
        ),
        CURDATE() - INTERVAL 3 DAY,
        CURDATE() + INTERVAL 8 DAY,
        'in_progress',
        'Collaudo al 100%'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Officine Bianchi'
        ),
        CURDATE() - INTERVAL 2 DAY,
        CURDATE() + INTERVAL 15 DAY,
        'planned',
        'Ordine standard'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Aero Engines Supply'
        ),
        CURDATE() - INTERVAL 50 DAY,
        CURDATE() - INTERVAL 20 DAY,
        'completed',
        'Chiuso e fatturato'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Centro Meccanico Roma'
        ),
        CURDATE() - INTERVAL 48 DAY,
        CURDATE() - INTERVAL 18 DAY,
        'completed',
        'Consegna effettuata'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Parts World Italia'
        ),
        CURDATE() - INTERVAL 44 DAY,
        CURDATE() - INTERVAL 15 DAY,
        'canceled',
        'Annullato cliente'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Aero Componenti Verona'
        ),
        CURDATE() - INTERVAL 42 DAY,
        CURDATE() - INTERVAL 10 DAY,
        'completed',
        'Note interne'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Macchine CNC Sud'
        ),
        CURDATE() - INTERVAL 38 DAY,
        CURDATE() - INTERVAL 12 DAY,
        'canceled',
        'Fornitura pezzi alternativa'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Parts Solutions Group'
        ),
        CURDATE() - INTERVAL 32 DAY,
        CURDATE() - INTERVAL 9 DAY,
        'completed',
        'OK magazzino'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'AeroKit Italia'
        ),
        CURDATE() - INTERVAL 22 DAY,
        CURDATE() - INTERVAL 5 DAY,
        'completed',
        'Bolla n. 123'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Industrie Meccaniche Nord'
        ),
        CURDATE() - INTERVAL 16 DAY,
        CURDATE() - INTERVAL 2 DAY,
        'completed',
        'Reso approvato'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Parts & Aero Supply'
        ),
        CURDATE() - INTERVAL 12 DAY,
        CURDATE() - INTERVAL 1 DAY,
        'canceled',
        'Conferma non pervenuta'
    ),
    (
        (
            SELECT customer_id
            FROM customers
            WHERE name = 'Macchine Utensili SRL'
        ),
        CURDATE() - INTERVAL 9 DAY,
        CURDATE() + INTERVAL 1 DAY,
        'completed',
        'Ordine chiuso'
    );
INSERT INTO sales_orders (customer_id, order_date, due_date, status, notes)
VALUES (
        1,
        '2025-01-05',
        '2025-01-25',
        'planned',
        'Lotti automotive'
    ),
    (
        2,
        '2025-01-08',
        '2025-02-05',
        'in_progress',
        'Serie media, acciaio'
    ),
    (
        3,
        '2025-01-10',
        '2025-02-10',
        'planned',
        'Prototipi plastica'
    ),
    (
        4,
        '2025-01-12',
        '2025-02-12',
        'planned',
        'Arredo legno'
    ),
    (
        5,
        '2025-01-14',
        '2025-02-20',
        'planned',
        'Pietra decorativa'
    ),
    (
        6,
        '2025-01-16',
        '2025-02-18',
        'in_progress',
        'Aero, tolleranze strette'
    ),
    (
        7,
        '2025-01-18',
        '2025-02-15',
        'planned',
        'Moto componenti'
    ),
    (
        8,
        '2025-01-20',
        '2025-02-28',
        'planned',
        'Automotive serie'
    ),
    (
        9,
        '2025-01-22',
        '2025-02-25',
        'planned',
        'Marine staffe'
    ),
    (
        10,
        '2025-01-24',
        '2025-02-28',
        'planned',
        'Utensileria prototipi'
    ),
    (
        11,
        '2025-01-26',
        '2025-02-18',
        'planned',
        'Plastica riciclata'
    ),
    (
        12,
        '2025-01-28',
        '2025-03-01',
        'planned',
        'Aero staffe'
    ),
    (
        13,
        '2025-01-30',
        '2025-02-27',
        'planned',
        'Medicale supporti'
    ),
    (
        14,
        '2025-02-01',
        '2025-03-05',
        'planned',
        'Agricoltura snodi'
    ),
    (
        15,
        '2025-02-03',
        '2025-03-03',
        'planned',
        'Ferrovia staffe'
    ),
    (
        16,
        '2025-02-05',
        '2025-03-10',
        'planned',
        'Navale flange'
    ),
    (
        17,
        '2025-02-07',
        '2025-03-12',
        'planned',
        'Elicotteri bussole'
    ),
    (
        18,
        '2025-02-09',
        '2025-03-08',
        'planned',
        'Turbine palette'
    ),
    (
        19,
        '2025-02-11',
        '2025-03-09',
        'planned',
        'Foodpackroller'
    ),
    (
        20,
        '2025-02-13',
        '2025-03-15',
        'planned',
        'Homecare casse'
    ),
    (
        21,
        '2025-02-15',
        '2025-03-20',
        'planned',
        'HVAC staffe'
    ),
    (
        22,
        '2025-02-17',
        '2025-03-22',
        'planned',
        'Fotovoltaico staffe'
    ),
    (
        23,
        '2025-02-19',
        '2025-03-25',
        'planned',
        'Bike pignoni'
    ),
    (
        24,
        '2025-02-21',
        '2025-03-26',
        'planned',
        'Lift slitte'
    ),
    (
        25,
        '2025-02-23',
        '2025-03-28',
        'planned',
        'Difesa gusci'
    ),
    (
        26,
        '2025-02-25',
        '2025-03-30',
        'planned',
        'Pompe giranti'
    ),
    (
        27,
        '2025-02-27',
        '2025-03-31',
        'planned',
        'Trattori flange'
    ),
    (
        28,
        '2025-03-01',
        '2025-04-05',
        'planned',
        'Trivelle adattatori'
    ),
    (
        29,
        '2025-03-03',
        '2025-04-07',
        'planned',
        'Criogenia staffe'
    ),
    (
        30,
        '2025-03-05',
        '2025-04-10',
        'planned',
        'Nano supporti'
    );
INSERT INTO sales_order_items (
        order_item_id,
        order_id,
        part_id,
        quantity,
        unit_price,
        status
    )
VALUES (
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0001'
        ),
        50,
        45.00,
        'queued'
    ),
    (
        2,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0023'
        ),
        30,
        38.50,
        'scheduled'
    ),
    (
        3,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0014'
        ),
        20,
        52.00,
        'in_work'
    ),
    (
        4,
        2,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0007'
        ),
        80,
        62.00,
        'in_work'
    ),
    (
        5,
        2,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0022'
        ),
        40,
        35.00,
        'scheduled'
    ),
    (
        6,
        2,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0019'
        ),
        10,
        180.00,
        'queued'
    ),
    (
        7,
        3,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0010'
        ),
        120,
        14.50,
        'done'
    ),
    (
        8,
        3,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0009'
        ),
        70,
        22.00,
        'done'
    ),
    (
        9,
        3,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0025'
        ),
        40,
        16.00,
        'done'
    ),
    (
        10,
        4,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0020'
        ),
        25,
        95.00,
        'scheduled'
    ),
    (
        11,
        4,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0016'
        ),
        60,
        28.00,
        'in_work'
    ),
    (
        12,
        4,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0027'
        ),
        15,
        120.00,
        'queued'
    ),
    (
        13,
        5,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0003'
        ),
        45,
        48.00,
        'queued'
    ),
    (
        14,
        5,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0004'
        ),
        30,
        55.00,
        'queued'
    ),
    (
        15,
        5,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0005'
        ),
        20,
        60.00,
        'scheduled'
    ),
    (
        16,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0011'
        ),
        25,
        130.00,
        'in_work'
    ),
    (
        17,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0012'
        ),
        80,
        18.00,
        'scrapped'
    ),
    (
        18,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0013'
        ),
        12,
        220.00,
        'scheduled'
    ),
    (
        19,
        7,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0026'
        ),
        40,
        30.00,
        'scrapped'
    ),
    (
        20,
        7,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0029'
        ),
        50,
        22.00,
        'queued'
    ),
    (
        21,
        7,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0017'
        ),
        90,
        12.00,
        'queued'
    ),
    (
        22,
        8,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0008'
        ),
        18,
        150.00,
        'done'
    ),
    (
        23,
        8,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0021'
        ),
        30,
        40.00,
        'done'
    ),
    (
        24,
        8,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0018'
        ),
        25,
        26.00,
        'done'
    ),
    (
        25,
        9,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0022'
        ),
        60,
        36.00,
        'scheduled'
    ),
    (
        26,
        9,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0014'
        ),
        35,
        50.00,
        'in_work'
    ),
    (
        27,
        9,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0001'
        ),
        40,
        46.00,
        'queued'
    ),
    (
        28,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0030'
        ),
        22,
        58.00,
        'scheduled'
    ),
    (
        29,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0024'
        ),
        100,
        8.50,
        'queued'
    ),
    (
        30,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0028'
        ),
        40,
        44.00,
        'in_work'
    );
INSERT INTO tools (
        code,
        type,
        diameter_mm,
        length_mm,
        compatible_materials
    )
VALUES (
        'T-EM-06',
        'end_mill',
        6.000,
        60.00,
        '["steel","aluminum"]'
    ),
    (
        'T-EM-10',
        'end_mill',
        10.000,
        75.00,
        '["steel","inox"]'
    ),
    (
        'T-BN-08',
        'ball_nose',
        8.000,
        70.00,
        '["aluminum","plastic"]'
    ),
    (
        'T-DR-05',
        'drill',
        5.000,
        80.00,
        '["steel","cast_iron"]'
    ),
    (
        'T-DR-12',
        'drill',
        12.000,
        100.00,
        '["steel","aluminum"]'
    ),
    (
        'T-TAP-M6',
        'tap',
        6.000,
        65.00,
        '["steel","inox"]'
    ),
    ('T-TAP-M10', 'tap', 10.000, 70.00, '["steel"]'),
    (
        'T-INS-AP',
        'insert',
        NULL,
        12.00,
        '["steel","cast_iron"]'
    ),
    (
        'T-INS-AL',
        'insert',
        NULL,
        12.00,
        '["aluminum"]'
    ),
    (
        'T-BOR-20',
        'boring',
        20.000,
        120.00,
        '["steel","inox"]'
    ),
    (
        'T-EM-04',
        'end_mill',
        4.000,
        55.00,
        '["aluminum","plastic"]'
    ),
    (
        'T-BN-12',
        'ball_nose',
        12.000,
        90.00,
        '["steel","aluminum"]'
    );
INSERT INTO tools (
        code,
        type,
        diameter_mm,
        length_mm,
        compatible_materials
    )
VALUES (
        'EMØ10-4F-AL',
        'end_mill',
        10.000,
        60.00,
        '["aluminum","plastic"]'
    ),
    (
        'EMØ10-2F-HP',
        'end_mill',
        10.000,
        75.00,
        '["steel","inox","aluminum"]'
    ),
    (
        'EMØ10-6F-HPC',
        'end_mill',
        10.000,
        80.00,
        '["steel","cast_iron"]'
    ),
    (
        'EMØ10-4F-TiCN',
        'end_mill',
        10.000,
        70.00,
        '["steel","titanium"]'
    ),
    (
        'EMØ10-3F-ALU',
        'end_mill',
        10.000,
        65.00,
        '["aluminum"]'
    ),
    (
        'EMØ10-AL-ROUGH',
        'end_mill',
        10.000,
        65.00,
        '["aluminum","steel"]'
    ),
    (
        'EMØ10-FINISH',
        'end_mill',
        10.000,
        70.00,
        '["steel","aluminum"]'
    ),
    (
        'EMØ12-4F-HP',
        'end_mill',
        12.000,
        80.00,
        '["steel","aluminum"]'
    ),
    (
        'EMØ08-2F-AL',
        'end_mill',
        8.000,
        60.00,
        '["aluminum","plastic"]'
    ),
    (
        'EMØ06-4F-AL',
        'end_mill',
        6.000,
        55.00,
        '["aluminum"]'
    ),
    (
        'EMØ16-4F',
        'end_mill',
        16.000,
        100.00,
        '["steel","cast_iron"]'
    ),
    (
        'BNØ10-2F',
        'ball_nose',
        10.000,
        70.00,
        '["aluminum","steel"]'
    ),
    (
        'BNØ06-2F',
        'ball_nose',
        6.000,
        60.00,
        '["aluminum","plastic"]'
    ),
    (
        'DRØ10-HSS',
        'drill',
        10.000,
        100.00,
        '["steel","cast_iron"]'
    ),
    (
        'DRØ06-CO',
        'drill',
        6.000,
        80.00,
        '["steel","inox"]'
    ),
    (
        'DRØ12-HM',
        'drill',
        12.000,
        105.00,
        '["steel","inox"]'
    ),
    (
        'TAP-M6-HSSE',
        'tap',
        6.000,
        65.00,
        '["steel","aluminum","inox"]'
    ),
    (
        'TAP-M8-HSSE',
        'tap',
        8.000,
        70.00,
        '["steel","aluminum"]'
    );
SET @m1 := (
        SELECT machine_id
        FROM machines
        WHERE serial_no = 'SN-DMG-DMU-001'
    );
SET @m2 := (
        SELECT machine_id
        FROM machines
        WHERE serial_no = 'SN-DMG-DMU-002'
    );
SET @m3 := (
        SELECT machine_id
        FROM machines
        WHERE serial_no = 'SN-HAAS-VMC-003'
    );
SET @t1 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-EM-06'
    );
SET @t2 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-EM-10'
    );
SET @t3 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-BN-08'
    );
SET @t4 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-DR-05'
    );
SET @t5 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-DR-12'
    );
SET @t6 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-TAP-M6'
    );
SET @t7 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-TAP-M10'
    );
SET @t8 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-INS-AP'
    );
SET @t9 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-INS-AL'
    );
SET @t10 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-BOR-20'
    );
SET @t11 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-EM-04'
    );
SET @t12 := (
        SELECT tool_id
        FROM tools
        WHERE code = 'T-BN-12'
    );
INSERT INTO machine_tool_loadouts (
        machine_id,
        tool_id,
        pocket_no,
        mounted_at,
        removed_at
    )
VALUES (
        @m1,
        @t1,
        1,
        NOW() - INTERVAL 14 DAY,
        NOW() - INTERVAL 7 DAY
    ),
    (@m1, @t5, 1, NOW() - INTERVAL 5 DAY, NULL),
    (@m1, @t2, 2, NOW() - INTERVAL 9 DAY, NULL),
    (
        @m1,
        @t3,
        3,
        NOW() - INTERVAL 12 DAY,
        NOW() - INTERVAL 3 DAY
    ),
    (@m1, @t6, 3, NOW() - INTERVAL 2 DAY, NULL),
    (@m1, @t4, 4, NOW() - INTERVAL 10 DAY, NULL),
    (
        @m1,
        @t8,
        5,
        NOW() - INTERVAL 20 DAY,
        NOW() - INTERVAL 15 DAY
    ),
    (
        @m1,
        @t11,
        6,
        NOW() - INTERVAL 8 DAY,
        NOW() - INTERVAL 4 DAY
    ),
    (@m1, @t12, 6, NOW() - INTERVAL 3 DAY, NULL),
    (@m1, @t10, 7, NOW() - INTERVAL 6 DAY, NULL);
INSERT INTO machine_tool_loadouts (
        machine_id,
        tool_id,
        pocket_no,
        mounted_at,
        removed_at
    )
VALUES (@m2, @t5, 1, NOW() - INTERVAL 4 DAY, NULL),
    (
        @m2,
        @t2,
        2,
        NOW() - INTERVAL 16 DAY,
        NOW() - INTERVAL 9 DAY
    ),
    (@m2, @t1, 2, NOW() - INTERVAL 8 DAY, NULL),
    (@m2, @t3, 3, NOW() - INTERVAL 7 DAY, NULL),
    (
        @m2,
        @t4,
        4,
        NOW() - INTERVAL 14 DAY,
        NOW() - INTERVAL 6 DAY
    ),
    (@m2, @t6, 4, NOW() - INTERVAL 5 DAY, NULL),
    (
        @m2,
        @t8,
        5,
        NOW() - INTERVAL 21 DAY,
        NOW() - INTERVAL 18 DAY
    ),
    (@m2, @t10, 6, NOW() - INTERVAL 3 DAY, NULL),
    (
        @m2,
        @t9,
        7,
        NOW() - INTERVAL 11 DAY,
        NOW() - INTERVAL 2 DAY
    ),
    (@m2, @t12, 7, NOW() - INTERVAL 1 DAY, NULL);
INSERT INTO machine_tool_loadouts (
        machine_id,
        tool_id,
        pocket_no,
        mounted_at,
        removed_at
    )
VALUES (
        @m3,
        @t11,
        1,
        NOW() - INTERVAL 17 DAY,
        NOW() - INTERVAL 8 DAY
    ),
    (@m3, @t2, 1, NOW() - INTERVAL 6 DAY, NULL),
    (@m3, @t4, 2, NOW() - INTERVAL 9 DAY, NULL),
    (
        @m3,
        @t3,
        3,
        NOW() - INTERVAL 15 DAY,
        NOW() - INTERVAL 5 DAY
    ),
    (@m3, @t12, 3, NOW() - INTERVAL 4 DAY, NULL),
    (@m3, @t10, 4, NOW() - INTERVAL 7 DAY, NULL),
    (
        @m3,
        @t7,
        5,
        NOW() - INTERVAL 13 DAY,
        NOW() - INTERVAL 12 DAY
    ),
    (
        @m3,
        @t8,
        6,
        NOW() - INTERVAL 10 DAY,
        NOW() - INTERVAL 3 DAY
    ),
    (@m3, @t5, 6, NOW() - INTERVAL 2 DAY, NULL),
    (@m3, @t1, 7, NOW() - INTERVAL 1 DAY, NULL);
INSERT INTO kpi_daily_summary (
        day,
        plant_id,
        machine_id,
        produced_qty,
        scrap_qty,
        runtime_min
    )
VALUES (CURDATE(), 1, 1, 420, 12, 780),
    (CURDATE(), 1, 2, 390, 8, 720),
    (CURDATE(), 2, 1, 500, 15, 840),
    (CURDATE(), 2, 2, 470, 20, 900),
    (CURDATE(), 3, 1, 360, 10, 600),
    (CURDATE(), 3, 2, 550, 25, 960),
    (CURDATE() - INTERVAL 1 DAY, 1, 1, 450, 9, 810),
    (CURDATE() - INTERVAL 1 DAY, 1, 2, 380, 6, 690),
    (CURDATE() - INTERVAL 1 DAY, 2, 1, 520, 18, 870),
    (CURDATE() - INTERVAL 1 DAY, 2, 2, 480, 16, 930),
    (CURDATE() - INTERVAL 1 DAY, 3, 1, 340, 12, 570),
    (CURDATE() - INTERVAL 1 DAY, 3, 2, 560, 22, 990),
    (CURDATE() - INTERVAL 2 DAY, 1, 1, 400, 14, 750),
    (CURDATE() - INTERVAL 2 DAY, 1, 2, 370, 7, 700),
    (CURDATE() - INTERVAL 2 DAY, 2, 1, 510, 19, 860),
    (CURDATE() - INTERVAL 2 DAY, 2, 2, 495, 21, 920),
    (CURDATE() - INTERVAL 2 DAY, 3, 1, 330, 9, 560),
    (CURDATE() - INTERVAL 2 DAY, 3, 2, 540, 24, 950),
    (CURDATE() - INTERVAL 3 DAY, 1, 1, 430, 11, 780),
    (CURDATE() - INTERVAL 3 DAY, 1, 2, 360, 5, 680),
    (CURDATE() - INTERVAL 3 DAY, 2, 1, 505, 17, 855),
    (CURDATE() - INTERVAL 3 DAY, 2, 2, 490, 23, 915),
    (CURDATE() - INTERVAL 3 DAY, 3, 1, 320, 8, 540),
    (CURDATE() - INTERVAL 3 DAY, 3, 2, 535, 20, 940),
    (CURDATE() - INTERVAL 4 DAY, 1, 1, 410, 10, 760),
    (CURDATE() - INTERVAL 4 DAY, 1, 2, 350, 6, 660),
    (CURDATE() - INTERVAL 4 DAY, 2, 1, 515, 14, 880),
    (CURDATE() - INTERVAL 4 DAY, 2, 2, 485, 22, 910),
    (CURDATE() - INTERVAL 4 DAY, 3, 1, 300, 7, 520),
    (CURDATE() - INTERVAL 4 DAY, 3, 2, 530, 18, 930);
INSERT INTO alarm_messages_archive (machine_id, ts, severity, code, message, context)
VALUES (
        1,
        NOW() - INTERVAL 1 DAY,
        'fatal',
        'F001',
        'Arresto immediato: utensile rotto durante la lavorazione',
        '{"shift":"A","operator":"Mario"}'
    ),
    (
        2,
        NOW() - INTERVAL 3 DAY,
        'fatal',
        'F002',
        'Sistema idraulico in avaria, macchina ferma',
        '{"shift":"B"}'
    ),
    (
        3,
        NOW() - INTERVAL 10 DAY,
        'fatal',
        'F003',
        'Guasto critico al motore principale',
        '{"operator":"Luca"}'
    ),
    (
        1,
        NOW() - INTERVAL 15 DAY,
        'fatal',
        'F004',
        'Arresto emergenza attivato da operatore',
        '{"cause":"manual stop"}'
    ),
    (
        2,
        NOW() - INTERVAL 2 DAY,
        'error',
        'E101',
        'Sensore di temperatura non risponde',
        '{"temp":120}'
    ),
    (
        1,
        NOW() - INTERVAL 7 DAY,
        'error',
        'E102',
        'Errore di calibrazione asse Y',
        '{"axis":"Y"}'
    ),
    (
        3,
        NOW() - INTERVAL 4 DAY,
        'error',
        'E103',
        'Utensile rotto rilevato, cambio automatico fallito',
        '{"tool":5}'
    ),
    (
        2,
        NOW() - INTERVAL 6 DAY,
        'error',
        'E104',
        'Errore lettura encoder asse X',
        '{"axis":"X"}'
    ),
    (
        1,
        NOW() - INTERVAL 9 DAY,
        'error',
        'E105',
        'Utensile rotto durante fase di sgrossatura',
        '{"tool":2,"material":"acciaio"}'
    ),
    (
        3,
        NOW() - INTERVAL 20 DAY,
        'error',
        'E106',
        'Errore PLC: timeout di comunicazione',
        NULL
    ),
    (
        1,
        NOW() - INTERVAL 1 DAY,
        'warning',
        'W201',
        'Filtro aria da sostituire',
        '{"maintenance":"scheduled"}'
    ),
    (
        2,
        NOW() - INTERVAL 2 DAY,
        'warning',
        'W202',
        'Livello olio basso',
        '{"oil_level":"30%"}'
    ),
    (
        3,
        NOW() - INTERVAL 5 DAY,
        'warning',
        'W203',
        'Temperatura cuscinetto sopra soglia',
        '{"temp":85}'
    ),
    (
        1,
        NOW() - INTERVAL 8 DAY,
        'warning',
        'W204',
        'Vibrazioni anomale rilevate',
        '{"vibration":12.4}'
    ),
    (
        2,
        NOW() - INTERVAL 13 DAY,
        'warning',
        'W205',
        'Pressione idraulica instabile',
        '{"pressure":"low"}'
    ),
    (
        3,
        NOW() - INTERVAL 14 DAY,
        'warning',
        'W206',
        'Avviso: utensile vicino a fine vita',
        '{"tool":7}'
    ),
    (
        1,
        NOW() - INTERVAL 17 DAY,
        'warning',
        'W207',
        'Temperatura olio sopra soglia consigliata',
        '{"oil_temp":75}'
    ),
    (
        2,
        NOW() - INTERVAL 22 DAY,
        'warning',
        'W208',
        'Allineamento utensile da verificare',
        '{"tool":3}'
    ),
    (
        1,
        NOW() - INTERVAL 2 DAY,
        'info',
        'I301',
        'Ciclo completato con successo',
        '{"batch":"A123"}'
    ),
    (
        2,
        NOW() - INTERVAL 4 DAY,
        'info',
        'I302',
        'Cambio utensile eseguito correttamente',
        '{"tool":4}'
    ),
    (
        3,
        NOW() - INTERVAL 6 DAY,
        'info',
        'I303',
        'Avvio ciclo di lavorazione',
        '{"operator":"Anna"}'
    ),
    (
        1,
        NOW() - INTERVAL 9 DAY,
        'info',
        'I304',
        'Fine lavorazione, nessun errore',
        '{"batch":"B456"}'
    ),
    (
        2,
        NOW() - INTERVAL 11 DAY,
        'info',
        'I305',
        'Controllo dimensionale completato',
        '{"quality":"OK"}'
    ),
    (
        3,
        NOW() - INTERVAL 12 DAY,
        'info',
        'I306',
        'Pulizia automatica conclusa',
        NULL
    ),
    (
        1,
        NOW() - INTERVAL 18 DAY,
        'info',
        'I307',
        'Programma caricato con successo',
        '{"program":"P99"}'
    ),
    (
        2,
        NOW() - INTERVAL 20 DAY,
        'info',
        'I308',
        'Reset macchina effettuato',
        '{"operator":"Marco"}'
    ),
    (
        3,
        NOW() - INTERVAL 25 DAY,
        'info',
        'I309',
        'Avvio sequenza test motori',
        '{"test":"motors"}'
    ),
    (
        1,
        NOW() - INTERVAL 27 DAY,
        'info',
        'I310',
        'Connessione al server MES ristabilita',
        NULL
    ),
    (
        2,
        NOW() - INTERVAL 28 DAY,
        'info',
        'I311',
        'Log di manutenzione aggiornato',
        '{"entry":"bearing check"}'
    ),
    (
        3,
        NOW() - INTERVAL 29 DAY,
        'info',
        'I312',
        'Sistema pronto per la produzione',
        '{"status":"ready"}'
    );
INSERT INTO prod_part_daily (
        day,
        plant_id,
        machine_id,
        part_id,
        produced_qty,
        scrap_qty,
        runtime_min,
        wo_count
    )
VALUES (
        CURDATE() - INTERVAL 6 DAY,
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0001'
        ),
        160,
        6,
        720,
        2
    ),
    (
        CURDATE() - INTERVAL 5 DAY,
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0001'
        ),
        180,
        8,
        780,
        2
    ),
    (
        CURDATE() - INTERVAL 4 DAY,
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0001'
        ),
        150,
        5,
        660,
        1
    ),
    (
        CURDATE() - INTERVAL 3 DAY,
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0001'
        ),
        200,
        10,
        840,
        3
    ),
    (
        CURDATE() - INTERVAL 2 DAY,
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0001'
        ),
        170,
        7,
        720,
        2
    ),
    (
        CURDATE() - INTERVAL 1 DAY,
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0001'
        ),
        190,
        9,
        900,
        2
    ),
    (
        CURDATE(),
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0001'
        ),
        160,
        6,
        780,
        1
    ),
    (
        CURDATE() - INTERVAL 3 DAY,
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0023'
        ),
        90,
        3,
        420,
        1
    ),
    (
        CURDATE() - INTERVAL 2 DAY,
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0023'
        ),
        80,
        2,
        360,
        1
    ),
    (
        CURDATE() - INTERVAL 1 DAY,
        1,
        1,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0023'
        ),
        100,
        4,
        480,
        1
    );
INSERT INTO prod_part_daily (
        day,
        plant_id,
        machine_id,
        part_id,
        produced_qty,
        scrap_qty,
        runtime_min,
        wo_count
    )
VALUES (
        CURDATE() - INTERVAL 6 DAY,
        2,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0007'
        ),
        220,
        11,
        960,
        3
    ),
    (
        CURDATE() - INTERVAL 5 DAY,
        2,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0007'
        ),
        200,
        10,
        900,
        2
    ),
    (
        CURDATE() - INTERVAL 4 DAY,
        2,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0007'
        ),
        210,
        12,
        930,
        2
    ),
    (
        CURDATE() - INTERVAL 3 DAY,
        2,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0007'
        ),
        180,
        9,
        780,
        2
    ),
    (
        CURDATE() - INTERVAL 2 DAY,
        2,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0007'
        ),
        195,
        10,
        840,
        2
    ),
    (
        CURDATE() - INTERVAL 1 DAY,
        2,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0007'
        ),
        205,
        10,
        900,
        3
    ),
    (
        CURDATE(),
        2,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0007'
        ),
        190,
        8,
        840,
        2
    ),
    (
        CURDATE() - INTERVAL 3 DAY,
        2,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0022'
        ),
        120,
        6,
        600,
        1
    ),
    (
        CURDATE() - INTERVAL 2 DAY,
        2,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0022'
        ),
        110,
        5,
        540,
        1
    ),
    (
        CURDATE() - INTERVAL 1 DAY,
        2,
        6,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0022'
        ),
        130,
        7,
        660,
        2
    );
INSERT INTO prod_part_daily (
        day,
        plant_id,
        machine_id,
        part_id,
        produced_qty,
        scrap_qty,
        runtime_min,
        wo_count
    )
VALUES (
        CURDATE() - INTERVAL 6 DAY,
        3,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0014'
        ),
        240,
        12,
        960,
        3
    ),
    (
        CURDATE() - INTERVAL 5 DAY,
        3,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0014'
        ),
        230,
        10,
        900,
        3
    ),
    (
        CURDATE() - INTERVAL 4 DAY,
        3,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0014'
        ),
        210,
        9,
        840,
        2
    ),
    (
        CURDATE() - INTERVAL 3 DAY,
        3,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0014'
        ),
        200,
        8,
        780,
        2
    ),
    (
        CURDATE() - INTERVAL 2 DAY,
        3,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0014'
        ),
        220,
        11,
        900,
        3
    ),
    (
        CURDATE() - INTERVAL 1 DAY,
        3,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0014'
        ),
        210,
        10,
        840,
        2
    ),
    (
        CURDATE(),
        3,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0014'
        ),
        200,
        8,
        780,
        2
    ),
    (
        CURDATE() - INTERVAL 3 DAY,
        3,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0019'
        ),
        90,
        4,
        420,
        1
    ),
    (
        CURDATE() - INTERVAL 2 DAY,
        3,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0019'
        ),
        85,
        3,
        360,
        1
    ),
    (
        CURDATE() - INTERVAL 1 DAY,
        3,
        10,
        (
            SELECT part_id
            FROM parts_catalog
            WHERE code = 'PC-0019'
        ),
        95,
        5,
        480,
        1
    );
INSERT INTO machine_telemetry (
        machine_id,
        ts,
        spindle_rpm,
        feed_mm_min,
        load_pct,
        vibration_mm_s,
        temperature_c,
        state,
        extra
    )
VALUES (
        1,
        NOW() - INTERVAL 1 HOUR,
        8500,
        1200,
        65,
        1.200,
        62.50,
        'running',
        '{"job":"A100","operator":"Mario"}'
    ),
    (
        1,
        NOW() - INTERVAL 2 HOUR,
        0,
        0,
        0,
        0.300,
        30.10,
        'idle',
        '{"note":"pause"}'
    ),
    (
        1,
        NOW() - INTERVAL 3 HOUR,
        9100,
        1500,
        72,
        1.500,
        65.20,
        'running',
        '{"job":"A100"}'
    ),
    (
        1,
        NOW() - INTERVAL 4 HOUR,
        0,
        0,
        0,
        0.400,
        28.00,
        'setup',
        '{"tool_change":5}'
    ),
    (
        1,
        NOW() - INTERVAL 5 HOUR,
        9700,
        1600,
        80,
        1.800,
        70.50,
        'running',
        '{"program":"P55"}'
    ),
    (
        1,
        NOW() - INTERVAL 6 HOUR,
        0,
        0,
        0,
        0.200,
        27.40,
        'idle',
        NULL
    ),
    (
        1,
        NOW() - INTERVAL 7 HOUR,
        8800,
        1300,
        68,
        1.400,
        63.30,
        'running',
        '{"job":"A102"}'
    ),
    (
        1,
        NOW() - INTERVAL 8 HOUR,
        0,
        0,
        0,
        0.350,
        29.80,
        'alarm',
        '{"error":"E101"}'
    ),
    (
        1,
        NOW() - INTERVAL 9 HOUR,
        9400,
        1550,
        76,
        1.600,
        67.90,
        'running',
        '{"job":"A103"}'
    ),
    (
        1,
        NOW() - INTERVAL 10 HOUR,
        0,
        0,
        0,
        0.250,
        26.90,
        'idle',
        NULL
    ),
    (
        2,
        NOW() - INTERVAL 1 HOUR,
        10200,
        1800,
        85,
        2.000,
        75.20,
        'running',
        '{"job":"B200"}'
    ),
    (
        2,
        NOW() - INTERVAL 2 HOUR,
        0,
        0,
        0,
        0.280,
        29.50,
        'idle',
        NULL
    ),
    (
        2,
        NOW() - INTERVAL 3 HOUR,
        10800,
        1900,
        90,
        2.200,
        78.40,
        'running',
        '{"job":"B201"}'
    ),
    (
        2,
        NOW() - INTERVAL 4 HOUR,
        0,
        0,
        0,
        0.350,
        30.00,
        'setup',
        '{"operator":"Luca"}'
    ),
    (
        2,
        NOW() - INTERVAL 5 HOUR,
        11200,
        2000,
        95,
        2.400,
        80.60,
        'running',
        '{"program":"P99"}'
    ),
    (
        2,
        NOW() - INTERVAL 6 HOUR,
        0,
        0,
        0,
        0.310,
        28.20,
        'alarm',
        '{"error":"FATAL_STOP"}'
    ),
    (
        2,
        NOW() - INTERVAL 7 HOUR,
        9700,
        1600,
        78,
        1.700,
        70.10,
        'running',
        '{"job":"B202"}'
    ),
    (
        2,
        NOW() - INTERVAL 8 HOUR,
        0,
        0,
        0,
        0.260,
        27.90,
        'idle',
        NULL
    ),
    (
        2,
        NOW() - INTERVAL 9 HOUR,
        10100,
        1700,
        82,
        1.900,
        73.30,
        'running',
        '{"job":"B203"}'
    ),
    (
        2,
        NOW() - INTERVAL 10 HOUR,
        0,
        0,
        0,
        0.240,
        26.50,
        'idle',
        NULL
    ),
    (
        3,
        NOW() - INTERVAL 1 HOUR,
        7500,
        1100,
        55,
        1.000,
        58.00,
        'running',
        '{"job":"C300"}'
    ),
    (
        3,
        NOW() - INTERVAL 2 HOUR,
        0,
        0,
        0,
        0.270,
        29.00,
        'idle',
        NULL
    ),
    (
        3,
        NOW() - INTERVAL 3 HOUR,
        7900,
        1200,
        60,
        1.200,
        60.20,
        'running',
        '{"job":"C301"}'
    ),
    (
        3,
        NOW() - INTERVAL 4 HOUR,
        0,
        0,
        0,
        0.300,
        27.80,
        'setup',
        '{"operator":"Anna"}'
    ),
    (
        3,
        NOW() - INTERVAL 5 HOUR,
        8200,
        1300,
        65,
        1.400,
        62.40,
        'running',
        '{"program":"P10"}'
    ),
    (
        3,
        NOW() - INTERVAL 6 HOUR,
        0,
        0,
        0,
        0.330,
        28.10,
        'idle',
        NULL
    ),
    (
        3,
        NOW() - INTERVAL 7 HOUR,
        8600,
        1400,
        70,
        1.600,
        65.00,
        'running',
        '{"job":"C302"}'
    ),
    (
        3,
        NOW() - INTERVAL 8 HOUR,
        0,
        0,
        0,
        0.280,
        27.00,
        'alarm',
        '{"error":"E202"}'
    ),
    (
        3,
        NOW() - INTERVAL 9 HOUR,
        9000,
        1500,
        74,
        1.700,
        67.50,
        'running',
        '{"job":"C303"}'
    ),
    (
        3,
        NOW() - INTERVAL 10 HOUR,
        0,
        0,
        0,
        0.250,
        26.30,
        'idle',
        NULL
    );
INSERT INTO tmp_recent_orders (order_id, customer_id, created)
VALUES (1, 1, '2025-01-05 08:00:00'),
    (2, 2, '2025-01-08 09:00:00'),
    (3, 3, '2025-01-10 10:00:00'),
    (4, 4, '2025-01-12 11:00:00'),
    (5, 5, '2025-01-14 08:30:00'),
    (6, 6, '2025-01-16 09:15:00'),
    (7, 7, '2025-01-18 08:45:00'),
    (8, 8, '2025-01-20 10:05:00'),
    (9, 9, '2025-01-22 13:30:00'),
    (10, 10, '2025-01-24 14:10:00'),
    (11, 11, '2025-01-26 08:05:00'),
    (12, 12, '2025-01-28 09:20:00'),
    (13, 13, '2025-01-30 15:40:00'),
    (14, 14, '2025-02-01 16:00:00'),
    (15, 15, '2025-02-03 11:10:00'),
    (16, 16, '2025-02-05 10:50:00'),
    (17, 17, '2025-02-07 08:40:00'),
    (18, 18, '2025-02-09 09:35:00'),
    (19, 19, '2025-02-11 14:25:00'),
    (20, 20, '2025-02-13 15:15:00'),
    (21, 21, '2025-02-15 16:05:00'),
    (22, 22, '2025-02-17 12:00:00'),
    (23, 23, '2025-02-19 12:30:00'),
    (24, 24, '2025-02-21 13:00:00'),
    (25, 25, '2025-02-23 08:00:00'),
    (26, 26, '2025-02-25 08:10:00'),
    (27, 27, '2025-02-27 08:20:00'),
    (28, 28, '2025-03-01 09:00:00'),
    (29, 29, '2025-03-03 09:10:00'),
    (30, 30, '2025-03-05 09:20:00');
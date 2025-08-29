--  Cerca utensili con codice che combacia via FULLTEXT (prefissi): “EM*” e “Ø10”
SELECT tool_id,
    code,
    type,
    diameter_mm,
    length_mm
FROM tools
WHERE MATCH(code) AGAINST ('+EM* +Ø10' IN BOOLEAN MODE);
--  Elenca utensili il cui JSON 'compatible_materials' contiene il materiale "steel"
SELECT tool_id,
    code,
    type
FROM tools
WHERE JSON_CONTAINS(compatible_materials, JSON_QUOTE('steel'));
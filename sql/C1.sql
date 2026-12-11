select persona_contacto.name as contacto,nombre_empresa.name
as empresa,pais_empresa.name as pais from res_partner as persona_contacto
left join res_partner
as nombre_empresa on persona_contacto.parent_id = nombre_empresa.id
left join res_country
as pais_empresa on nombre_empresa.country_id = pais_empresa.id
where persona_contacto.is_company = false order by nombre_empresa.name
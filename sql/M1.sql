create table visitas_comerciales (id serial primary key,
cliente_id integer references res_partner(id),
fecha_visita date,
resumen varchar(200),
pedido_conseguido boolean default false
);

insert into visitas_comerciales (cliente_id, fecha_visita, resumen,
pedido_conseguido) values ((select id
from res_partner where name = 'OpenWood' limit 1), '10-05-2026',
'visita de cliente prestigioso', false);

insert into visitas_comerciales
(cliente_id, fecha_visita, resumen, pedido_conseguido)
values ((select id from res_partner
where name = 'Acme Corporation' limit 1),
'12-06-2026', 'presentación de la nueva marca', false);

insert into visitas_comerciales
(cliente_id, fecha_visita, resumen, pedido_conseguido)
values ((select id from res_partner
where name = 'LightsUp' limit 1),
'1-08-2026', 'negociación de presupuesto', false);

update visitas_comerciales set pedido_conseguido = true where cliente_id = (
select id from res_partner where name = 'Acme Corporation'
and is_company = true limit 1);

delete from visitas_comerciales where cliente_id = (select id from
res_partner where name = 'OpenWood' limit 1);

insert into visitas_comerciales (cliente_id, fecha_visita, resumen,
pedido_conseguido) values (676767, '2026-06-12',
'prueba', false);

update res_partner set email = replace
(email, '@example.com', '@azure-nuevo.es') where id = 15 or parent_id = 15;
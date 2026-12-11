create table visitas_comerciales (id serial primary key,
cliente_id integer references res_partner(id),
fecha_visita date,
resumen varchar(200),
pedido_conseguido boolean default false
);
# Tarea14-SXE - Los datos por dentro

## <u>Adrián Sande Domínguez</u>

### EJERCICIO 1. COPIA Y RESTAURACIÓN. captura del gestor con demo y demo_rest en la lista, y captura del recuento en las dos bases. Las copias no se suben al repositorio.

**Restauración de la base de datos desde una copia de demo:**

![Captura desde 2026-12-03 11-50-13.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-03%2011-50-13.png)

![Captura desde 2026-12-03 11-50-56.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-03%2011-50-56.png)

**Comprobación de que tiene los mismos módulos**:

![Captura desde 2026-12-03 11-53-19.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-03%2011-53-19.png)

de esta forma se demuestra que la copia esta bien hecha desde demo.

Se accedió a pgAdmin -> Agregar un nuevo servidor

![Captura desde 2026-12-03 11-56-30.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-03%2011-56-30.png)

En general se puso el nombre del gestor de las bases de datos.

Conexión se rellena con los parametros que se ven en pantalla:

![Captura desde 2026-12-03 13-04-44.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-03%2013-04-44.png)

Ya estarán las bases en el pgAdmin. **Gestor con demo y demo_rest**

![Captura desde 2026-12-03 13-06-48.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-03%2013-06-48.png)

en demo y demo_rest se accedió a la pantalla de inserción de sentencias SQL y se ejecutó la siguiente. **Recuento en las bases de datos**:

![Captura desde 2026-12-03 13-10-22.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-03%2013-10-22.png)

SQL:

SELECT 'contactos' AS que, count(*) FROM res_partner
UNION ALL SELECT 'facturas', count(*) FROM account_move WHERE move_type <> 'entry'
UNION ALL SELECT 'adjuntos', count(*) FROM ir_attachment;

### EJERCICIO 2. CONSULTAS. Las capturas de la ejecución en pgadmin donde se vea la consulta y el resultado de la misma, además de cada consulta y de la vista. La captura de la lista agrupada de Odoo junto al resultado de C2. Nombra tres tablas con las que se relaciona account_move (míralo en la pestaña SQL de la tabla en pgAdmin) e indica qué columna enlaza una persona con su empresa.

**1º Consulta:**

![1º.png](CAPTURAS-SXE-TAREA14/1%C2%BA.png)

SQL: 

select persona_contacto.name as contacto,nombre_empresa.name
as empresa,pais_empresa.name as pais from res_partner as persona_contacto
left join res_partner
as nombre_empresa on persona_contacto.parent_id = nombre_empresa.id
left join res_country
as pais_empresa on nombre_empresa.country_id = pais_empresa.id
where persona_contacto.is_company = false order by nombre_empresa.name

**2º Consulta**

![Captura desde 2026-12-10 13-07-20.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-10%2013-07-20.png)

SQL:

select nombre.name as nombre,
count(factura.id) as numero_factura,
sum(factura.amount_untaxed) as total_sin_iva,
sum(factura.amount_total) as total_iva,
current_date - MAX(factura.invoice_date) as dias
from account_move as factura
left join res_partner as nombre on factura.partner_id = nombre.id
where factura.move_type = 'out_invoice'
and factura.state = 'posted'
and nombre.id is not null
group by nombre.id, nombre.name
having count(factura.id) > 2
order by numero_factura desc;

**3º Consulta:**

![Captura desde 2026-12-10 13-12-33.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-10%2013-12-33.png)

SQL:

select empresa.name as nombre
from res_partner as empresa
where empresa.is_company = true
and not exists (select 1 from account_move as factura
where factura.partner_id = empresa.id
and factura.move_type in ('out_invoice', 'in_invoice'));

**4º Consulta:**

![Captura desde 2026-12-10 13-16-31.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-10%2013-16-31.png)

SQL:

select producto.default_code as referencia, producto.name->>'es_ES' as nombre,
producto.list_price as precio_venta from product_template as producto
where producto.active = true order by producto.list_price desc;

**2º Consulta en Odoo - Ambos coinciden en sus valores**

![Captura desde 2026-12-10 13-40-15.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-10%2013-40-15.png)

**Consulta 2 creada como vista:**

![vista.png](CAPTURAS-SXE-TAREA14/vista.png)

SQL:

CREATE OR REPLACE VIEW v_mejores_clientes AS
SELECT nombre.name as nombre,
count(factura.id) as numero_factura,
sum(factura.amount_untaxed) as total_sin_iva,
sum(factura.amount_total) as total_iva,
current_date - max(factura.invoice_date) as dias
from account_move as factura
left join res_partner as nombre
on factura.partner_id = nombre.id
where factura.move_type = 'out_invoice'
and factura.state = 'posted'
and nombre.id is not null
group by nombre.id, nombre.name
having count(factura.id) > 2;

SELECT * FROM v_mejores_clientes WHERE total_iva > 20000;

Con la columna accont_move seleccionada se accedió en el siguiente menú a SQL:

![11.png](CAPTURAS-SXE-TAREA14/11.png)

**3 tablas con las que se relenaciona:**

![Captura desde 2026-12-11 10-00-14.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-11%2010-00-14.png)

1 -> **account_move** (a través de auto_post_origin_id)

2 -> **utm_campaign** (a través de campaign_id)

3 -> **res_partner** (a través de commercial_partner_id)

**Columna que enlaza una persona son una empresa:**

![Captura desde 2026-12-11 10-05-12.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-11%2010-05-12.png)

Dentro de la tabla res_partner, la columna que enlaza una persona de contacto con su empresa es **parent_id**

### EJERCICIO 3. MODIFICACIÓN. las sentencias necesarias para llevar a cabo este apartado, con capturas del resultado, del error de clave foránea y de la ficha modificada en Odoo Explica en el README, en dos o tres líneas, por qué PostgreSQL rechaza la inserción y por qué no conviene modificar facturas por SQL

**Creación de visitas_comerciales:**

![Captura desde 2026-12-10 14-09-49.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-10%2014-09-49.png)

create table visitas_comerciales (id serial primary key,
cliente_id integer references res_partner(id),
fecha_visita date,
resumen varchar(200),
pedido_conseguido boolean default false
);

**Inserción de la 1º vista:**

![Captura desde 2026-12-10 14-29-11.png](CAPTURAS-SXE-TAREA14/Captura%20desde%202026-12-10%2014-29-11.png)

insert into visitas_comerciales (cliente_id, fecha_visita, resumen,
pedido_conseguido) values ((select id
from res_partner where name = 'OpenWood' limit 1), '10-05-2026',
'visita de cliente prestigioso', false)

**Inserción de la 2º vista:**

![3.png](CAPTURAS-SXE-TAREA14/3.png)

insert into visitas_comerciales
(cliente_id, fecha_visita, resumen, pedido_conseguido)
values ((select id from res_partner
where name = 'Acme Corporation' limit 1),
'12-06-2026', 'presentación de la nueva marca', false)

**Inserción de la 3º vista:**

![4.png](CAPTURAS-SXE-TAREA14/4.png)

insert into visitas_comerciales
(cliente_id, fecha_visita, resumen, pedido_conseguido)
values ((select id from res_partner
where name = 'LightsUp' limit 1),
'1-08-2026', 'negociación de presupuesto', false)

**Update:**

![5.png](CAPTURAS-SXE-TAREA14/5.png)

update visitas_comerciales set pedido_conseguido = true where cliente_id = (
select id from res_partner where name = 'Acme Corporation'
and is_company = true limit 1);

**Delete:**

![6.png](CAPTURAS-SXE-TAREA14/6.png)

delete from visitas_comerciales where cliente_id = (select id from
res_partner where name = 'OpenWood' limit 1 );

**Insert con id no apto y error:**

![7.png](CAPTURAS-SXE-TAREA14/7.png)

insert into visitas_comerciales (cliente_id, fecha_visita, resumen,
pedido_conseguido) values (676767, '2026-06-12',
'prueba', false);

**Empresa Azure para modificar su dominio:**

![8.png](CAPTURAS-SXE-TAREA14/8.png)

select id, name, is_company, parent_id, email from res_partner
where name = 'Azure Interior' or parent_id = (select id from res_partner
where name = 'Azure Interior' and is_company = true limit 1);

**Dominio modíficado:**

![9.png](CAPTURAS-SXE-TAREA14/9.png)

update res_partner set email = replace
(email, '@example.com', '@azure-nuevo.es') where id = 15 or parent_id = 15;

**Confirmación en Odoo**

![10.png](CAPTURAS-SXE-TAREA14/10.png)

**Por qué PostgreSQL rechaza la inserción:**

Rechaza la inserción porque la columna cliente_id está enlazada como clave foránea a la tabla de contactos, y como no existe ningún cliente con el id que se intentó insertar, la base de datos bloquea el registro para evitar que queden datos sueltos que no apunten a ningún elemento. La clave foranea comprueba que el id introducido exista en la tabla original, bloquenado la inserción si no es así.

**Por qué no conviene modificar facturas por SQL**

Porque se saltarían las reglas que añade Odoo de forma automática al modificarlas desde la interfaz; de esta forma, esos procesos no se ejecutan y la contabilidad queda descuadrada o con errores.

### EJERCICIO 4. RENDIMIENTO. captura de docker stats mientras se crea la tabla y de los dos EXPLAIN ANALYZE. En el README:
### ● Una tabla con el tipo de recorrido y el Execution Time, sin índice y con índice;
### ● Cuánto tardaron R1 y el CREATE INDEX (pgAdmin lo indica abajo al terminar cada sentencia);
### ● Una conclusión de dos líneas: ¿qué contenedor consumió más CPU y memoria durante la carga y qué cuesta tener un índice?

**docker stats:**

![12.png](CAPTURAS-SXE-TAREA14/12.png)

**Tabla de prueba:**

![14.png](CAPTURAS-SXE-TAREA14/14.png)

**Stats después de la inserción:**

![13.png](CAPTURAS-SXE-TAREA14/13.png)

**Busca sin índice:**

![15.png](CAPTURAS-SXE-TAREA14/15.png)

**Creación del índice índice:**

![16.png](CAPTURAS-SXE-TAREA14/16.png)

**Busca con índice**

![18.png](CAPTURAS-SXE-TAREA14/18.png)

**Tabla con el tipo de recorrido:**

| Escenario  | Tipo de recorrido                    | Execution Time          |
|:-----------|:-------------------------------------|:----------|
| Sin índice | Parallel Seq Scan                    | 82.103 ms |
| Con índice | Bitmap Heap Scan / Bitmap Index Scan | 0.287 ms  |

**Cuánto tardaron R1 y el CREATE INDEX**

**- Creación y carga de 5 millones de filas:** ~5-6 segundos (5 secs 420 msec aproximadamente)(consultar punto 4 de la declaración de uso de IA).

**- Creación del índice:** 1 secs 891 ms

**Conclusión:**

**Conclusión:**

El contenedor que más recursos consumió durante la carga fue odoo19-db-1, alcanzando un 92,41% de uso de CPU, y 270,8 MiB de RAM. Aunque los índices aceleran mucho las búsquedas, mantenerlos ocupa mucho espacio y memoria, y afecta a la velocidad de las operaciones, ya que el índice se tiene que modificar cada vez que se actualiza un dato.

### INCIDENCIAS

| Error                                | Causa                                                                                        | Solución                                                                                                                                 |
|--------------------------------------|----------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------|
| Errores de sintaxis en las consultas | Instrucciones mal escritas/Falta de ;                                                        | Revisar bien la instruccion completas y consultar la sintaxis de los ficheros mostrados en la práctica/Sintaxis básica mostrada por la IA |
| Ejecutar las instrucciones en la base de datos incorrecta | No revisar en que ventana esta abierta la Query Tool                                         | Verificar la base de datos en la que se esta haciendo, y si es necesario abrir otra Query Tool para que corresponda con la correcta |
| Consulta devuelve mas de una fila | Algunas subconsultas devolvían más de un resultado al no limitar cuantos registros podía dar | Añadir la utilidad limit = 1 que hace esto mismo |

### DECLARACIÓN DE USO DE IA

Durante todo el desarrollo de esta práctica he utilizado la IA "Gemini" para comprender los procedimientos que tenía que realizar y cómo guía y apoyo para crear las consultas que pedían los enunciados. En los siguientes puntos se explicará con más profundidad cuál fue el uso concreto y otros de esta herramienta.

1 -> Correcciones ortográficas y de comprensión en el Readme.

2 -> Consultas del ejercicio 2. Le consulté el funcionamiento de los comandos facilitados, cómo es su sintaxis y cómo implementarla de manera sencilla para tomar esas estructuras de referencia en los ejercicios. **PROMPT:** Tengo que hacer una consulta SQL de ... (sin darle el enunciado, simplemente explicando el objetivo). Tengo que utilizar las siguientes herramientas ... (las establecidas en el ejercicio). Dime cual es su funcionamiento y su sintaxis para poder implementarla en el ejercicio sin darme la resolución, simplemente que funcione como guía sencilla para poder completar el ejercicio.

3 -> Entender la información que se mostraba. Me apoyé en ella para entender los mensajes de error que me enseñaba pgAdmin, y comprender las sentencias puestas en las instrucciones de la práctica y saber que estaba haciendo en cada momento. **PROMPT:** Tengo la siguiente sentencia ... ¿Cuál es su labor, y como funciona cada elemento? | Me ha salido el siguiente mensaje de error al realizar esta sentencia ... ¿Qué significa?

4 -> Tiempo de carga de las 5 millones de filas. En la captura de pantalla no se muestra y yo no me acuerdo de la cifra, así que en base a la información mostrada del docker stats le consulté a la IA cúal fue el tiempo aproximadamente.
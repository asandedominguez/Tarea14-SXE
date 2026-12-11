select producto.default_code as referencia, producto.name->>'es_ES' as nombre,
producto.list_price as precio_venta from product_template as producto
where producto.active = true order by producto.list_price desc;
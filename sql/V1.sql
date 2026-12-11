CREATE OR REPLACE VIEW v_mejores_clientes AS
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
;
SELECT * FROM v_mejores_clientes WHERE total_iva > 20000;

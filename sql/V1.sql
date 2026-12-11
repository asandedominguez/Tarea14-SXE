create or replace view v_mejores_clientes as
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
having count(factura.id) > 2;

select * from v_mejores_clientes where total_iva > 20000;
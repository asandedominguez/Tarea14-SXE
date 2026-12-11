select empresa.name as nombre
from res_partner as empresa
where empresa.is_company = true
and not exists (select 1 from account_move as factura
where factura.partner_id = empresa.id
and factura.move_type in ('out_invoice', 'in_invoice'));
create or replace force editionable view gst.outstanding_receipt_batches (
    batch_id,
    batch_name,
    rcp_type,
    dep_date,
    outstanding_amount
) as
    select
        a.receipt_batch_id        batch_id,
        min(a.receipt_batch_name) batch_name,
        min(a.receipt_type)       rcp_type,
        min(a.deposit_date)       dep_date,
        sum(c.amount) - nvl(
            sum(d.amount_applied),
            0
        )                         outstanding_amount
    from
        gst.receipt_application  d,
        gst.trx_detail           c,
        gst.receipt_batch_header a
    where
            a.receipt_batch_id = d.link_no (+)
        and d.link_type (+) = 'C'
        and d.trxno (+) is null
        and d.application_type (+) = 'APPLY'
        and c.link_no = a.receipt_batch_id
        and c.link_type = 'C'
    group by
        a.receipt_batch_id
    having ( sum(c.amount) > 0
             and sum(c.amount) - nvl(
        sum(d.amount_applied),
        0
    ) > 0 )
           or ( sum(c.amount) < 0
                and sum(c.amount) - nvl(
        sum(d.amount_applied),
        0
    ) < 0 );


-- sqlcl_snapshot {"hash":"d7a8c301c190bb7cb3fe45f286779c4db7e8da80","type":"VIEW","name":"OUTSTANDING_RECEIPT_BATCHES","schemaName":"GST","sxml":""}
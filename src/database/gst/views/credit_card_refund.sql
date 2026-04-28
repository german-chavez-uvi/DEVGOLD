create or replace force editionable view gst.credit_card_refund (
    credit_card_id,
    name_id,
    credit_card_type,
    token_number,
    credit_card_name,
    resv_no,
    amount_applied,
    bill_to_name
) as
    select
        d.credit_card_id,
        b.name_id,
        d.credit_card_type,
        d.token_number,
        d.credit_card_name,
        a.resv_no,
        a.amount_applied,
        decode(e.company, '', e.first
                              || ' '
                              || e.last, company) bill_to_name
    from
        gst.receipt_application  a,
        gst.receipt_detail       b,
        gst.receipt_batch_header c,
        rsv.name_credit_card     d,
        rsv.name                 e,
        gst.receipt_type         f
    where
            a.receipt_id = b.receipt_id
        and b.receipt_batch_id = c.receipt_batch_id
        and b.name_id = e.name_id
        and b.credit_card_id = d.credit_card_id
        and c.receipt_type = f.receipt_type
        and f.cash_receipt_type like 'CREDIT%'
        and c.receipt_batch_status = 'POSTED';


-- sqlcl_snapshot {"hash":"620ecf6ab9c4bbf03b51b66217866aa26958f5e9","type":"VIEW","name":"CREDIT_CARD_REFUND","schemaName":"GST","sxml":""}
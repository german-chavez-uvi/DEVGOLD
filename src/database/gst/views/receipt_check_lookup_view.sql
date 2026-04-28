create or replace force editionable view gst.receipt_check_lookup_view (
    receipt_id,
    receipt_batch_id,
    receipt_batch_name,
    receipt_batch_status,
    name_id,
    check_number,
    credit_card_id,
    approval_code,
    approval_amount,
    extended_payment,
    check_date,
    receipt_amount,
    receipt_comment,
    insert_date,
    insert_user,
    update_date,
    update_user,
    currency_code,
    original_amount,
    exchange_rate,
    miscellaneous_receipt,
    reversed_yn,
    receipt_name,
    insert_user_name
) as
    select
        a.receipt_id,
        a.receipt_batch_id,
        d.receipt_batch_name,
        d.receipt_batch_status,
        a.name_id,
        a.check_number,
        a.credit_card_id,
        a.approval_code,
        a.approval_amount,
        a.extended_payment,
        a.check_date,
        a.receipt_amount,
        a.receipt_comment,
        a.insert_date,
        a.insert_user,
        a.update_date,
        a.update_user,
        a.currency_code,
        a.original_amount,
        a.exchange_rate,
        a.miscellaneous_receipt,
        a.reversed_yn,
        nvl(b.company, b.first
                       || ' '
                       || b.last) receipt_name,
        c.username insert_user_name
    from
        gst.receipt_detail       a,
        rsv.name                 b,
        all_users                c,
        gst.receipt_batch_header d
    where
            a.name_id = b.name_id
        and a.receipt_batch_id = d.receipt_batch_id
        and a.insert_user = c.user_id;


-- sqlcl_snapshot {"hash":"d02bc97f4f5052fea9dfe6e888413256eb243edf","type":"VIEW","name":"RECEIPT_CHECK_LOOKUP_VIEW","schemaName":"GST","sxml":""}
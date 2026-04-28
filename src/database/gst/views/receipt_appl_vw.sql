create or replace force editionable view gst.receipt_appl_vw (
    receipt_batch_id,
    receipt_batch_name,
    deal_id,
    receipt_type,
    receipt_batch_status,
    batch_type,
    receipt_id,
    name_id,
    name_code,
    company,
    check_number,
    approval_amount,
    receipt_amount,
    original_amount,
    reversed_yn,
    application_type,
    amount_applied,
    trxcode,
    trxno,
    resv_no,
    book_no,
    external_reference
) as
    select
        h.receipt_batch_id,
        h.receipt_batch_name,
        h.deal_id,
        h.receipt_type,
        h.receipt_batch_status,
        h.batch_type,
        d.receipt_id,
        s.name_id,
        (
            select
                name_code
            from
                name
            where
                name_id = s.name_id
        ) name_code,
        (
            select
                company
            from
                name
            where
                name_id = s.name_id
        ) company,
        d.check_number,
        d.approval_amount,
        d.receipt_amount,
        d.original_amount,
        d.reversed_yn,
        a.application_type,
        a.amount_applied,
        a.trxcode,
        a.trxno,
        a.resv_no,
        (
            select
                book_no
            from
                reservation
            where
                resv_no = a.resv_no
        ) book_no,
        a.external_reference
       -- a.insert_date, a.insert_user,
       -- a.update_date, a.update_user
       -- a.application_comment, d.receipt_comment
    from
        deals                s,
        receipt_batch_header h,
        receipt_detail       d,
        receipt_application  a
    where
            h.receipt_batch_id = d.receipt_batch_id
        and s.deal_id = h.deal_id
        and d.receipt_id = a.receipt_id;


-- sqlcl_snapshot {"hash":"edaa8ab6eb81206f7911257f860f3c7335ac2521","type":"VIEW","name":"RECEIPT_APPL_VW","schemaName":"GST","sxml":""}
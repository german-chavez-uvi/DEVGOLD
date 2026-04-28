create or replace force editionable view gst.whl_trx_detail (
    resort,
    link_no,
    aptrxno,
    parent_resv_no,
    business_date,
    billed_date,
    name_id,
    amount
) as
    select
        max(a.resort)                resort,
        a.link_no,
        a.aptrxno,
        a.parent_resv_no,
        max(a.business_date)         business_date,
        max(a.billed_date)           billed_date,
        max(b.original_book_name_id) name_id,
        sum(a.amount)                amount
    from
        gst.trx_detail  a,
        rsv.reservation b,
        rsv.name        c
    where
            a.parent_link_no = b.resv_no (+)
        and a.bill_to_name_id = c.name_id
        and a.parent_link_type = 'R'
    group by
        a.link_no,
        a.parent_resv_no,
        a.aptrxno;


-- sqlcl_snapshot {"hash":"ac3d72243ea76042909b72eacf3a82cea6954369","type":"VIEW","name":"WHL_TRX_DETAIL","schemaName":"GST","sxml":""}
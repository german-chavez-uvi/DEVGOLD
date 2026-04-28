create or replace force editionable view gst.tst_refunds (
    resort,
    bill_to_id,
    primary_name_id,
    overpaid,
    reserve_begin_date,
    book_no,
    resv_no,
    cancellation_no,
    cancellation_date,
    billing_profile_code,
    transaction_class,
    gl_code,
    gramt,
    comamt
) as
    select
        a.resort,
        b.original_book_name_id     bill_to_id,
        b.primary_name_id,
        sum(f.amount)               overpaid,
        b.reserve_begin_date,
        b.book_no,
        b.resv_no,
        max(b.cancellation_no)      cancellation_no,
        max(b.cancellation_date)    cancellation_date,
        max(d.billing_profile_code) billing_profile_code,
        g.transaction_class,
        max(f.credit_gl_code_id)    gl_code,
        sum(decode(g.trxtype,
                   'COMMISSION',
                   0,
                   'PAYMENT',
                   0,
                   'ADJUST',
                   decode(g.apply_column, 'GROSS', f.amount, 0),
                   f.amount))                  gramt,
        sum(decode(g.trxtype,
                   'COMMISSION',
                   f.amount,
                   'ADJUST',
                   decode(g.apply_column, 'COMMISSION', f.amount, 0),
                   0))                         comamt
    from
        rsv.resort            a,
        rsv.reservation       b,
        rsv.name              d,
        gld.system_parameters e,
        gst.trx_detail        f,
        gst.trx_code          g,
        rsv.reservation       z
    where
            nvl(b.parent_resv_no, -999) = z.resv_no (+)
        and a.resort = b.resort
        and b.type_of_guest = 'G'
        and b.original_book_name_id = d.name_id (+)
        and f.link_type = 'R'
        and b.resv_no = f.link_no
        and g.resort = f.resort
        and g.trxcode = f.trxcode
    group by
        a.resort,
        b.original_book_name_id,
        b.primary_name_id,
        b.reserve_begin_date,
        b.book_no,
        b.resv_no,
        g.transaction_class
    having
        sum(nvl(f.amount, 0)) < 0;


-- sqlcl_snapshot {"hash":"28d4dab799b8c3005dfc2bd151e5fa770e1aefb4","type":"VIEW","name":"TST_REFUNDS","schemaName":"GST","sxml":""}
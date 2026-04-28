create or replace force editionable view gst.new_snapshot_charges (
    link_no,
    class,
    bill_to_name,
    business_date,
    trxcode,
    gross,
    commission,
    payment,
    net
) as
    select
        a.link_no,
        c.transaction_class   class,
        decode(d.company, '', d.first
                              || ' '
                              || d.last, d.company) bill_to_name,
        max(a.business_date)  business_date,
        max(a.trxcode)        trxcode,
        sum(decode(c.trxtype,
                   'CHARGE',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'GROSS', a.amount, 0),
                   0))                   gross,
        sum(decode(c.trxtype,
                   'COMMISSION',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'COMMISSION', a.amount, 0),
                   0))                   commission,
        sum(decode(c.trxtype,
                   'PAYMENT',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'NET', a.amount, 0),
                   0))                   payment,
        sum(a.amount)         net
    from
        gst.trx_detail  a,
        gst.trx_code    c,
        rsv.name        d,
        rsv.reservation e
    where
            a.resort = c.resort
        and a.link_no = e.resv_no
        and e.original_book_name_id = d.name_id
        and a.trxcode = c.trxcode
        and a.link_type = 'R'
    group by
        a.link_no,
        c.transaction_class,
        decode(d.company, '', d.first
                              || ' '
                              || d.last, d.company);


-- sqlcl_snapshot {"hash":"192af22b8ded922e5a2268c8ea23dc40dc12b2d0","type":"VIEW","name":"NEW_SNAPSHOT_CHARGES","schemaName":"GST","sxml":""}
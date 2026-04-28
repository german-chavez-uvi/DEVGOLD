create or replace force editionable view gst.snapshot_charges_woname (
    link_no,
    bill_to_name_id,
    class,
    business_date,
    trxcode,
    gross,
    commission,
    payment,
    net,
    discount
) as
    select
        a.link_no,
        a.bill_to_name_id,
        c.transaction_class                             class,
        max(a.business_date)                            business_date,
        max(a.trxcode)                                  trxcode,
        sum(decode(c.trxtype,
                   'CHARGE',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'GROSS', a.amount, 0),
                   0))                                             gross,
        sum(decode(c.trxtype,
                   'COMMISSION',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'COMMISSION', a.amount, 0),
                   0))                                             commission,
        sum(decode(c.trxtype, 'PAYMENT', a.amount, 0))  payment,
        sum(a.amount)                                   net,
        sum(decode(c.trxtype, 'DISCOUNT', a.amount, 0)) discount
    from
        gst.trx_detail  a,
        gst.trx_code    c,
        rsv.reservation e
    where
            a.resort = c.resort
        and a.link_no = e.resv_no
        and a.trxcode = c.trxcode
        and a.link_type = 'R'
    group by
        a.link_no,
        a.bill_to_name_id,
        c.transaction_class;


-- sqlcl_snapshot {"hash":"994f5079fc58e5e4c8214af55c9048abd12326d0","type":"VIEW","name":"SNAPSHOT_CHARGES_WONAME","schemaName":"GST","sxml":""}
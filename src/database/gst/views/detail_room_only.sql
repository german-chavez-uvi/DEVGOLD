create or replace force editionable view gst.detail_room_only (
    link_no,
    bill_to_name_id,
    class,
    business_date,
    trxcode,
    gross,
    commission,
    payment,
    net
) as
    select
        a.link_no,
        a.bill_to_name_id,
        c.transaction_class                            class,
        max(a.business_date)                           business_date,
        max(a.trxcode)                                 trxcode,
        sum(decode(c.trxtype,
                   'CHARGE',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'GROSS', a.amount, 0),
                   0))                                            gross,
        sum(decode(c.trxtype,
                   'COMMISSION',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'COMMISSION', a.amount, 0),
                   0))                                            commission,
        sum(decode(c.trxtype, 'PAYMENT', a.amount, 0)) payment,
        sum(a.amount)                                  net
    from
        gst.trx_detail  a,
        gst.trx_code    c,
        rsv.reservation e
    where
            a.resort = c.resort
        and a.link_no = e.resv_no
        and a.trxcode = c.trxcode
        and c.transaction_class = 'ROOM'
        and a.link_type = 'R'
    group by
        a.link_no,
        a.bill_to_name_id,
        c.transaction_class;


-- sqlcl_snapshot {"hash":"4ebb62ae25b8e9259cdd177c1dcaf348d3736258","type":"VIEW","name":"DETAIL_ROOM_ONLY","schemaName":"GST","sxml":""}
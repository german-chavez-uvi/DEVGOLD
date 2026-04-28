create or replace force editionable view gst.gold_snapshot_charges_ssg_vw (
    link_no,
    class,
    bill_to_name,
    business_date,
    trxcode,
    gross,
    tax,
    commission,
    payment,
    net,
    discount,
    ssg_discount
) as
    select
        a.link_no,
        c.transaction_class                        class,
        decode(d.company, '', d.first
                              || ' '
                              || d.last, d.company)                      bill_to_name,
        max(a.business_date)                       business_date,
        max(a.trxcode)                             trxcode,
        sum(decode(c.trxtype,
                   'CHARGE',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'GROSS', a.amount, 0),
                   0))                                        gross,
        sum(decode(c.trxtype, 'TAX', a.amount, 0)) tax,
        sum(decode(c.trxtype,
                   'COMMISSION',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'COMMISSION', a.amount, 0),
                   0))                                        commission,
        sum(decode(c.trxtype,
                   'PAYMENT',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'NET', a.amount, 0),
                   0))                                        payment,
        sum(a.amount)                              net,
        ( sum(decode(c.trxtype,
                     'DISCOUNT',
                     a.amount,
                     'ADJUST',
                     decode(c.apply_column, 'DISCOUNT', a.amount, 0),
                     0)) ) - decode(c.transaction_class,
                                    'ROOM',
                                    get_ssg_disc_amount(link_no),
                                    0)                                         discount,
        decode(c.transaction_class,
               'ROOM',
               get_ssg_disc_amount(link_no),
               0)                                  ssg_discount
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
                              || d.last, d.company)
    union all
    select
        a.link_no,
        c.transaction_class                        class,
        decode(d.company, '', d.first
                              || ' '
                              || d.last, d.company)                      bill_to_name,
        max(a.business_date)                       business_date,
        max(a.trxcode)                             trxcode,
        sum(decode(c.trxtype,
                   'CHARGE',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'GROSS', a.amount, 0),
                   0))                                        gross,
        sum(decode(c.trxtype, 'TAX', a.amount, 0)) tax,
        sum(decode(c.trxtype,
                   'COMMISSION',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'COMMISSION', a.amount, 0),
                   0))                                        commission,
        sum(decode(c.trxtype,
                   'PAYMENT',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'NET', a.amount, 0),
                   0))                                        payment,
        sum(a.amount)                              net,
        sum(decode(c.trxtype,
                   'DISCOUNT',
                   a.amount,
                   'ADJUST',
                   decode(c.apply_column, 'DISCOUNT', a.amount, 0),
                   0))                                        discount,
        0                                          ssg_discount
    from
        gst.trx_detail           a,
        gst.trx_code             c,
        rsv.name                 d,
        rsv.special_event_detail e
    where
            a.resort = c.resort
        and a.link_no = e.resv_no
        and e.original_book_name_id = d.name_id
        and e.source like 'WED%'
        and e.first_contact_name_type is not null
        and a.trxcode = c.trxcode
        and a.link_type = 'R'
    group by
        a.link_no,
        c.transaction_class,
        decode(d.company, '', d.first
                              || ' '
                              || d.last, d.company);


-- sqlcl_snapshot {"hash":"30f7ff74217a566574726bc3807d89757df6aea3","type":"VIEW","name":"GOLD_SNAPSHOT_CHARGES_SSG_VW","schemaName":"GST","sxml":""}
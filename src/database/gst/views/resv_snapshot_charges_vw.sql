create or replace force editionable view gst.resv_snapshot_charges_vw (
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
    commission_payback
) as
    select
        a.link_no,
        c.transaction_class  class,
        case
            when d.company is null then
                d.first
                || ' '
                || d.last
            else
                d.company
        end                  bill_to_name,
        max(a.business_date) business_date,
        max(a.trxcode)       trxcode,
        sum(
            case
                when c.trxtype = 'CHARGE' then
                    a.amount
                when c.trxtype = 'ADJUST' then
                        case
                            when c.apply_column = 'GROSS' then
                                a.amount
                            else
                                0
                        end
                else
                    0
            end
        )                    gross,
        sum(
            case
                when c.trxtype = 'TAX' then
                    a.amount
                else
                    0
            end
        )                    tax,
        sum(
            case
                when c.trxtype = 'COMMISSION' then
                    a.amount
                when c.trxtype = 'ADJUST'     then
                        case
                            when c.apply_column = 'COMMISSION' then
                                a.amount
                            else
                                0
                        end
                else
                    0
            end
        )                    commission,
        sum(
            case
                when c.trxtype = 'PAYMENT' then
                    a.amount
                when c.trxtype = 'ADJUST'  then
                        case
                            when c.apply_column = 'NET' then
                                a.amount
                            else
                                0
                        end
                else
                    0
            end
        )                    payment,
        sum(a.amount)        net,
        sum(
            case
                when c.trxtype = 'DISCOUNT' then
                    a.amount
                when c.trxtype = 'ADJUST'   then
                        case
                            when c.apply_column = 'DISCOUNT' then
                                a.amount
                            else
                                0
                        end
                else
                    0
            end
        )                    discount,
        sum(
            case
                when reference = 'COMM-PAYBACK' then
                    a.amount
                else
                    0
            end
        )                    commission_paid
           -- SUBSTR (a.description, INSTR (a.description, '/', -1) + 1, 4) = 'COMM' THEN a.amount ELSE 0 END) commission_paid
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
        case
            when d.company is null then
                    d.first
                    || ' '
                    || d.last
            else
                d.company
        end
    union all
    select
        a.link_no,
        c.transaction_class  class,
        case
            when d.company is null then
                d.first
                || ' '
                || d.last
            else
                d.company
        end                  bill_to_name,
        max(a.business_date) business_date,
        max(a.trxcode)       trxcode,
        sum(
            case
                when c.trxtype = 'CHARGE' then
                    a.amount
                when c.trxtype = 'ADJUST' then
                        case
                            when c.apply_column = 'GROSS' then
                                a.amount
                            else
                                0
                        end
                else
                    0
            end
        )                    gross,
        sum(
            case
                when c.trxtype = 'TAX' then
                    a.amount
                else
                    0
            end
        )                    tax,
        sum(
            case
                when c.trxtype = 'COMMISSION' then
                    a.amount
                when c.trxtype = 'ADJUST'     then
                        case
                            when c.apply_column = 'COMMISSION' then
                                a.amount
                            else
                                0
                        end
                else
                    0
            end
        )                    commission,
        sum(
            case
                when c.trxtype = 'PAYMENT' then
                    a.amount
                when c.trxtype = 'ADJUST'  then
                        case
                            when c.apply_column = 'NET' then
                                a.amount
                            else
                                0
                        end
                else
                    0
            end
        )                    payment,
        sum(a.amount)        net,
        sum(
            case
                when c.trxtype = 'DISCOUNT' then
                    a.amount
                when c.trxtype = 'ADJUST'   then
                        case
                            when c.apply_column = 'DISCOUNT' then
                                a.amount
                            else
                                0
                        end
                else
                    0
            end
        )                    discount,
        sum(
            case
                when reference = 'COMM-PAYBACK' then
                    a.amount
                else
                    0
            end
        )                    commission_paid
            --SUM (CASE WHEN SUBSTR (a.description, INSTR (a.description, '/', -1) + 1, 4) = 'COMM' THEN  a.amount ELSE 0  END) commission_paid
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
        case
            when d.company is null then
                    d.first
                    || ' '
                    || d.last
            else
                d.company
        end;


-- sqlcl_snapshot {"hash":"a37c1e3cd1b805d71d91aa0fe056ca4acbafcadd","type":"VIEW","name":"RESV_SNAPSHOT_CHARGES_VW","schemaName":"GST","sxml":""}
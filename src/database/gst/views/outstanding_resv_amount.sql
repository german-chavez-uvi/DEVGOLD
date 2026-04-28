create or replace force editionable view gst.outstanding_resv_amount (
    resv_no,
    name_id,
    net
) as
    select
        link_no         resv_no,
        bill_to_name_id name_id,
        sum(amount)     net
    from
        gst.trx_detail
    where
        link_type = 'R'
    group by
        link_no,
        bill_to_name_id
    union
    select
        resv_no,
        name_id,
        sum(- amount_applied) net
    from
        gst.receipt_application,
        gst.receipt_detail
    where
            receipt_application.receipt_id = receipt_detail.receipt_id
        and trxno is null
    group by
        resv_no,
        name_id;


-- sqlcl_snapshot {"hash":"da048f82cb699fdde08ca076508fd97aea4d7eb1","type":"VIEW","name":"OUTSTANDING_RESV_AMOUNT","schemaName":"GST","sxml":""}
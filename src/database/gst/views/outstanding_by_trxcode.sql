create or replace force editionable view gst.outstanding_by_trxcode (
    trxcode,
    resv_no,
    name_id,
    net
) as
    select
        trxcode,
        link_no         resv_no,
        bill_to_name_id name_id,
        sum(amount)     net
    from
        gst.trx_detail
    where
        link_type = 'R'
    group by
        trxcode,
        link_no,
        bill_to_name_id
    union
    select
        trxcode,
        resv_no,
        name_id,
        sum(- amount_applied) net
    from
        gst.receipt_application,
        gst.receipt_detail
    where
            receipt_application.receipt_id = receipt_detail.receipt_id
        and trxno is null
        and application_type = 'APPLY'
    group by
        trxcode,
        resv_no,
        name_id;


-- sqlcl_snapshot {"hash":"ff036b9856cf165506874027b45d0fb108a58eb0","type":"VIEW","name":"OUTSTANDING_BY_TRXCODE","schemaName":"GST","sxml":""}
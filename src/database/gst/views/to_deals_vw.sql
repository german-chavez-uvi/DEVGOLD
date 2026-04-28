create or replace force editionable view gst.to_deals_vw (
    deal_id,
    name_id,
    invoice_no,
    deal_type,
    deal_name,
    deal_code,
    effective_date,
    approved_by,
    deal_amount,
    insert_date,
    inactive_date,
    taken_amount,
    pending_amount
) as
    select
        deal_id,
        name_id,
        invoice_no,
        deal_type,
        deal_name,
        deal_code,
        effective_date,
        approved_by,
        deal_amount,
        insert_date,
        inactive_date,
        (
            select
                sum(receipt_amount)
            from
                receipt_batch_header h,
                receipt_detail       d
            where
                    h.receipt_batch_id = d.receipt_batch_id
                and h.deal_id = deals.deal_id
        )  taken_amount,
        deal_amount - nvl((
            select
                sum(receipt_amount)
            from
                receipt_batch_header h,
                receipt_detail       d
            where
                    h.receipt_batch_id = d.receipt_batch_id
                and h.deal_id = deals.deal_id
        ),
                          0) pending_amount
    from
        deals;


-- sqlcl_snapshot {"hash":"e052a6d10e3e425c352915956e046b461ed8ca48","type":"VIEW","name":"TO_DEALS_VW","schemaName":"GST","sxml":""}
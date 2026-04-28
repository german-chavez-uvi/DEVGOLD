create or replace force editionable view gst.summary_of_promotion (
    link_no,
    promotion_amount
) as
    select
        link_no,
        sum(nvl(amount, 0)) promotion_amount
    from
        gst.trx_detail
    where
        trxcode = 'PROMO'
        or trxcode = 'MISC-PROMO'
    group by
        link_no;


-- sqlcl_snapshot {"hash":"65df82455b802730568ba857a729890ce4e71428","type":"VIEW","name":"SUMMARY_OF_PROMOTION","schemaName":"GST","sxml":""}
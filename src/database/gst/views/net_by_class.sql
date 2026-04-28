create or replace force editionable view gst.net_by_class (
    resv_no,
    class,
    net_amount
) as
    select
        a.link_no     resv_no,
        a.class       class,
        sum(a.amount) net_amount
    from
        gst.trx_detail a
    group by
        link_no,
        class;


-- sqlcl_snapshot {"hash":"6fca8388fdb3de3ffc47d5f2726b30d73e19d624","type":"VIEW","name":"NET_BY_CLASS","schemaName":"GST","sxml":""}
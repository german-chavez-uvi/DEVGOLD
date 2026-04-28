alter table gst.po_detail
    add
        foreign key ( subaccount )
            references gst.subaccount ( subaccount )
        enable;


-- sqlcl_snapshot {"hash":"f84fe3f258f77418c0f03e3e617e2a205d8386f8","type":"REF_CONSTRAINT","name":"PO_DETAIL.GST.SUBACCOUNT","schemaName":"GST","sxml":""}
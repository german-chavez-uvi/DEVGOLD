alter table gst.po_detail
    add
        foreign key ( po_header_id )
            references gst.po_header ( po_header_id )
        enable;


-- sqlcl_snapshot {"hash":"93b2e67a1e7ed1e546176b4104de314385a08a63","type":"REF_CONSTRAINT","name":"PO_DETAIL.GST.PO_HEADER","schemaName":"GST","sxml":""}
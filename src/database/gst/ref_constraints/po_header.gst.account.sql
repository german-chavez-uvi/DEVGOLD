alter table gst.po_header
    add
        foreign key ( account )
            references gst.account ( account )
        enable;


-- sqlcl_snapshot {"hash":"fd6d87f3f6f5fcfbcbf886c433a1bf38cd714cf3","type":"REF_CONSTRAINT","name":"PO_HEADER.GST.ACCOUNT","schemaName":"GST","sxml":""}
alter table gst.po_header
    add
        foreign key ( po_company_id )
            references gst.po_company ( po_company_id )
        enable;


-- sqlcl_snapshot {"hash":"fc31e8038bfc23fd28324191ed9f416c2e4fdd63","type":"REF_CONSTRAINT","name":"PO_HEADER.GST.PO_COMPANY","schemaName":"GST","sxml":""}
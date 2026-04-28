alter table gst.po_header
    add
        foreign key ( po_company_site_id )
            references gst.po_company_site ( po_company_site_id )
        enable;


-- sqlcl_snapshot {"hash":"f2137f34e17772e2e3ba051efb61dfcfcfcd69ba","type":"REF_CONSTRAINT","name":"PO_HEADER.GST.PO_COMPANY_SITE","schemaName":"GST","sxml":""}
alter table gst.po_company_site
    add
        foreign key ( po_company_id )
            references gst.po_company ( po_company_id )
        enable;


-- sqlcl_snapshot {"hash":"452b0c898e30c2c41dfd1c29fdd99bda284248eb","type":"REF_CONSTRAINT","name":"PO_COMPANY_SITE.GST.PO_COMPANY","schemaName":"GST","sxml":""}
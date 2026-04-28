alter table gst.subaccount
    add
        foreign key ( account )
            references gst.account ( account )
        enable;


-- sqlcl_snapshot {"hash":"b39b442fbb3ec3620ad1006e76ab10f207d4cfd6","type":"REF_CONSTRAINT","name":"SUBACCOUNT.GST.ACCOUNT","schemaName":"GST","sxml":""}
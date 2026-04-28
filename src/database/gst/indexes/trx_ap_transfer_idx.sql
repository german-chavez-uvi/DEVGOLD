create unique index gst.trx_ap_transfer_idx on
    gst.trx_ap_transfer (
        resort,
        trxcode
    );


-- sqlcl_snapshot {"hash":"cdb5a9e91841508916f3df7aaf7deebd8b1819c6","type":"INDEX","name":"TRX_AP_TRANSFER_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>GST</SCHEMA>\n   <NAME>TRX_AP_TRANSFER_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>TRX_AP_TRANSFER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RESORT</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TRXCODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
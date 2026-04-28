create index gst.receipt_batch_header_01 on
    gst.receipt_batch_header (
        deposit_date
    );


-- sqlcl_snapshot {"hash":"f73e75d9a19a8449117bb554aad1d793ff49bbc9","type":"INDEX","name":"RECEIPT_BATCH_HEADER_01","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_BATCH_HEADER_01</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_BATCH_HEADER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DEPOSIT_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
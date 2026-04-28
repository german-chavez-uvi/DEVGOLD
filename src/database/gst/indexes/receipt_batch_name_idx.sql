create unique index gst.receipt_batch_name_idx on
    gst.receipt_batch_header (
        receipt_batch_name
    );


-- sqlcl_snapshot {"hash":"358ea9c3134ea0e026a8f1ee1a2c60379bdf9eeb","type":"INDEX","name":"RECEIPT_BATCH_NAME_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_BATCH_NAME_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_BATCH_HEADER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RECEIPT_BATCH_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
create index gst.receipt_detail_batch_idx on
    gst.receipt_detail (
        receipt_batch_id
    );


-- sqlcl_snapshot {"hash":"f12d2c2d6f6930e528219f84e446b9ca04bf18bc","type":"INDEX","name":"RECEIPT_DETAIL_BATCH_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_DETAIL_BATCH_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RECEIPT_BATCH_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
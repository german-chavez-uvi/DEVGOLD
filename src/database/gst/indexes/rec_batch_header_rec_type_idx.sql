create index gst.rec_batch_header_rec_type_idx on
    gst.receipt_batch_header (
        receipt_type
    );


-- sqlcl_snapshot {"hash":"9b81797629f6854eafe33b53978559115f430985","type":"INDEX","name":"REC_BATCH_HEADER_REC_TYPE_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>REC_BATCH_HEADER_REC_TYPE_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_BATCH_HEADER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RECEIPT_TYPE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
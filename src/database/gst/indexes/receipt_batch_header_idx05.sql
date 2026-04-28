create index gst.receipt_batch_header_idx05 on
    gst.receipt_batch_header (
        deal_id
    );


-- sqlcl_snapshot {"hash":"21f704983d3c12ab4a84218fbebc4f201d05b60a","type":"INDEX","name":"RECEIPT_BATCH_HEADER_IDX05","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_BATCH_HEADER_IDX05</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_BATCH_HEADER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DEAL_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
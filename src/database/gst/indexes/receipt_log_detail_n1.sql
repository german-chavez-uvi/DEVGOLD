create index gst.receipt_log_detail_n1 on
    gst.receipt_log_detail (
        receipt_log_header_id
    );


-- sqlcl_snapshot {"hash":"c8c0b11aba1d48c08ffaa84e1872b2876727ddbf","type":"INDEX","name":"RECEIPT_LOG_DETAIL_N1","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_LOG_DETAIL_N1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_LOG_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RECEIPT_LOG_HEADER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
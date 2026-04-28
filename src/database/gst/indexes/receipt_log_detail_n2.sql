create index gst.receipt_log_detail_n2 on
    gst.receipt_log_detail (
        receipt_reference
    );


-- sqlcl_snapshot {"hash":"472dc4a57e09f961c0dfa37922e26e59dd566e87","type":"INDEX","name":"RECEIPT_LOG_DETAIL_N2","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_LOG_DETAIL_N2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_LOG_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RECEIPT_REFERENCE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
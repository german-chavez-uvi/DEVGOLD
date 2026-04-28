create index gst.receipt_log_detail_n3 on
    gst.receipt_log_detail (
        name_on_check
    );


-- sqlcl_snapshot {"hash":"ba288322145c8ad93c12c27d6976f96b87d4d1b1","type":"INDEX","name":"RECEIPT_LOG_DETAIL_N3","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_LOG_DETAIL_N3</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_LOG_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NAME_ON_CHECK</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
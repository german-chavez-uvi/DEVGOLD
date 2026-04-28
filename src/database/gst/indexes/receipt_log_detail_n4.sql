create index gst.receipt_log_detail_n4 on
    gst.receipt_log_detail (
        original_amount
    );


-- sqlcl_snapshot {"hash":"65cb9c3387eb2d677a9ef408ad1ce5631ef85e9f","type":"INDEX","name":"RECEIPT_LOG_DETAIL_N4","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_LOG_DETAIL_N4</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_LOG_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ORIGINAL_AMOUNT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
create index gst.receipt_log_detail_n5 on
    gst.receipt_log_detail (
        receipt_amount
    );


-- sqlcl_snapshot {"hash":"a62156736c6e7312c4c9b484907e61d20e619705","type":"INDEX","name":"RECEIPT_LOG_DETAIL_N5","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_LOG_DETAIL_N5</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_LOG_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RECEIPT_AMOUNT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
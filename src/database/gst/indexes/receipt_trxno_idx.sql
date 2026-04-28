create index gst.receipt_trxno_idx on
    gst.receipt_application (
        trxno
    );


-- sqlcl_snapshot {"hash":"3fad8004243f770dccbde467dbb4f75a80ceca16","type":"INDEX","name":"RECEIPT_TRXNO_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_TRXNO_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_APPLICATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TRXNO</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
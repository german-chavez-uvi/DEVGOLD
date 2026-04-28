create index gst.receipt_application_n3 on
    gst.receipt_application (
        offset_apply_id
    );


-- sqlcl_snapshot {"hash":"c8012c34decac9cdc1ac2ca2edec92f689b11cd1","type":"INDEX","name":"RECEIPT_APPLICATION_N3","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_APPLICATION_N3</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_APPLICATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OFFSET_APPLY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
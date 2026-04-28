create index gst.batch_refunds_index1 on
    gst.batch_refunds (
        resort
    );


-- sqlcl_snapshot {"hash":"f0a3fe99e78f60a4e6ce0f795733964fa7750d79","type":"INDEX","name":"BATCH_REFUNDS_INDEX1","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>BATCH_REFUNDS_INDEX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>BATCH_REFUNDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RESORT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
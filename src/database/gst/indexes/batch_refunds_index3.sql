create index gst.batch_refunds_index3 on
    gst.batch_refunds (
        cancellation_date
    );


-- sqlcl_snapshot {"hash":"41bad82e97a63d6b33132ef5ad1e41f7e2fc3009","type":"INDEX","name":"BATCH_REFUNDS_INDEX3","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>BATCH_REFUNDS_INDEX3</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>BATCH_REFUNDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CANCELLATION_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
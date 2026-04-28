create index gst.batch_refunds_index2 on
    gst.batch_refunds (
        reserve_begin_date
    );


-- sqlcl_snapshot {"hash":"351a8a9373d1911a44edcc81bcff60b32adc572f","type":"INDEX","name":"BATCH_REFUNDS_INDEX2","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>BATCH_REFUNDS_INDEX2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>BATCH_REFUNDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RESERVE_BEGIN_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
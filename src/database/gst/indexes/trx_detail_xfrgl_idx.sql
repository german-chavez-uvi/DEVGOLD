create index gst.trx_detail_xfrgl_idx on
    gst.trx_detail (
        gl_int_flag
    );


-- sqlcl_snapshot {"hash":"ba0a7edc75eef0b7509f65a275c66af9a5380426","type":"INDEX","name":"TRX_DETAIL_XFRGL_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>TRX_DETAIL_XFRGL_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>TRX_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GL_INT_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
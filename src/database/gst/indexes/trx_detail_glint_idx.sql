create index gst.trx_detail_glint_idx on
    gst.trx_detail (
        interface_id
    );


-- sqlcl_snapshot {"hash":"bdd8bc3b91bd0a8c288c35392e4ba1df57f4ef16","type":"INDEX","name":"TRX_DETAIL_GLINT_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>TRX_DETAIL_GLINT_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>TRX_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INTERFACE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
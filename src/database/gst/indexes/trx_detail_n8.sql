create index gst.trx_detail_n8 on
    gst.trx_detail (
        template_parent_trxno
    );


-- sqlcl_snapshot {"hash":"e66585aee65338e4a683e1bbfc50c50d4db42ba0","type":"INDEX","name":"TRX_DETAIL_N8","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>TRX_DETAIL_N8</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>TRX_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TEMPLATE_PARENT_TRXNO</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
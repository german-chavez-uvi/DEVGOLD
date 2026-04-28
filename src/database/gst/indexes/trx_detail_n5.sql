create index gst.trx_detail_n5 on
    gst.trx_detail (
        parent_trxno
    );


-- sqlcl_snapshot {"hash":"6fec1266dd5d89739feaa5a6790ba2cde489039d","type":"INDEX","name":"TRX_DETAIL_N5","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>TRX_DETAIL_N5</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>TRX_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PARENT_TRXNO</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
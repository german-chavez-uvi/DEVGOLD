create index gst.trx_detail_parent_idx on
    gst.trx_detail (
        parent_resv_no
    );


-- sqlcl_snapshot {"hash":"a73131798c600f7f34c268226f71e637cc7bbf6f","type":"INDEX","name":"TRX_DETAIL_PARENT_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>TRX_DETAIL_PARENT_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>TRX_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PARENT_RESV_NO</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
create index gst.trx_detail_link_no_idx on
    gst.trx_detail (
        link_no,
        link_type
    );


-- sqlcl_snapshot {"hash":"b7f7e9e2a1979e7acdf53444eadea1d842c57781","type":"INDEX","name":"TRX_DETAIL_LINK_NO_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>TRX_DETAIL_LINK_NO_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>TRX_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LINK_NO</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LINK_TYPE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
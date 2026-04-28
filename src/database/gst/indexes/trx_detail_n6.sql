create index gst.trx_detail_n6 on
    gst.trx_detail (
        special_event_detail_id
    );


-- sqlcl_snapshot {"hash":"a91f12db17f0216365e0075fcc341f0e9dd3de9b","type":"INDEX","name":"TRX_DETAIL_N6","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>TRX_DETAIL_N6</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>TRX_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SPECIAL_EVENT_DETAIL_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
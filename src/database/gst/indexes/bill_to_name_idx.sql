create index gst.bill_to_name_idx on
    gst.trx_detail (
        bill_to_name_id
    );


-- sqlcl_snapshot {"hash":"28b192a7800370575664a3a89d5f591ef63dbf47","type":"INDEX","name":"BILL_TO_NAME_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>BILL_TO_NAME_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>TRX_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>BILL_TO_NAME_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
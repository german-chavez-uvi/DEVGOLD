create index gst.cleve_temp_idx on
    gst.receipt_application (
        insert_date
    );


-- sqlcl_snapshot {"hash":"fc270d56e42780c84a9af3d761db573b8d6e0f9b","type":"INDEX","name":"CLEVE_TEMP_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>CLEVE_TEMP_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_APPLICATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INSERT_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
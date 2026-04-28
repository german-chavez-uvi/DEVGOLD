create index gld.request_status_idx on
    gld.request (
        completion_status,
        requested_start
    );


-- sqlcl_snapshot {"hash":"788d54cdc7a72720fffbf4f0f7df7d86db915e46","type":"INDEX","name":"REQUEST_STATUS_IDX","schemaName":"GLD","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>REQUEST_STATUS_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GLD</SCHEMA>\n         <NAME>REQUEST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COMPLETION_STATUS</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REQUESTED_START</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
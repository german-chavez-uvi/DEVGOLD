create index gld.request_hist_insert_ind on
    gld.request_history (
        insert_date
    );


-- sqlcl_snapshot {"hash":"9bd53cc7f82f9cc89b865d37f247d1183a01ab2f","type":"INDEX","name":"REQUEST_HIST_INSERT_IND","schemaName":"GLD","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>REQUEST_HIST_INSERT_IND</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GLD</SCHEMA>\n         <NAME>REQUEST_HISTORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INSERT_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
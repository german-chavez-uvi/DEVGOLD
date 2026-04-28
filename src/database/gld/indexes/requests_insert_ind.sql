create index gld.requests_insert_ind on
    gld.request (
        insert_date
    );


-- sqlcl_snapshot {"hash":"9daf12e026a4d22ca5cf65acfd19f4cb277dbd8f","type":"INDEX","name":"REQUESTS_INSERT_IND","schemaName":"GLD","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>REQUESTS_INSERT_IND</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GLD</SCHEMA>\n         <NAME>REQUEST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INSERT_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
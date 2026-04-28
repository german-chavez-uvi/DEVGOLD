create unique index gld.request2x on
    gld.request_history (
        requestid
    );


-- sqlcl_snapshot {"hash":"753fa80522d7377b831640f544434cad4f2601b8","type":"INDEX","name":"REQUEST2X","schemaName":"GLD","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>REQUEST2X</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GLD</SCHEMA>\n         <NAME>REQUEST_HISTORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REQUESTID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
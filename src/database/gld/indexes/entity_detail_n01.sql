create index gld.entity_detail_n01 on
    gld.entity_detail (
        attribute_code
    );


-- sqlcl_snapshot {"hash":"def3b1c9a3eda4074e965cfe7424502ef926dae0","type":"INDEX","name":"ENTITY_DETAIL_N01","schemaName":"GLD","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>ENTITY_DETAIL_N01</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GLD</SCHEMA>\n         <NAME>ENTITY_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ATTRIBUTE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
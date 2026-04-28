create index gld.profile_value2_idx on
    gld.profile_value (
        scope_code,
        scope_value
    );


-- sqlcl_snapshot {"hash":"88b12cefc6470645eb79efabd390a5d841e3b60f","type":"INDEX","name":"PROFILE_VALUE2_IDX","schemaName":"GLD","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>PROFILE_VALUE2_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GLD</SCHEMA>\n         <NAME>PROFILE_VALUE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SCOPE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SCOPE_VALUE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
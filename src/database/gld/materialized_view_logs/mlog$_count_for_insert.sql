create materialized view log on gld.count_for_insert with
    primary key,
    rowid
    excluding new values;


-- sqlcl_snapshot {"hash":"a7c5b61eac91e2bec00fc5fe4d2800af439bd675","type":"MATERIALIZED_VIEW_LOG","name":"MLOG$_COUNT_FOR_INSERT","schemaName":"GLD","sxml":"\n  <MATERIALIZED_VIEW_LOG xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <ON_TABLE>\n      <SCHEMA>GLD</SCHEMA>\n      <NAME>COUNT_FOR_INSERT</NAME>\n   </ON_TABLE>\n   <RECORDS>\n      <PRIMARY_KEY></PRIMARY_KEY>\n      <ROWID></ROWID>\n   </RECORDS>\n   <EXCLUDING_NEW_VALUES></EXCLUDING_NEW_VALUES>\n</MATERIALIZED_VIEW_LOG>"}
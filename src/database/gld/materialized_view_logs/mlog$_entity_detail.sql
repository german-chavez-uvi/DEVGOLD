create materialized view log on gld.entity_detail with
    primary key,
    rowid
    including new values;


-- sqlcl_snapshot {"hash":"c69a7a84579023b444948e926963f0716ec2eb11","type":"MATERIALIZED_VIEW_LOG","name":"MLOG$_ENTITY_DETAIL","schemaName":"GLD","sxml":"\n  <MATERIALIZED_VIEW_LOG xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <ON_TABLE>\n      <SCHEMA>GLD</SCHEMA>\n      <NAME>ENTITY_DETAIL</NAME>\n   </ON_TABLE>\n   <RECORDS>\n      <PRIMARY_KEY></PRIMARY_KEY>\n      <ROWID></ROWID>\n   </RECORDS>\n   <INCLUDING_NEW_VALUES></INCLUDING_NEW_VALUES>\n</MATERIALIZED_VIEW_LOG>"}
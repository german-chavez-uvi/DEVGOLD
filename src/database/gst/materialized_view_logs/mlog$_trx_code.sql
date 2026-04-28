create materialized view log on gst.trx_code with
    primary key,
    rowid
    including new values;


-- sqlcl_snapshot {"hash":"cd0f55e81c3ed45162acc38358f374786d4cb2d6","type":"MATERIALIZED_VIEW_LOG","name":"MLOG$_TRX_CODE","schemaName":"GST","sxml":"\n  <MATERIALIZED_VIEW_LOG xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <ON_TABLE>\n      <SCHEMA>GST</SCHEMA>\n      <NAME>TRX_CODE</NAME>\n   </ON_TABLE>\n   <RECORDS>\n      <PRIMARY_KEY></PRIMARY_KEY>\n      <ROWID></ROWID>\n   </RECORDS>\n   <INCLUDING_NEW_VALUES></INCLUDING_NEW_VALUES>\n</MATERIALIZED_VIEW_LOG>"}
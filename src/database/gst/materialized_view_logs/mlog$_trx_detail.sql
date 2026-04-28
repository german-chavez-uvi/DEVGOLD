create materialized view log on gst.trx_detail with
    rowid
    excluding new values;


-- sqlcl_snapshot {"hash":"be3ad98915e7dcdb0ddfb80c2d12cf8701eb522f","type":"MATERIALIZED_VIEW_LOG","name":"MLOG$_TRX_DETAIL","schemaName":"GST","sxml":"\n  <MATERIALIZED_VIEW_LOG xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <ON_TABLE>\n      <SCHEMA>GST</SCHEMA>\n      <NAME>TRX_DETAIL</NAME>\n   </ON_TABLE>\n   <RECORDS>\n      <ROWID></ROWID>\n   </RECORDS>\n   <EXCLUDING_NEW_VALUES></EXCLUDING_NEW_VALUES>\n</MATERIALIZED_VIEW_LOG>"}
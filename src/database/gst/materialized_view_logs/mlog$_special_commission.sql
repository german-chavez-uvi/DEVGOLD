create materialized view log on gst.special_commission with
    primary key
    excluding new values;


-- sqlcl_snapshot {"hash":"063e47f11161f5da1bd1e893851dfd3317c82673","type":"MATERIALIZED_VIEW_LOG","name":"MLOG$_SPECIAL_COMMISSION","schemaName":"GST","sxml":"\n  <MATERIALIZED_VIEW_LOG xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <ON_TABLE>\n      <SCHEMA>GST</SCHEMA>\n      <NAME>SPECIAL_COMMISSION</NAME>\n   </ON_TABLE>\n   <RECORDS>\n      <PRIMARY_KEY></PRIMARY_KEY>\n   </RECORDS>\n   <EXCLUDING_NEW_VALUES></EXCLUDING_NEW_VALUES>\n</MATERIALIZED_VIEW_LOG>"}
create materialized view log on gst.commission with
    primary key
    excluding new values;


-- sqlcl_snapshot {"hash":"144330d5c8f9568bac0c24b9edfb03108b84798a","type":"MATERIALIZED_VIEW_LOG","name":"MLOG$_COMMISSION","schemaName":"GST","sxml":"\n  <MATERIALIZED_VIEW_LOG xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <ON_TABLE>\n      <SCHEMA>GST</SCHEMA>\n      <NAME>COMMISSION</NAME>\n   </ON_TABLE>\n   <RECORDS>\n      <PRIMARY_KEY></PRIMARY_KEY>\n   </RECORDS>\n   <EXCLUDING_NEW_VALUES></EXCLUDING_NEW_VALUES>\n</MATERIALIZED_VIEW_LOG>"}
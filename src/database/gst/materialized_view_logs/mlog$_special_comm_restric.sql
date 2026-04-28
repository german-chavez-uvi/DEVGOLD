create materialized view log on gst.special_comm_restriction with
    primary key
    excluding new values;


-- sqlcl_snapshot {"hash":"b82bc17fec937ec7944ff824c253f42453d8344e","type":"MATERIALIZED_VIEW_LOG","name":"MLOG$_SPECIAL_COMM_RESTRIC","schemaName":"GST","sxml":"\n  <MATERIALIZED_VIEW_LOG xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <ON_TABLE>\n      <SCHEMA>GST</SCHEMA>\n      <NAME>SPECIAL_COMM_RESTRICTION</NAME>\n   </ON_TABLE>\n   <RECORDS>\n      <PRIMARY_KEY></PRIMARY_KEY>\n   </RECORDS>\n   <EXCLUDING_NEW_VALUES></EXCLUDING_NEW_VALUES>\n</MATERIALIZED_VIEW_LOG>"}
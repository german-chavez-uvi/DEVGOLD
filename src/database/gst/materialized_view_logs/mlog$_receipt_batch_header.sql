create materialized view log on gst.receipt_batch_header with
    primary key
    excluding new values;


-- sqlcl_snapshot {"hash":"71d91b3b2bce6aca5bded7adf28651ff6cd50d85","type":"MATERIALIZED_VIEW_LOG","name":"MLOG$_RECEIPT_BATCH_HEADER","schemaName":"GST","sxml":"\n  <MATERIALIZED_VIEW_LOG xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <ON_TABLE>\n      <SCHEMA>GST</SCHEMA>\n      <NAME>RECEIPT_BATCH_HEADER</NAME>\n   </ON_TABLE>\n   <RECORDS>\n      <PRIMARY_KEY></PRIMARY_KEY>\n   </RECORDS>\n   <EXCLUDING_NEW_VALUES></EXCLUDING_NEW_VALUES>\n</MATERIALIZED_VIEW_LOG>"}
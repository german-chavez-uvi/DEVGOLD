create sequence gst.foreign_currency_id_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache
20 noorder nocycle nokeep global;


-- sqlcl_snapshot {"hash":"f7aa8f7f533a9c03b654ce66257e2b4e09eae5e8","type":"SEQUENCE","name":"FOREIGN_CURRENCY_ID_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>FOREIGN_CURRENCY_ID_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
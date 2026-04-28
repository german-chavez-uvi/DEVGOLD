create sequence gst.deals_id_seq minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep global;


-- sqlcl_snapshot {"hash":"a5e60760cfbf95be55a6f60fba5b05b1424e7f52","type":"SEQUENCE","name":"DEALS_ID_SEQ","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>DEALS_ID_SEQ</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>0</CACHE>\n</SEQUENCE>"}
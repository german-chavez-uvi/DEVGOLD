create sequence gst.receipt_batch_id_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache 20
noorder nocycle nokeep global;


-- sqlcl_snapshot {"hash":"c1cce973c921a33d472403e2199a4212f8e2e437","type":"SEQUENCE","name":"RECEIPT_BATCH_ID_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_BATCH_ID_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
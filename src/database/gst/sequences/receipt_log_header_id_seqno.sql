create sequence gst.receipt_log_header_id_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache
20 noorder nocycle nokeep global;


-- sqlcl_snapshot {"hash":"b970fb76f8ab11d190d1b7a495d677dcd8936503","type":"SEQUENCE","name":"RECEIPT_LOG_HEADER_ID_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_LOG_HEADER_ID_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
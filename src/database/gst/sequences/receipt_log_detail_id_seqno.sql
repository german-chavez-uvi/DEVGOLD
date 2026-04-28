create sequence gst.receipt_log_detail_id_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache
20 noorder nocycle nokeep global;


-- sqlcl_snapshot {"hash":"a52ae42678614be0b5f52304befa667a3bd76919","type":"SEQUENCE","name":"RECEIPT_LOG_DETAIL_ID_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_LOG_DETAIL_ID_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
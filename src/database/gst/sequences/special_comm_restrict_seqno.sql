create sequence gst.special_comm_restrict_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache
20 noorder nocycle nokeep global;


-- sqlcl_snapshot {"hash":"1ec1bcaae81032863c46609892efe391af437871","type":"SEQUENCE","name":"SPECIAL_COMM_RESTRICT_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>SPECIAL_COMM_RESTRICT_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
create sequence gld.checklist_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache 20 noorder
nocycle nokeep global;


-- sqlcl_snapshot {"hash":"01a19826bff62b7cb1cd10f5d0a8ef2d23ab8914","type":"SEQUENCE","name":"CHECKLIST_SEQNO","schemaName":"GLD","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>CHECKLIST_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
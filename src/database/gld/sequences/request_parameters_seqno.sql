create sequence gld.request_parameters_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache 20
noorder nocycle nokeep global;


-- sqlcl_snapshot {"hash":"0b0fdccacde1e1d8036d48157c4e92a4f7192408","type":"SEQUENCE","name":"REQUEST_PARAMETERS_SEQNO","schemaName":"GLD","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>REQUEST_PARAMETERS_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
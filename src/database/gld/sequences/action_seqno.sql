create sequence gld.action_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache 20 noorder nocycle
nokeep global;


-- sqlcl_snapshot {"hash":"7bb46dfc5f1072dd59b3d9f6a6972b90dcc2fe7b","type":"SEQUENCE","name":"ACTION_SEQNO","schemaName":"GLD","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>ACTION_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
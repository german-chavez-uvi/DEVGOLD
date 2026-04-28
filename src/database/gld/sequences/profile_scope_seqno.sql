create sequence gld.profile_scope_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache 20 noorder
nocycle nokeep global;


-- sqlcl_snapshot {"hash":"638510b3cbbd8df6aae82a0a24dcffef080a53c1","type":"SEQUENCE","name":"PROFILE_SCOPE_SEQNO","schemaName":"GLD","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>PROFILE_SCOPE_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
create sequence gst.comm_audit_id_seq minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep global;


-- sqlcl_snapshot {"hash":"45457188a5abe5ea2d360814d488a7a93226f9d3","type":"SEQUENCE","name":"COMM_AUDIT_ID_SEQ","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>COMM_AUDIT_ID_SEQ</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>0</CACHE>\n</SEQUENCE>"}
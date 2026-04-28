create sequence gst.apply_id_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache 20 noorder
nocycle nokeep global;


-- sqlcl_snapshot {"hash":"b7a631bb1a0210726ffb995a4b3e3d56762b1bfc","type":"SEQUENCE","name":"APPLY_ID_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>APPLY_ID_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
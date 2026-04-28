create sequence gst.po_detail_seqno minvalue 1 maxvalue 9999999 increment by 1 /* start with n */ cache 20 noorder nocycle nokeep global
;


-- sqlcl_snapshot {"hash":"4846a60ebc5412e22a873b331585ad4905496a40","type":"SEQUENCE","name":"PO_DETAIL_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>PO_DETAIL_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>9999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
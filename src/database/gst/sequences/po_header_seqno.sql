create sequence gst.po_header_seqno minvalue 1 maxvalue 9999999 increment by 1 /* start with n */ cache 20 noorder nocycle nokeep global
;


-- sqlcl_snapshot {"hash":"2c7aefd7da190eb12d019762cbaecabe49c657ae","type":"SEQUENCE","name":"PO_HEADER_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>PO_HEADER_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>9999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
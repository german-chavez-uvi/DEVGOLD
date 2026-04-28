create sequence gst.po_company_seqno minvalue 1 maxvalue 99999 increment by 1 /* start with n */ cache 20 noorder nocycle nokeep global
;


-- sqlcl_snapshot {"hash":"400573fa011b638816e762d2bcbb142979eb6f48","type":"SEQUENCE","name":"PO_COMPANY_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>PO_COMPANY_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>99999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
create sequence gst.po_number_seqno minvalue 1 maxvalue 9999 increment by 1 /* start with n */ cache 20 noorder cycle nokeep global;


-- sqlcl_snapshot {"hash":"e1e68a717c2ce443ec5476fbeca1d3f47519fa39","type":"SEQUENCE","name":"PO_NUMBER_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>PO_NUMBER_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>9999</MAXVALUE>\n   <CYCLE></CYCLE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
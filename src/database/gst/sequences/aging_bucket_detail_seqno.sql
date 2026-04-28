create sequence gst.aging_bucket_detail_seqno minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ cache
20 noorder nocycle nokeep global;


-- sqlcl_snapshot {"hash":"1401c2ad068fcf0e9340b27a2a5999ca0a705208","type":"SEQUENCE","name":"AGING_BUCKET_DETAIL_SEQNO","schemaName":"GST","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>AGING_BUCKET_DETAIL_SEQNO</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>20</CACHE>\n</SEQUENCE>"}
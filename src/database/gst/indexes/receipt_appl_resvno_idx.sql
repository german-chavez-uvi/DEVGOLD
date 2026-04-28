create index gst.receipt_appl_resvno_idx on
    gst.receipt_application (
        resv_no
    );


-- sqlcl_snapshot {"hash":"106b755425e0361456d08703feac7584f6202f65","type":"INDEX","name":"RECEIPT_APPL_RESVNO_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_APPL_RESVNO_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_APPLICATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RESV_NO</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
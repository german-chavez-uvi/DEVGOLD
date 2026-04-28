create index gst.credit_card_number_idx on
    gst.receipt_detail (
        credit_card_id
    );


-- sqlcl_snapshot {"hash":"46f4525f012e3299066940f0452a3d1d8cc01830","type":"INDEX","name":"CREDIT_CARD_NUMBER_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>CREDIT_CARD_NUMBER_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CREDIT_CARD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
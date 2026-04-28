create index gst.receipt_appl_billto_idx on
    gst.receipt_application (
        bill_to_name_id
    );


-- sqlcl_snapshot {"hash":"aa54e3572cb156930b381854878801323663ce53","type":"INDEX","name":"RECEIPT_APPL_BILLTO_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>RECEIPT_APPL_BILLTO_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>RECEIPT_APPLICATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>BILL_TO_NAME_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
create index gst.special_comm_restriction_idx1 on
    gst.special_comm_restriction (
        transaction_class,
        name_type,
        name_code
    );


-- sqlcl_snapshot {"hash":"6dd7821672ab2d7055f0e51d7516f2cd0e99e5c7","type":"INDEX","name":"SPECIAL_COMM_RESTRICTION_IDX1","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>SPECIAL_COMM_RESTRICTION_IDX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>SPECIAL_COMM_RESTRICTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TRANSACTION_CLASS</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>NAME_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>NAME_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
create unique index gst.default_commission_idx on
    gst.default_commission (
        transaction_class,
        commission_code,
        name_type
    );


-- sqlcl_snapshot {"hash":"bb9ba153c6e4949956bb5ccca2d0e87dcf8a0616","type":"INDEX","name":"DEFAULT_COMMISSION_IDX","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>GST</SCHEMA>\n   <NAME>DEFAULT_COMMISSION_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>DEFAULT_COMMISSION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TRANSACTION_CLASS</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>COMMISSION_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>NAME_TYPE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
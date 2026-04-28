create unique index gld.report_parameters_idx on
    gld.report_parameters (
        application,
        reportid,
        parameter_id,
        parameter_seqno
    );


-- sqlcl_snapshot {"hash":"3e498b8bef8d86acbc17e1866a781dc19599039d","type":"INDEX","name":"REPORT_PARAMETERS_IDX","schemaName":"GLD","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>REPORT_PARAMETERS_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GLD</SCHEMA>\n         <NAME>REPORT_PARAMETERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>APPLICATION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REPORTID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PARAMETER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PARAMETER_SEQNO</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
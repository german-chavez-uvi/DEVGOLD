create index gld.report_def_reportid_ind on
    gld.report_definition (
        reportid
    );


-- sqlcl_snapshot {"hash":"6722d580629478801803b129d3366852c17bc2ff","type":"INDEX","name":"REPORT_DEF_REPORTID_IND","schemaName":"GLD","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>REPORT_DEF_REPORTID_IND</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GLD</SCHEMA>\n         <NAME>REPORT_DEFINITION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REPORTID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
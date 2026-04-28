create unique index gld.procedure_help_file_idx on
    gld.procedure_help_header (
        filename
    );


-- sqlcl_snapshot {"hash":"cd49cf9b9bea7e9e1d46a74c9f364966c4a0a576","type":"INDEX","name":"PROCEDURE_HELP_FILE_IDX","schemaName":"GLD","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>GLD</SCHEMA>\n   <NAME>PROCEDURE_HELP_FILE_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GLD</SCHEMA>\n         <NAME>PROCEDURE_HELP_HEADER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>FILENAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
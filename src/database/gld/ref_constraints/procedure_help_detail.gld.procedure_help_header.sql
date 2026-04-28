alter table gld.procedure_help_detail
    add
        foreign key ( procedure_id )
            references gld.procedure_help_header ( procedure_id )
        enable;


-- sqlcl_snapshot {"hash":"ede55f4e19d7cb3d546869df00542527dae13840","type":"REF_CONSTRAINT","name":"PROCEDURE_HELP_DETAIL.GLD.PROCEDURE_HELP_HEADER","schemaName":"GLD","sxml":""}
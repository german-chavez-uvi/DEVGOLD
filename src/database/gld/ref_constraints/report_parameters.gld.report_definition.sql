alter table gld.report_parameters
    add
        foreign key ( application,
                      reportid )
            references gld.report_definition ( application,
                                               reportid )
        disable;


-- sqlcl_snapshot {"hash":"efa310db510ab6701c91da5296bf7eaaf411ab41","type":"REF_CONSTRAINT","name":"REPORT_PARAMETERS.GLD.REPORT_DEFINITION","schemaName":"GLD","sxml":""}
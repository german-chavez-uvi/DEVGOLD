alter table gld.reports_access
    add
        foreign key ( application,
                      reportid )
            references gld.report_definition ( application,
                                               reportid )
        disable;


-- sqlcl_snapshot {"hash":"0892a4141fab80e82e7489bb919f0f64b3abf987","type":"REF_CONSTRAINT","name":"REPORTS_ACCESS.GLD.REPORT_DEFINITION","schemaName":"GLD","sxml":""}
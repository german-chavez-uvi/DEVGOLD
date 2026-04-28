alter table gld.request_parameters
    add
        foreign key ( requestid )
            references gld.request ( requestid )
        enable;


-- sqlcl_snapshot {"hash":"4843d0445429b0c21da7d393e0fef520365e3913","type":"REF_CONSTRAINT","name":"REQUEST_PARAMETERS.GLD.REQUEST","schemaName":"GLD","sxml":""}
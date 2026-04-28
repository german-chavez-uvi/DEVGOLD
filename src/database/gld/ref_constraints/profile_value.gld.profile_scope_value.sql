alter table gld.profile_value
    add
        foreign key ( scope_code,
                      scope_value )
            references gld.profile_scope_value ( scope_code,
                                                 scope_value )
        enable;


-- sqlcl_snapshot {"hash":"e1593577aa4e2217a94d0493053bce219e60385b","type":"REF_CONSTRAINT","name":"PROFILE_VALUE.GLD.PROFILE_SCOPE_VALUE","schemaName":"GLD","sxml":""}
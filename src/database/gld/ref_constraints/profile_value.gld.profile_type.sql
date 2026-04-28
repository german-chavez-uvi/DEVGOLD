alter table gld.profile_value
    add
        foreign key ( scope_code,
                      profile_type )
            references gld.profile_type ( scope_code,
                                          profile_type )
        enable;


-- sqlcl_snapshot {"hash":"2ba6a193e7733e2d99a364fa465531c03d744d6e","type":"REF_CONSTRAINT","name":"PROFILE_VALUE.GLD.PROFILE_TYPE","schemaName":"GLD","sxml":""}
alter table gld.profile_type
    add
        foreign key ( scope_code )
            references gld.profile_scope ( scope_code )
        enable;


-- sqlcl_snapshot {"hash":"9592cc51f1b2ab696d251070b8a944ff87e9d273","type":"REF_CONSTRAINT","name":"PROFILE_TYPE.GLD.PROFILE_SCOPE","schemaName":"GLD","sxml":""}
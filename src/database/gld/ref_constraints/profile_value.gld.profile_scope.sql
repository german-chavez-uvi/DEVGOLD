alter table gld.profile_value
    add
        foreign key ( scope_code )
            references gld.profile_scope ( scope_code )
        enable;


-- sqlcl_snapshot {"hash":"b376682a7d6b5c47defb393fcbd35226e987dfb0","type":"REF_CONSTRAINT","name":"PROFILE_VALUE.GLD.PROFILE_SCOPE","schemaName":"GLD","sxml":""}
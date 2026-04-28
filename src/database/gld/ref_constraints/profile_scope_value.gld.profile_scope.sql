alter table gld.profile_scope_value
    add
        foreign key ( scope_code )
            references gld.profile_scope ( scope_code )
        enable;


-- sqlcl_snapshot {"hash":"aa4e9be8c611adb65c91a08e5504f0287fc37186","type":"REF_CONSTRAINT","name":"PROFILE_SCOPE_VALUE.GLD.PROFILE_SCOPE","schemaName":"GLD","sxml":""}
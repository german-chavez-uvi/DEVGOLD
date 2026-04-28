alter table gld.entity_detail
    add
        foreign key ( entity_name )
            references gld.entity_header ( entity_name )
        enable;


-- sqlcl_snapshot {"hash":"b31709e7f8368eebc2169e4665ff98bdf25f3457","type":"REF_CONSTRAINT","name":"ENTITY_DETAIL.GLD.ENTITY_HEADER","schemaName":"GLD","sxml":""}
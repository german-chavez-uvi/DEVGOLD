alter table gld.checklist
    add
        foreign key ( form_name,
                      fieldname )
            references gld.checklist_field ( form_name,
                                             fieldname )
        enable;


-- sqlcl_snapshot {"hash":"4ae31e54e130914a5b57a5aeae8292bb2ee4d3ac","type":"REF_CONSTRAINT","name":"CHECKLIST.GLD.CHECKLIST_FIELD","schemaName":"GLD","sxml":""}
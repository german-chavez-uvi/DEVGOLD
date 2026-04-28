alter table gld.form_action_access
    add
        foreign key ( form_name,
                      action_id )
            references gld.form_actions ( form_name,
                                          action_id )
        disable;


-- sqlcl_snapshot {"hash":"adbc846db053b5b1144ad4b7daffd907b8193fb8","type":"REF_CONSTRAINT","name":"FORM_ACTION_ACCESS.GLD.FORM_ACTIONS","schemaName":"GLD","sxml":""}
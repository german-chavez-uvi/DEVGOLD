create or replace editionable trigger prc.form_actions_after_delete after
    delete on gld.form_actions
    referencing
            new as new
            old as old
    for each row
begin
    insert into gld.form_actions_audit values ( :old.form_name,
                                                :old.action_id,
                                                :old.description,
                                                :old.procedure_torun,
                                                :old.procedure_todisplay,
                                                :old.order_by,
                                                'DELETE',
                                                uid,
                                                sysdate );

exception
    when others then
        null;
end;
/

alter trigger prc.form_actions_after_delete enable;


-- sqlcl_snapshot {"hash":"06cdf3c81e5866d2bcb21f40fe5ec13009279b55","type":"TRIGGER","name":"FORM_ACTIONS_AFTER_DELETE","schemaName":"PRC","sxml":""}
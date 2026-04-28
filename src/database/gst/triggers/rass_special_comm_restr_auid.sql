create or replace editionable trigger gst.rass_special_comm_restr_auid after
    delete or insert or update on gst.special_comm_restriction
    referencing
            new as new
            old as old
    for each row
declare
    payload rass.commission_change_msg;
begin
    if deleting then
        payload := rass.commission_change_msg('SPECIAL_COMM_RESTRICTION',
                                              :old.special_comm_restriction_id,
                                              null  -- ? transaction_class?
                                              ,
                                              :old.special_commission_id,
                                              'D',
                                              :old.update_date,
                                              null,
                                              :old.name_code,
                                              null,
                                              null,
                                              sysdate);
    elsif updating then
        payload := rass.commission_change_msg('SPECIAL_COMM_RESTRICTION',
                                              :new.special_comm_restriction_id,
                                              null,
                                              :new.special_commission_id,
                                              'U',
                                              :new.update_date,
                                              null,
                                              :new.name_code,
                                              null,
                                              null,
                                              sysdate);
    elsif inserting then
        payload := rass.commission_change_msg('SPECIAL_COMM_RESTRICTION',
                                              :new.special_comm_restriction_id,
                                              null,
                                              :new.special_commission_id,
                                              'I',
                                              :new.update_date,
                                              null,
                                              :new.name_code,
                                              null,
                                              null,
                                              sysdate);
    end if;

    rass.commission_change_enqueue(commiss => payload);
end;
/

alter trigger gst.rass_special_comm_restr_auid enable;


-- sqlcl_snapshot {"hash":"ae80825b8c8eaf4f1d557a353ebcd76aa5182d4f","type":"TRIGGER","name":"RASS_SPECIAL_COMM_RESTR_AUID","schemaName":"GST","sxml":""}
create or replace editionable trigger gst.rass_special_commission_auid after
    delete or insert or update of special_commission_id, commission_flat_percentage, amount, operator_type, begin_date, end_date, description
    , restricted_yn, special_commission_priority, book_date_lo, book_date_hi on gst.special_commission
    referencing
            new as new
            old as old
    for each row
declare
    payload rass.commission_change_msg;
begin
    if deleting then
        payload := rass.commission_change_msg('SPECIAL_COMMISSION',
                                              :old.special_commission_id,
                                              null -- commission_code
                                              ,
                                              :old.special_commission_id,
                                              'D',
                                              :old.update_date,
                                              :old.special_commission_priority,
                                              :old.commission_flat_percentage
                                              || '-'
                                              || :old.operator_type,
                                              :old.begin_date,
                                              :old.end_date,
                                              sysdate);
    elsif updating then
        payload := rass.commission_change_msg('SPECIAL_COMMISSION',
                                              :new.special_commission_id,
                                              null,
                                              :new.special_commission_id,
                                              'U',
                                              :new.update_date,
                                              :new.special_commission_priority,
                                              :new.commission_flat_percentage
                                              || '-'
                                              || :new.operator_type,
                                              :new.begin_date,
                                              :new.end_date,
                                              sysdate);
    elsif inserting then
        payload := rass.commission_change_msg('SPECIAL_COMMISSION',
                                              :new.special_commission_id,
                                              null,
                                              :new.special_commission_id,
                                              'I',
                                              :new.update_date,
                                              :new.special_commission_priority,
                                              :new.commission_flat_percentage
                                              || '-'
                                              || :new.operator_type,
                                              :new.begin_date,
                                              :new.end_date,
                                              sysdate);
    end if;

    rass.commission_change_enqueue(commiss => payload);
end;
/

alter trigger gst.rass_special_commission_auid enable;


-- sqlcl_snapshot {"hash":"8353cdb127d4786c3a564a7fff5f13b9c5ca42a7","type":"TRIGGER","name":"RASS_SPECIAL_COMMISSION_AUID","schemaName":"GST","sxml":""}
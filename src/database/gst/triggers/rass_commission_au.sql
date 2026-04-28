create or replace editionable trigger gst.rass_commission_au after
    update of commission_code, inactive_date, commission_flat_percentage, amount on gst.commission
    referencing
            new as new
            old as old
    for each row
declare
  -- PRAGMA AUTONOMOUS_TRANSACTION;
 begin
    if :new.inactive_date is null then
        update rass.default_commissions d
        set
            d.amount = :new.amount,
            d.commission_flat_percentage = :new.commission_flat_percentage,
            d.update_date = systimestamp,
            d.update_user = 'RASS_COMMISSION_AU'
        where
            d.commission_code = :new.commission_code;

    else
        update rass.default_commissions d
        set
            d.inactive_date = :new.inactive_date,
            d.active_yn = 'N',
            d.update_date = systimestamp,
            d.update_user = 'RASS_COMMISSION_AU'
        where
            d.commission_code = :new.commission_code;

    end if;
end;
/

alter trigger gst.rass_commission_au enable;


-- sqlcl_snapshot {"hash":"4e8f7b51bc2c9068fdbb04827b4a0f6075a784af","type":"TRIGGER","name":"RASS_COMMISSION_AU","schemaName":"GST","sxml":""}
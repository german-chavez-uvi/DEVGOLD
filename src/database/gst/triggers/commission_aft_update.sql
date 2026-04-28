create or replace editionable trigger gst.commission_aft_update after
    update on gst.commission
    referencing
            new as new
            old as old
    for each row
declare
    v_scode number := 0;
    v_err   varchar2(1000) := ' ';
begin
    if :old.commission_class != :new.commission_class then
        insert_commission_audit(:old.commission_code,
                                'COMMISSION_CLASS',
                                :old.commission_class,
                                :new.commission_class,
                                v_scode,
                                v_err);
    end if;

    if :old.commission_flat_percentage != :new.commission_flat_percentage then
        insert_commission_audit(:old.commission_code,
                                'COMMISSION_FLAT_PERCENTAGE',
                                :old.commission_flat_percentage,
                                :new.commission_flat_percentage,
                                v_scode,
                                v_err);

    end if;

    if :old.commission_calc_rule != :new.commission_calc_rule then
        insert_commission_audit(:old.commission_code,
                                'COMMISSION_CALC_RULE',
                                :old.commission_calc_rule,
                                :new.commission_calc_rule,
                                v_scode,
                                v_err);
    end if;

    if :old.amount != :new.amount then
        insert_commission_audit(:old.commission_code,
                                'AMOUNT',
                                :old.amount,
                                :new.amount,
                                v_scode,
                                v_err);
    end if;

    if :old.inactive_date != :new.inactive_date then
        insert_commission_audit(:old.commission_code,
                                'INACTIVE_DATE',
                                :old.inactive_date,
                                :new.inactive_date,
                                v_scode,
                                v_err);
    end if;

end;
/

alter trigger gst.commission_aft_update enable;


-- sqlcl_snapshot {"hash":"91cbe22822308689e8b41b262ebab0d9dba17266","type":"TRIGGER","name":"COMMISSION_AFT_UPDATE","schemaName":"GST","sxml":""}
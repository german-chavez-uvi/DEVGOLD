create or replace editionable trigger gst.spc_comm_audit_aft_upd after
    update on gst.special_commission
    referencing
            new as new
            old as old
    for each row
declare
    v_scode number := 0;
    v_err   varchar2(1000) := ' ';
begin
    if :old.commission_flat_percentage != :new.commission_flat_percentage then
        insert_special_comm_aduit(:old.special_commission_id,
                                  'COMMISSION_FLAT_PERCENTAGE',
                                  :old.commission_flat_percentage,
                                  :new.commission_flat_percentage,
                                  v_scode,
                                  v_err);
    end if;

    if :old.amount != :new.amount then
        insert_special_comm_aduit(:old.special_commission_id,
                                  'AMOUNT',
                                  :old.amount,
                                  :new.amount,
                                  v_scode,
                                  v_err);

    end if;

    if :old.volume_yn != :new.volume_yn then
        insert_special_comm_aduit(:old.special_commission_id,
                                  'VOLUME_YN',
                                  :old.volume_yn,
                                  :new.volume_yn,
                                  v_scode,
                                  v_err);
    end if;

    if :old.operator_type != :new.operator_type then
        insert_special_comm_aduit(:old.special_commission_id,
                                  'OPERATOR_TYPE',
                                  :old.operator_type,
                                  :new.operator_type,
                                  v_scode,
                                  v_err);
    end if;

    if :old.begin_date != :new.begin_date then
        insert_special_comm_aduit(:old.special_commission_id,
                                  'BEGIN_DATE',
                                  :old.begin_date,
                                  :new.begin_date,
                                  v_scode,
                                  v_err);
    end if;

    if :old.end_date != :new.end_date then
        insert_special_comm_aduit(:old.special_commission_id,
                                  'END_DATE',
                                  :old.end_date,
                                  :new.end_date,
                                  v_scode,
                                  v_err);
    end if;

    if :old.low_volume != :new.low_volume then
        insert_special_comm_aduit(:old.special_commission_id,
                                  'LOW_VOLUME',
                                  :old.low_volume,
                                  :new.low_volume,
                                  v_scode,
                                  v_err);
    end if;

    if :old.high_volume != :new.high_volume then
        insert_special_comm_aduit(:old.special_commission_id,
                                  'HIGH_VOLUME',
                                  :old.high_volume,
                                  :new.high_volume,
                                  v_scode,
                                  v_err);
    end if;

    if :old.volume_period_type != :new.volume_period_type then
        insert_special_comm_aduit(:old.special_commission_id,
                                  'VOLUME_PERIOD_TYPE',
                                  :old.volume_period_type,
                                  :new.volume_period_type,
                                  v_scode,
                                  v_err);
    end if;

    if :old.restricted_yn != :new.restricted_yn then
        insert_special_comm_aduit(:old.special_commission_id,
                                  'RESTRICTED_YN',
                                  :old.restricted_yn,
                                  :new.restricted_yn,
                                  v_scode,
                                  v_err);
    end if;

end;
/

alter trigger gst.spc_comm_audit_aft_upd enable;


-- sqlcl_snapshot {"hash":"dfe26ddb33cbcec1f1341a0d5ba50370d1dd9b2a","type":"TRIGGER","name":"SPC_COMM_AUDIT_AFT_UPD","schemaName":"GST","sxml":""}
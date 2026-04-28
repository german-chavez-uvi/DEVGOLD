create or replace editionable trigger gst.rass_name_trx_comm_default_aiu after
    insert or update of transaction_class, -- name_id
     commission_code, inactive_date on gst.name_trx_comm_default
    referencing
            new as new
            old as old
    for each row
declare
  -- PRAGMA AUTONOMOUS_TRANSACTION;
 begin
    if :new.inactive_date is not null then
        update rass.default_commissions
        set
            inactive_date = :new.inactive_date,
            active_yn = 'N'
        where
                name_id = :new.name_id
            and transaction_class = :new.transaction_class
            and commission_code = :new.commission_code
            and active_yn = 'Y';

    else
        merge into rass.default_commissions a
        using (
            select
                :new.name_id           as name_id,
                :new.transaction_class as transaction_class,
                :new.commission_code   as commission_code,
                cs.commission_flat_percentage,
                cs.amount,
                :new.inactive_date     as inactive_date,
                nvl2(:new.inactive_date,
                     'N',
                     'Y')              as active_yn
            from
                gst.commission cs,
                rsv.name       nm
            where
                    cs.commission_code = :new.commission_code
                and nm.name_id = :new.name_id
              --  AND NVL(nm.inactive_date, SYSDATE) >= SYSDATE
                and nm.name_type in ( 'T', 'W' )
              --  AND NVL (cs.inactive_date, SYSDATE) >= SYSDATE
                and exists (
                    select
                        null
                    from
                        gst.trx_code tx
                    where
                            tx.trxtype = 'COMMISSION'
                        and tx.inactive_date is null
                        and tx.transaction_class = :new.transaction_class
                )
        ) b on ( a.name_id = b.name_id
                 and a.transaction_class = b.transaction_class
                 and a.active_yn = b.active_yn )
        when matched then update
        set a.commission_code = b.commission_code,
            a.commission_flat_percentage = b.commission_flat_percentage,
            a.amount = b.amount,
            a.inactive_date = b.inactive_date,
            a.update_user = 'RASS_NAME_TRX_COMM_DEFAULT_AIU'
        where
            ( a.commission_code != b.commission_code
              or a.commission_flat_percentage != b.commission_flat_percentage
              or a.amount != b.amount
              or a.inactive_date != b.inactive_date )
        when not matched then
        insert (
            a.name_id,
            a.transaction_class,
            a.commission_code,
            a.commission_flat_percentage,
            a.amount,
            a.inactive_date,
            a.active_yn )
        values
            ( b.name_id,
              b.transaction_class,
              b.commission_code,
              b.commission_flat_percentage,
              b.amount,
              b.inactive_date,
              b.active_yn );

    end if;
end;
/

alter trigger gst.rass_name_trx_comm_default_aiu disable;


-- sqlcl_snapshot {"hash":"37e6d86ec8697d8b5e503d4e0a51832c6154fede","type":"TRIGGER","name":"RASS_NAME_TRX_COMM_DEFAULT_AIU","schemaName":"GST","sxml":""}
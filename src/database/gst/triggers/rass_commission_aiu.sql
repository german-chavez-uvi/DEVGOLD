create or replace editionable trigger gst.rass_commission_aiu after
    insert or update on gst.commission
    referencing
            new as new
            old as old
    for each row
declare begin
    rass.commissions_enqueue(text => '|commission_code='
                                     || :new.commission_code
                                     || '|commission_class='
                                     || :new.commission_class
                                     || '|commission_flat_percentage='
                                     || :new.commission_flat_percentage
                                     || '|commission_calc_rule='
                                     || :new.commission_calc_rule
                                     || '|amount='
                                     || :new.amount
                                     || '|description='
                                     || :new.description
                                     || '|');
end;
/

alter trigger gst.rass_commission_aiu enable;


-- sqlcl_snapshot {"hash":"e0e46a31b89ce812c89d8fa778a49e6ec92289a6","type":"TRIGGER","name":"RASS_COMMISSION_AIU","schemaName":"GST","sxml":""}
create or replace editionable trigger prc.deals_bi before
    insert on prc.deals
    for each row
begin
    if inserting then
        if :new.deal_id is null then
            select
                deals_id_seq.nextval
            into :new.deal_id
            from
                dual;

        end if;

    end if;
end;
/

alter trigger prc.deals_bi enable;


-- sqlcl_snapshot {"hash":"0a17166cc3c831e65a3de6a043d977fc999f4784","type":"TRIGGER","name":"DEALS_BI","schemaName":"PRC","sxml":""}
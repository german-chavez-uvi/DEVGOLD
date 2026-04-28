create or replace editionable trigger gst.name_trx_comm_default_bi before
    insert on gst.name_trx_comm_default
    for each row
begin
    select
        gst.name_trx_comm_seq.nextval
    into :new.name_trx_comm_id
    from
        dual;

end;
/

alter trigger gst.name_trx_comm_default_bi enable;


-- sqlcl_snapshot {"hash":"78a11963db9aefa73b177dd3ec577c2e6855c76e","type":"TRIGGER","name":"NAME_TRX_COMM_DEFAULT_BI","schemaName":"GST","sxml":""}
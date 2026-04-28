create or replace editionable trigger prc.receipt_detail_update after
    update on gst.receipt_detail
    for each row
    when ( new.approval_code != nvl(old.approval_code, '#$%^&$^#&*')
           or new.approval_amount != nvl(old.approval_amount, -99999.99)
           or new.credit_card_id != nvl(old.credit_card_id, -99999) )
begin
    begin
        update rsv.reservation_receipt
        set
            approval_code = :new.approval_code,
            approval_amount = :new.approval_amount,
            credit_card_id = :new.credit_card_id
        where
                receipt_batch_id = :new.receipt_batch_id
            and receipt_id = :new.receipt_id;

    exception
        when others then
            null;
    end;
end;
/

alter trigger prc.receipt_detail_update enable;


-- sqlcl_snapshot {"hash":"413403339d92eeb33ea47a23a354eb436088cd85","type":"TRIGGER","name":"RECEIPT_DETAIL_UPDATE","schemaName":"PRC","sxml":""}
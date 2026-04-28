create or replace editionable trigger prc.receipt_detail_delete after
    delete on gst.receipt_detail
    referencing
            new as new
            old as old
    for each row
begin
    /*
        First remove all applications...
    */
    begin
        delete from gst.receipt_application
        where
            receipt_id = :old.receipt_id;

    exception
        when others then
            null;
    end;
    /*
        Finally, remove all links to this batch in the
        reservation_receipt table...
        Ravi Andapally 05/04/2013 
        stopped update apprvoal_code and approval_Amount
        no reason for that added update_date and update_user
    */
    begin
        update rsv.reservation_receipt
        set
            receipt_batch_id = '',
            receipt_id = '',
                    --approval_code = '',
                    --approval_amount = ''
            update_date = sysdate,
            update_user = uid
        where
                receipt_batch_id = :old.receipt_batch_id
            and bill_to_id = :old.name_id
            and credit_card_id = :old.credit_card_id
            and amount = :old.receipt_amount;

    exception
        when others then
            null;
    end;

end;
/

alter trigger prc.receipt_detail_delete enable;


-- sqlcl_snapshot {"hash":"04fdf1aa4b40ad48f3ecbaeda203acfb89707a43","type":"TRIGGER","name":"RECEIPT_DETAIL_DELETE","schemaName":"PRC","sxml":""}
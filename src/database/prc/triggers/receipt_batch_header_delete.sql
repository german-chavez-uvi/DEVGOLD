create or replace editionable trigger prc.receipt_batch_header_delete after
    delete on gst.receipt_batch_header
    for each row
begin
	/*
		First remove all applications...
	*/
    begin
        delete from gst.receipt_application
        where
            receipt_id in (
                select
                    receipt_id
                from
                    gst.receipt_detail
                where
                    receipt_batch_id = :old.receipt_batch_id
            );

    exception
        when others then
            null;
    end;
	/*
		Next remove all receipt details...
	*/
    begin
        delete from gst.receipt_detail
        where
            receipt_batch_id = :old.receipt_batch_id;

    exception
        when others then
            null;
    end;
	/*
		Finally, remove all links to this batch in the
		reservation_receipt table...
	*/
    begin
        update rsv.reservation_receipt
        set
            receipt_batch_id = ''
        where
            receipt_batch_id = :old.receipt_batch_id;

    exception
        when others then
            null;
    end;

end;
/

alter trigger prc.receipt_batch_header_delete enable;


-- sqlcl_snapshot {"hash":"426560f997d307aa5c49ae22d68636e5e82aa204","type":"TRIGGER","name":"RECEIPT_BATCH_HEADER_DELETE","schemaName":"PRC","sxml":""}
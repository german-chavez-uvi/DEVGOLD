create or replace force editionable view gst.ucf_entry_view (
    batched,
    res_receipt_id,
    resort,
    reserve_begin_date,
    book_no,
    credit_card_type,
    token_number,
    credit_card_name,
    credit_card_expiration_date,
    receipt_date,
    amount,
    extended_payment,
    comments,
    ucf_flag
) as
    select
        decode(
            nvl(
                to_char(a.receipt_batch_id),
                'N'
            ),
            'N',
            'Y'
        )                            batched,
        a.res_receipt_id,
        c.resort,
        c.reserve_begin_date,
        c.book_no,
        b.credit_card_type,
        b.token_number,
        b.credit_card_name,
        b.credit_card_expiration_date,
        a.receipt_date,
        a.amount,
        nvl(a.extended_payment, 'N') extended_payment,
        a.comments,
        nvl(a.ucf_flag, 'N')         ucf_flag
    from
        rsv.name_credit_card    b,
        rsv.reservation         c,
        rsv.reservation_receipt a
    where
            a.credit_card_id = b.credit_card_id
        and a.resv_no = c.resv_no;


-- sqlcl_snapshot {"hash":"6e5de0577281c268013ca11dfea091b75118086a","type":"VIEW","name":"UCF_ENTRY_VIEW","schemaName":"GST","sxml":""}
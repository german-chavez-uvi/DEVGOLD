create or replace force editionable view gst.check_lookup_view (
    receipt_id,
    receipt_batch_id,
    name_id,
    check_number,
    credit_card_id,
    approval_code,
    approval_amount,
    extended_payment,
    check_date,
    receipt_amount,
    receipt_comment,
    insert_date,
    insert_user,
    update_date,
    update_user,
    currency_code,
    original_amount,
    exchange_rate,
    miscellaneous_receipt,
    reversed_yn,
    receipt_name
) as
    select
        0                    receipt_id,
        0                    receipt_batch_id,
        0                    name_id,
        a.receipt_reference  check_number,
        ''                   credit_card_id,
        ''                   approval_code,
        a.original_amount    approval_amount,
        'N'                  extended_payment,
        a.receipt_date       check_date,
        a.receipt_amount,
        a.external_reference receipt_comment,
        a.insert_date,
        a.insert_user,
        a.update_date,
        a.update_user,
        a.currency_code,
        a.original_amount,
        a.exchange_rate,
        'N'                  miscellaneous_receipt,
        'N'                  reversed_yn,
        a.name_on_check      receipt_name
    from
        gst.receipt_log_detail a;


-- sqlcl_snapshot {"hash":"58acc7a45765a4361cbe855b9f50597a11793078","type":"VIEW","name":"CHECK_LOOKUP_VIEW","schemaName":"GST","sxml":""}
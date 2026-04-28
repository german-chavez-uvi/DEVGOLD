create or replace force editionable view gst.gl_detail (
    interface_id,
    trxno,
    normal_balance,
    code_combination_id,
    amount
) as
    select
        interface_id,
        trxno,
        'DEBIT'            normal_balance,
        a.debit_gl_code_id code_combination_id,
        abs(amount)        amount
    from
        gst.trx_detail a,
        gst.trx_code   b
    where
            a.resort = b.resort
        and a.trxcode = b.trxcode
        and a.debit_gl_code_id is not null
        and b.gl_interface_multiplier = sign(amount)
    union
    select
        interface_id,
        trxno,
        'CREDIT'            normal_balance,
        a.credit_gl_code_id code_combination,
        abs(amount)         amount
    from
        gst.trx_detail a,
        gst.trx_code   b
    where
            a.resort = b.resort
        and a.trxcode = b.trxcode
        and a.debit_gl_code_id is not null
        and b.gl_interface_multiplier = sign(amount)
    union
    select
        interface_id,
        trxno,
        'DEBIT'             normal_balance,
        a.credit_gl_code_id code_combination_id,
        abs(amount)         amount
    from
        gst.trx_detail a,
        gst.trx_code   b
    where
            a.resort = b.resort
        and a.trxcode = b.trxcode
        and a.debit_gl_code_id is not null
        and b.gl_interface_multiplier != sign(amount)
    union
    select
        interface_id,
        trxno,
        'CREDIT'           normal_balance,
        a.debit_gl_code_id code_combination,
        abs(amount)        amount
    from
        gst.trx_detail a,
        gst.trx_code   b
    where
            a.resort = b.resort
        and a.trxcode = b.trxcode
        and a.debit_gl_code_id is not null
        and b.gl_interface_multiplier != sign(amount);


-- sqlcl_snapshot {"hash":"68a632205d0be64441b865bf68379bdabe68e5c5","type":"VIEW","name":"GL_DETAIL","schemaName":"GST","sxml":""}
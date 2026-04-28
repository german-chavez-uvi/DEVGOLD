create or replace editionable trigger prc.trx_detail_gl_codes before
    insert on gst.trx_detail
    for each row
    when ( new.debit_gl_code_id is null
           or new.credit_gl_code_id is null )
declare
    int_to_gl    varchar2(1);
    credit_gl_id number;
    debit_gl_id  number;
    invalid_trx_code exception;
    cursor get_trx_code is
    select
        trx_code.interface_to_gl,
        trx_code.debit_gl_code_id,
        trx_code.credit_gl_code_id
    from
        gst.trx_code
    where
            trx_code.resort = :new.resort
        and trx_code.trxcode = :new.trxcode;

begin
    open get_trx_code;
    fetch get_trx_code into
        int_to_gl,
        debit_gl_id,
        credit_gl_id;
    if get_trx_code%notfound then
        raise invalid_trx_code;
       -- elsif NVL(:NEW.reference,:OLD.reference) in ('REFUND','CANCELLATION','COMM-PAYBACK') then 
          -- null;
    elsif
        nvl(:new.reference,
            'X') not in ( 'REFUND', 'CANCELLATION', 'COMM-PAYBACK' )
        and int_to_gl = 'Y'
        and (
            debit_gl_id is not null
            and credit_gl_id is not null
        )
    then
        :new.debit_gl_code_id := nvl(:new.debit_gl_code_id,
                                     debit_gl_id);
        :new.credit_gl_code_id := nvl(:new.credit_gl_code_id,
                                      credit_gl_id);
    else
        :new.debit_gl_code_id := '';
        :new.credit_gl_code_id := '';
    end if;

exception
    when invalid_trx_code then
        raise_application_error(-20000,
                                'Invalid trxcode for resort - Resort:  '
                                || :new.resort
                                || '  Code:  '
                                || :new.trxcode);
end;
/

alter trigger prc.trx_detail_gl_codes enable;


-- sqlcl_snapshot {"hash":"4ea9a24eb06a1081d1618035c1667712ffe62c2b","type":"TRIGGER","name":"TRX_DETAIL_GL_CODES","schemaName":"PRC","sxml":""}
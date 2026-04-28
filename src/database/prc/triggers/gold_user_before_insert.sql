create or replace editionable trigger prc.gold_user_before_insert before
    insert on gld.gold_user
    for each row
declare
    encript_pwd varchar2(40);
    success     number;
    pmode       varchar2(10);
begin
    pmode := 'ENCRIPT';
    password_encription(:new.goldone_password,
                        pmode,
                        encript_pwd,
                        success);
    if success = 0 then
        :new.goldone_password := encript_pwd;
    else
        :new.goldone_password := 'ERROR_IN_PASSWORD';
    end if;

    password_encription(:new.oracle_password,
                        pmode,
                        encript_pwd,
                        success);
    if success = 0 then
        :new.oracle_password := encript_pwd;
    else
        :new.oracle_password := 'ERROR_IN_PASSWORD';
    end if;

end;
/

alter trigger prc.gold_user_before_insert enable;


-- sqlcl_snapshot {"hash":"53bfc54920d20a69450bb146976768ffe9d22d5b","type":"TRIGGER","name":"GOLD_USER_BEFORE_INSERT","schemaName":"PRC","sxml":""}
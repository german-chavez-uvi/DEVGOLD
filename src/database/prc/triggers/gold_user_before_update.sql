create or replace editionable trigger prc.gold_user_before_update before
    update on gld.gold_user
    for each row
declare
    encript_pwd varchar2(40);
    success     number;
    pmode       varchar2(10);
begin
    pmode := 'ENCRIPT';
    if :new.goldone_password != :old.goldone_password then
        password_encription(:new.goldone_password,
                            pmode,
                            encript_pwd,
                            success);
        if success = 0 then
            :new.goldone_password := encript_pwd;
        else
            :new.goldone_password := :old.goldone_password;
        end if;

    end if;

    if :new.oracle_password != :old.oracle_password then
        password_encription(:new.oracle_password,
                            pmode,
                            encript_pwd,
                            success);
        if success = 0 then
            :new.oracle_password := encript_pwd;
        else
            :new.oracle_password := :old.oracle_password;
        end if;

    end if;

end;
/

alter trigger prc.gold_user_before_update enable;


-- sqlcl_snapshot {"hash":"07c02e3d069c51dfa11b18fc39d2448167e18313","type":"TRIGGER","name":"GOLD_USER_BEFORE_UPDATE","schemaName":"PRC","sxml":""}
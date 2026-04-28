create or replace force editionable view gld.form_action_access_view (
    form_name,
    action_id,
    description,
    procedure_torun,
    procedure_todisplay,
    order_by
) as
    select distinct
        a.form_name,
        a.action_id,
        b.description,
        b.procedure_torun,
        b.procedure_todisplay,
        b.order_by
    from
        gld.form_action_access a,
        gld.form_actions       b,
        xdb.responsibilities   c
    where
            a.form_name = b.form_name
        and a.action_id = b.action_id
        and a.responsibility = c.responsibility
        and c.user_id = uid
        and sysdate between c.start_date and nvl(c.stop_date, to_date('31-dec-2999', 'DD-MON-YYYY'));


-- sqlcl_snapshot {"hash":"89a3fd17d30e7e56d8edac57c25751bb138c6d1a","type":"VIEW","name":"FORM_ACTION_ACCESS_VIEW","schemaName":"GLD","sxml":""}
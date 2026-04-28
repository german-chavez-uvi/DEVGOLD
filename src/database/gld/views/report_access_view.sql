create or replace force editionable view gld.report_access_view (
    responsibility,
    application,
    reportid,
    order_by,
    description,
    script_name,
    report_type
) as
    select -- distinct
        r.name        responsibility,
        b.application,
        a.resource_id reportid,
        1             order_by,
        b.description,
        b.script_name,
        b.report_type
    from
        usr.responsibility_resources   a, -- gld.reports_access a,
        gld.report_definition          b,
        usr.responsibilities           r, -- xdb.responsibilities c
        usr.user_responsibilities      ur,
        usr.dept_role_responsibilities dr
    where
            a.resource_id = b.reportid
        and a.resp_id = r.resp_id
        and ur.dept_role_resp_id = dr.dept_role_resp_id
        and dr.resp_id = r.resp_id
        and sysdate between a.begin_date and nvl(a.end_date, sysdate)
        and sysdate between dr.begin_date and nvl(dr.end_date, sysdate)
        and sysdate between ur.begin_date and nvl(ur.end_date, sysdate)
        and b.inactive_date is null
        and a.resource_type = 'REPORT'
        and ur.user_id = uid;


-- sqlcl_snapshot {"hash":"45383151e44cf1827ec9be402ad86f3dabc292e2","type":"VIEW","name":"REPORT_ACCESS_VIEW","schemaName":"GLD","sxml":""}
create or replace force editionable view gld.site_report_access_view (
    site_prefix,
    responsibility,
    application,
    reportid,
    order_by,
    description,
    script_name,
    report_type
) as
    select -- distinct
        'san'         site_prefix,
        r.name        responsibility,
        b.application,
        a.resource_id reportid,
        1             order_by,
        b.description,
        b.script_name,
        b.report_type
    from
        usr.responsibility_resources   a, -- gld.site_report_access a,
        gld.report_definition          b,
        usr.responsibilities           r,  -- xdb.responsibilities c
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


-- sqlcl_snapshot {"hash":"aa9814f7c85ad89011a13a50d5e7284dde89eacf","type":"VIEW","name":"SITE_REPORT_ACCESS_VIEW","schemaName":"GLD","sxml":""}
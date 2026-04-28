create or replace force editionable view gst.gl_sets_of_books (
    set_of_books_id,
    chart_of_accounts_id
) as
    (
        select
            set_of_books_id,
            chart_of_accounts_id
        from
            gl_sets_of_books@fdem_gl
    );


-- sqlcl_snapshot {"hash":"f3eb4be848913b23edad882f433ebc7362aa962a","type":"VIEW","name":"GL_SETS_OF_BOOKS","schemaName":"GST","sxml":""}
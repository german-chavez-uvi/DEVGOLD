create materialized view log on gst.name_trx_comm_default with
    primary key,
    rowid ( active_date,
            commission_code,
            inactive_date,
            name_id,
            transaction_class )
    excluding new values;


-- sqlcl_snapshot {"hash":"89cad294a582e520178c28909c521e3f62098beb","type":"MATERIALIZED_VIEW_LOG","name":"MLOG$_NAME_TRX_COMM_DEFAUL","schemaName":"GST","sxml":"\n  <MATERIALIZED_VIEW_LOG xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <ON_TABLE>\n      <SCHEMA>GST</SCHEMA>\n      <NAME>NAME_TRX_COMM_DEFAULT</NAME>\n   </ON_TABLE>\n   <RECORDS>\n      <PRIMARY_KEY></PRIMARY_KEY>\n      <ROWID></ROWID>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ACTIVE_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>COMMISSION_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INACTIVE_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>NAME_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TRANSACTION_CLASS</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </RECORDS>\n   <EXCLUDING_NEW_VALUES></EXCLUDING_NEW_VALUES>\n</MATERIALIZED_VIEW_LOG>"}
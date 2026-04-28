create index gst.trx_detail_aptrxno on
    gst.trx_detail (
        aptrxno
    );


-- sqlcl_snapshot {"hash":"df18f182f9497c0a91cd3d1382b473623813784c","type":"INDEX","name":"TRX_DETAIL_APTRXNO","schemaName":"GST","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>TRX_DETAIL_APTRXNO</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>GST</SCHEMA>\n         <NAME>TRX_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>APTRXNO</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
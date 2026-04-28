grant debug on gst.trx_detail_history to ketch_provisioner with grant option;

grant flashback on gst.trx_detail_history to ketch_provisioner with grant option;

grant on commit refresh on gst.trx_detail_history to ketch_provisioner with grant option;

grant query rewrite on gst.trx_detail_history to ketch_provisioner with grant option;

grant read on gst.trx_detail_history to ketch_provisioner with grant option;




-- sqlcl_snapshot {"hash":"280cffd9a142bf4a2a21fe598f88eb5192ed573f","type":"OBJECT_GRANT","name":"object_grants_as_grantor.GST.TABLE.TRX_DETAIL_HISTORY.to_KETCH_PROVISIONER","schemaName":"GST","sxml":""}
grant debug on gst.trx_code_old to ketch_provisioner with grant option;

grant flashback on gst.trx_code_old to ketch_provisioner with grant option;

grant on commit refresh on gst.trx_code_old to ketch_provisioner with grant option;

grant query rewrite on gst.trx_code_old to ketch_provisioner with grant option;

grant read on gst.trx_code_old to ketch_provisioner with grant option;




-- sqlcl_snapshot {"hash":"ec7614c308ebf7d79ea397ded5886959aa225adf","type":"OBJECT_GRANT","name":"object_grants_as_grantor.GST.TABLE.TRX_CODE_OLD.to_KETCH_PROVISIONER","schemaName":"GST","sxml":""}
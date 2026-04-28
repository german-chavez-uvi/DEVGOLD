grant debug on gst.receipt_log_header to ketch_provisioner with grant option;

grant flashback on gst.receipt_log_header to ketch_provisioner with grant option;

grant on commit refresh on gst.receipt_log_header to ketch_provisioner with grant option;

grant query rewrite on gst.receipt_log_header to ketch_provisioner with grant option;

grant read on gst.receipt_log_header to ketch_provisioner with grant option;




-- sqlcl_snapshot {"hash":"59a090841e5ffa4823b2044d65772a000e9c3470","type":"OBJECT_GRANT","name":"object_grants_as_grantor.GST.TABLE.RECEIPT_LOG_HEADER.to_KETCH_PROVISIONER","schemaName":"GST","sxml":""}
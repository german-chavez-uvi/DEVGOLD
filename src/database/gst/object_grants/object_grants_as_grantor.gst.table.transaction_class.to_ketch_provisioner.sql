grant debug on gst.transaction_class to ketch_provisioner with grant option;

grant flashback on gst.transaction_class to ketch_provisioner with grant option;

grant on commit refresh on gst.transaction_class to ketch_provisioner with grant option;

grant query rewrite on gst.transaction_class to ketch_provisioner with grant option;

grant read on gst.transaction_class to ketch_provisioner with grant option;




-- sqlcl_snapshot {"hash":"f656e5c862443ee268beae5c3a6b0a05fb8231ea","type":"OBJECT_GRANT","name":"object_grants_as_grantor.GST.TABLE.TRANSACTION_CLASS.to_KETCH_PROVISIONER","schemaName":"GST","sxml":""}
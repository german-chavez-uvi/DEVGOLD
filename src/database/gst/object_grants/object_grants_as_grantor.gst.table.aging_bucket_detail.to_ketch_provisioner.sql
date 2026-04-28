grant debug on gst.aging_bucket_detail to ketch_provisioner with grant option;

grant flashback on gst.aging_bucket_detail to ketch_provisioner with grant option;

grant on commit refresh on gst.aging_bucket_detail to ketch_provisioner with grant option;

grant query rewrite on gst.aging_bucket_detail to ketch_provisioner with grant option;

grant read on gst.aging_bucket_detail to ketch_provisioner with grant option;




-- sqlcl_snapshot {"hash":"a677482c0c5195b78287eed1954760c6eff78d2a","type":"OBJECT_GRANT","name":"object_grants_as_grantor.GST.TABLE.AGING_BUCKET_DETAIL.to_KETCH_PROVISIONER","schemaName":"GST","sxml":""}
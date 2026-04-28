create table gst.batch_approval_hold (
    resv_no            number,
    receipt_batch_id   number,
    receipt_batch_name varchar2(40 byte),
    deposit_date       date,
    trxcode            varchar2(20 byte),
    receipt_type       varchar2(20 byte),
    credit_card_type   varchar2(20 byte),
    book_no            number,
    credit_card_name   varchar2(40 byte),
    credit_card_number varchar2(20 byte),
    merchant_id        varchar2(20 byte),
    amount             number,
    transaction_date   date,
    approval_code      varchar2(20 byte),
    approval_date      date,
    transaction_type   varchar2(2 byte)
);


-- sqlcl_snapshot {"hash":"bc09b085f31accb71317ba73bc4b1a0dc8677a77","type":"TABLE","name":"BATCH_APPROVAL_HOLD","schemaName":"GST","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>GST</SCHEMA>\n   <NAME>BATCH_APPROVAL_HOLD</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RESV_NO</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RECEIPT_BATCH_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RECEIPT_BATCH_NAME</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>40</LENGTH>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DEPOSIT_DATE</NAME>\n            <DATATYPE>DATE</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TRXCODE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>20</LENGTH>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RECEIPT_TYPE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>20</LENGTH>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CREDIT_CARD_TYPE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>20</LENGTH>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>BOOK_NO</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CREDIT_CARD_NAME</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>40</LENGTH>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CREDIT_CARD_NUMBER</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>20</LENGTH>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MERCHANT_ID</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>20</LENGTH>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>AMOUNT</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TRANSACTION_DATE</NAME>\n            <DATATYPE>DATE</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>APPROVAL_CODE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>20</LENGTH>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>APPROVAL_DATE</NAME>\n            <DATATYPE>DATE</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TRANSACTION_TYPE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>2</LENGTH>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}
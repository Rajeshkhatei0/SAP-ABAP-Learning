REPORT z_consumer_billing.

TYPES: BEGIN OF ty_consumer,
         consumer_id TYPE i,
         name        TYPE string,
         units       TYPE i,
         amount      TYPE p LENGTH 8 DECIMALS 2,
       END OF ty_consumer.

DATA: lt_consumer TYPE TABLE OF ty_consumer,
      ls_consumer TYPE ty_consumer,
      lv_rate     TYPE p LENGTH 8 DECIMALS 2
                  VALUE '5.50'.

ls_consumer-consumer_id = 1001.
ls_consumer-name = 'Consumer A'.
ls_consumer-units = 250.
APPEND ls_consumer TO lt_consumer.

ls_consumer-consumer_id = 1002.
ls_consumer-name = 'Consumer B'.
ls_consumer-units = 400.
APPEND ls_consumer TO lt_consumer.

ls_consumer-consumer_id = 1003.
ls_consumer-name = 'Consumer C'.
ls_consumer-units = 150.
APPEND ls_consumer TO lt_consumer.

LOOP AT lt_consumer INTO ls_consumer.

  ls_consumer-amount = ls_consumer-units * lv_rate.

  MODIFY lt_consumer FROM ls_consumer
    TRANSPORTING amount.

  WRITE: / ls_consumer-consumer_id,
           ls_consumer-name,
           ls_consumer-units,
           ls_consumer-amount.

ENDLOOP.

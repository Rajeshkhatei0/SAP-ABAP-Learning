REPORT z_bill_calculation.

DATA: lv_previous TYPE i VALUE 1200,
      lv_current  TYPE i VALUE 1450,
      lv_units    TYPE i,
      lv_rate     TYPE p LENGTH 8 DECIMALS 2 VALUE '5.50',
      lv_amount   TYPE p LENGTH 8 DECIMALS 2.

lv_units = lv_current - lv_previous.
lv_amount = lv_units * lv_rate.

WRITE: / 'Electricity Bill Calculation'.
WRITE: / 'Previous Reading:', lv_previous.
WRITE: / 'Current Reading:', lv_current.
WRITE: / 'Consumption (kWh):', lv_units.
WRITE: / 'Rate per Unit:', lv_rate.
WRITE: / 'Total Bill (INR):', lv_amount.

REPORT z_meter_validation.

PARAMETERS: p_prev TYPE i DEFAULT 1200,
            p_curr TYPE i DEFAULT 1800,
            p_limit TYPE i DEFAULT 500.

DATA: lv_units TYPE i.

lv_units = p_curr - p_prev.

IF p_curr < p_prev.
  WRITE: / 'Invalid Meter Reading'.

ELSEIF lv_units > p_limit.
  WRITE: / 'Implausible Meter Reading'.
  WRITE: / 'Consumption exceeds tolerance limit'.

ELSE.
  WRITE: / 'Valid Meter Reading'.

ENDIF.

WRITE: / 'Consumption:', lv_units, 'kWh'.

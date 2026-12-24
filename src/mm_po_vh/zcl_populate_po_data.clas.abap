CLASS zcl_populate_po_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_populate_po_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.    DATA lt_ekko TYPE TABLE OF ekko.
    DATA lt_ekpo TYPE TABLE OF ekpo.

    lt_ekko = VALUE #(
      ( mandt = sy-mandt ebeln = '4500000001' bukrs = '1010' bstyp = 'F' bsart = 'NB'
        lifnr = '0010300001' ekorg = '1010' ekgrp = '001' waers = 'EUR' bedat = sy-datum )
      ( mandt = sy-mandt ebeln = '4500000002' bukrs = '1010' bstyp = 'F' bsart = 'NB'
        lifnr = '0010300002' ekorg = '1010' ekgrp = '002' waers = 'EUR' bedat = sy-datum )
      ( mandt = sy-mandt ebeln = '4500000003' bukrs = '1010' bstyp = 'F' bsart = 'NB'
        lifnr = '0010300003' ekorg = '1010' ekgrp = '003' waers = 'USD' bedat = sy-datum )
    ).

    lt_ekpo = VALUE #(
      ( mandt = sy-mandt ebeln = '4500000001' ebelp = '00010' txz01 = 'Laptop Pro 15'
        werks = '1010' menge = 5 meins = 'EA' netpr = '1200.00' peinh = 1 )
      ( mandt = sy-mandt ebeln = '4500000002' ebelp = '00010' txz01 = 'Office Monitor 27'
        werks = '1010' menge = 10 meins = 'EA' netpr = '350.00' peinh = 1 )
      ( mandt = sy-mandt ebeln = '4500000003' ebelp = '00010' txz01 = 'Wireless Keyboard'
        werks = '1010' menge = 20 meins = 'EA' netpr = '85.00' peinh = 1 )
    ).

    MODIFY ekko FROM TABLE @lt_ekko.
    MODIFY ekpo FROM TABLE @lt_ekpo.

    out->write( |Inserted { lines( lt_ekko ) } PO headers and { lines( lt_ekpo ) } items.| ).


  ENDMETHOD.
ENDCLASS.

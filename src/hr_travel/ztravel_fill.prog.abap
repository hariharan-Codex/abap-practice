REPORT ztravel_fill.

DATA: lt_req TYPE STANDARD TABLE OF ztravel_req,
      lt_exp TYPE STANDARD TABLE OF ztravel_exp.

lt_req = VALUE #( currency = 'INR'
 ( travel_id = 'TR0001' employee_name = 'Arun Kumar' destination = 'Bengaluru'
   start_date = '20270111' end_date = '20270113' purpose = 'Dealer meet'
   status = 'P' total_est = '18500' )
 ( travel_id = 'TR0002' employee_name = 'Priya S' destination = 'Coimbatore'
   start_date = '20270118' end_date = '20270119' purpose = 'Sales review'
   status = 'A' total_est = '6400' )
 ( travel_id = 'TR0003' employee_name = 'Karthik R' destination = 'Hyderabad'
   start_date = '20270125' end_date = '20270128' purpose = 'Product training'
   status = 'R' total_est = '26000' ) ).

lt_exp = VALUE #( currency = 'INR'
 ( travel_id = 'TR0001' exp_item = '001' expense_type = 'Flight' description = 'Return fare' amount = '9000' )
 ( travel_id = 'TR0001' exp_item = '002' expense_type = 'Hotel'  description = '2 nights'    amount = '7500' )
 ( travel_id = 'TR0001' exp_item = '003' expense_type = 'Meals'  description = '3 days'      amount = '2000' )
 ( travel_id = 'TR0002' exp_item = '001' expense_type = 'Train'  description = 'Return fare' amount = '2400' )
 ( travel_id = 'TR0002' exp_item = '002' expense_type = 'Hotel'  description = '1 night'     amount = '4000' )
 ( travel_id = 'TR0003' exp_item = '001' expense_type = 'Flight' description = 'Return fare' amount = '14000' )
 ( travel_id = 'TR0003' exp_item = '002' expense_type = 'Hotel'  description = '3 nights'    amount = '12000' ) ).

MODIFY ztravel_req FROM TABLE lt_req.
MODIFY ztravel_exp FROM TABLE lt_exp.
WRITE 'Test data loaded'.

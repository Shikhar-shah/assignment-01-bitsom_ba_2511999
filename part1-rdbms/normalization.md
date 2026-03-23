## Anomaly Analysis

### Insert Anomaly

we need order_id, customer details, and product info filled in to record 'sales_rep_name', 'sales_rep_email'.As when a order is assigned to a person then only his name can be recorded.

### Update Anomaly

A customer placed 10 orders , and changed his number , his number got changed only in 5 orders , now we got conflicting data for the same customer in the same table.
these columns will get affected 'customer_email' , 'customer_id'. 

### Delete Anomaly

if we delete "Webcam"(g13) which onlt appers in one order (ORD1185) if the order gets cancelled th row will get deleted , we will lose  everything about the product- 'product_id','product_name','unit_price','category'.

## Normalization Justification

The manager's argument that keeping everything in one table is simpler sounds fine at first, but it changes whenn you're dealing with real data at any scale.

Take the update anomaly from this dataset. If a customer changes their city, that update needs to happen in every order row they've ever placed. In a growing business that could easily be dozens or hundreds of rows for a single customer. Miss even one and now your system is returning two different cities for the same person, wrong reports, wrong invoices, support team getting confused. With a normalized customers table, you update one row and it's done everywhere.

The delete anomaly is honestly worse. If a product only exists in one order and that order gets removed, the product disappears from the database entirely. You lose its price, category etc..  In a normalized schema, the products table is completely separate, so deleting an order doesn't even touch it.

And the insert anomaly means you literally cannot add a new product or a new sales rep to the system until someone places an order involving them. That's wrong ,every business needs to set up their catalog and staff before sales happen, not after.

Sure, normalization means you have to write JOINs, and someone who never written SQL might see that as extra code. But that's a one-time thing to learn, whereas bad data that builds up over months, is much harder problem to fix later. The flat file approach trades short-term convenience for long-term data quality issues that compound over time.


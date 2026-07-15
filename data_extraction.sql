-- ==============================================================================
-- Project: Supply Chain Performance Dashboard
-- Description: SQL queries used to extract and aggregate logistics data.
-- ==============================================================================

-- Query 1: Extracting base shipment data, costs, and calculating delay durations
SELECT 
    carriers.carrier_name, 
    shipments.destination_city, 
    shipments.shipping_cost, 
    DATEDIFF(promised_delivery_date, actual_delivery_date) AS delay_days 
FROM carriers 
JOIN shipments ON shipments.carrier = carriers.carrier_name;


-- Query 2: Aggregating carrier performance metrics (Total orders, Delay counts, and Delay Rates)
SELECT  
    carrier,
    COUNT(shipment_id) AS TotalOrders, 
    SUM(CASE WHEN actual_delivery_date > promised_delivery_date THEN 1 ELSE 0 END) AS DelaysCount,
    (SUM(CASE WHEN actual_delivery_date > promised_delivery_date THEN 1 ELSE 0 END) * 100.0 / COUNT(shipment_id)) AS Delay_Percentage
FROM shipments
GROUP BY carrier;
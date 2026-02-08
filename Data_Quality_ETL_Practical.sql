
-- Question 7:
-- Write an SQL query on Sales_Transactions to list all duplicate keys
-- using the business key (Customer_ID + Product_ID + Txn_Date + Txn_Amount)

SELECT 
    Customer_ID,
    Product_ID,
    Txn_Date,
    Txn_Amount,
    COUNT(*) AS duplicate_count
FROM Sales_Transactions
GROUP BY 
    Customer_ID,
    Product_ID,
    Txn_Date,
    Txn_Amount
HAVING COUNT(*) > 1;

------------------------------------------------------------

-- Question 8:
-- Enforcing Referential Integrity
-- Identify Sales_Transactions.Customer_ID values that violate
-- referential integrity when joined with Customers_Master

SELECT DISTINCT s.Customer_ID
FROM Sales_Transactions s
LEFT JOIN Customers_Master c
ON s.Customer_ID = c.CustomerID
WHERE c.CustomerID IS NULL;

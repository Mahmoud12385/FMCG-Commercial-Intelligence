/*
Project: Shams Cola - End-to-End Data Analytics
File: 02_Data_Preparation_Views.sql

Purpose:
Create clean views for downstream reporting and analysis.
*/

USE ShamsColaDB;
GO

-- Sales Clean View

CREATE OR ALTER VIEW dbo.vw_Fact_Sales_Clean AS

SELECT
    Transaction_ID,
    Date_Key,
    Store_Key,
    Product_Key,
    Salesman_Key,
    Promo_Key,
    Order_Source,
    Quantity_Cases,
    Qty_Returned,
    Return_Reason,
    Gross_Sales,
    Discount_Amount,
    Net_Sales,
    COGS,

    CASE
        WHEN Qty_Returned > Quantity_Cases THEN 1
        ELSE 0
    END AS Is_Return_Quantity_Invalid

FROM dbo.Fact_Sales;
GO

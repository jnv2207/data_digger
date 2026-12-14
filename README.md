# PROJECT 1 MYSQL DATA_DIGGER ⭐
# Data Digger – MySQL E-Commerce Database Project

**Author:** Janvi Tejani
**Project:** Data Digger
**Technology:** MySQL 8.0+
**Tool:** MySQL Workbench
**Course:** Computer Science and Engineering



<img width="1200" height="628" alt="AnimatedLogoCodingGIFbyDataCamp" src="https://github.com/user-attachments/assets/acb3bca5-2388-4288-9eea-d64c3f84ac34" />





## Project Overview 🪶

>> Data Digger is a practical SQL project that demonstrates how to create and manage a relational MySQL database for an e-commerce store. It uses four related tables and practices CRUD operations, clauses, operators, aggregate functions, primary keys, and foreign keys.


##  Objectives 🔟

- Create a structured relational database for an e-commerce store.
- Insert, retrieve, update, and delete records.
- Use WHERE, ORDER BY, and BETWEEN.
- Use aggregate functions: MAX(), MIN(), AVG(), SUM(), and COUNT().
- Understand primary-key and foreign-key relationships.
- Retrieve related information using a JOIN.

##  Database and Tables📊

>> Database name: DataDigger
>> Table	Fields
>> Customers	CustomerID, Name, Email, Address
>> Orders	OrderID, CustomerID, OrderDate, TotalAmount
>> Products	ProductID, ProductName, Price, Stock
>> OrderDetails	OrderDetailID, OrderID, ProductID, Quantity, SubTotal


## Relationships📈

- Orders.CustomerID references Customers.CustomerID.
- OrderDetails.OrderID references Orders.OrderID.
- OrderDetails.ProductID references Products.ProductID.
CustomerID, OrderID, ProductID, and OrderDetailID are primary keys in their respective tables. The three foreign keys above connect the tables.

## Requirements🤔

- MySQL Server 8.0 or later
- MySQL Workbench or another MySQL client
- 
## How to Run😊

1. Open MySQL Workbench and connect to your MySQL server.
2. Open Data_Digger.sql.
3. Execute the script from top to bottom.
4. View the result grids for each SELECT statement.
5. Run the final verification queries to view the remaining records.
The script creates the database if it does not already exist. It does not drop existing databases or tables. If you have already run the script, clear the existing sample rows before rerunning the INSERT statements, or use a fresh database.
6. Tasks Covered

⭐Customers
- Insert at least five sample customers.
- Retrieve all customer details.
- Update a customer's address.
- Delete a customer using CustomerID.
- Display customers whose name is Alice.
  
⭐Orders
- Insert at least five sample orders.
- Retrieve orders for a particular customer.
- Update an order's total amount.
- Delete an order using OrderID.
- Retrieve orders from the last 30 days.
- Find the highest, lowest, and average order amount.
  
⭐Products
- Insert at least five sample products.
- Retrieve products in descending price order.
- Update a product's price.
- Delete products that are out of stock.
- Retrieve products priced between Rs. 500 and Rs. 2000.
- Find the maximum and minimum product prices.
  
⭐OrderDetails
- Insert at least five sample order-detail records.
- Retrieve details for a particular order.
- Calculate total revenue using SUM().
- Find the top three most ordered products.
- Count how many order-detail records contain a particular product using COUNT().


  ## Assumptions🤔
  
- All IDs are manually assigned integer values.
- Email addresses are unique.
- Prices, totals, and subtotals are stored using DECIMAL(10,2).
- OrderDate is stored as a DATE.
- The last-30-days query uses the MySQL server's current date (CURDATE()).
- The top-three-products query ranks products by the sum of their ordered quantities.
- The COUNT(*) query counts order-detail rows containing the selected product. The optional SUM(Quantity) query gives the total number of units sold.
- Sample customer 5, order 105, and product 5 are selected for deletion so the foreign-key relationships remain valid.

  
##  Important Note About Foreign Keys⭐

The project uses foreign keys to maintain referential integrity. Therefore, a customer cannot be deleted while that customer still has orders, and an order or product cannot be deleted while it is referenced by order details. The sample deletion statements are arranged to avoid these errors.

##  Conclusion🪶

The Data Digger project demonstrates the basic operations of a relational e-commerce database using MySQL. It provides practical experience with table creation, data 
GIVE STAR IF YOU LIKE IT ✨✨✨✨✨


<img width="460" height="480" alt="HappySuperStarGIFbyjoeyahlbum" src="https://github.com/user-attachments/assets/2c1752f7-d557-49e7-9554-86295c75785b" />


manipulation, filtering, sorting, aggregate functions, joins, and primary/foreign-key constraints


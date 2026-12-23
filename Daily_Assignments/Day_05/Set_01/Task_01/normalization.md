# Task 01 – Retail Inventory Management

## Original spreadsheet

The retailer maintains product, supplier and warehouse details in a single spreadsheet along with the available quantity and reorder level.

| SKU | Product Name | Category | Supplier Name | Supplier Phone | Warehouse | Quantity | Reorder Level |
|---|---|---|---|---|---|---:|---:|
| P101 | Laptop | Electronics | ABC Traders | 9876543210 | Chennai | 20 | 5 |
| P101 | Laptop | Electronics | ABC Traders | 9876543210 | Coimbatore | 30 | 10 |
| P102 | Mouse | Electronics | ABC Traders | 9876543210 | Chennai | 50 | 15 |
| P103 | Chair | Furniture | XYZ Traders | 9123456780 | Madurai | 15 | 5 |

From the above example, I noticed that the same product and supplier details are repeated whenever a product is stored in another warehouse. This increases redundancy and makes updating the data difficult.

## Anomalies in the original spreadsheet

- **Insertion anomaly:** If a new supplier joins the retailer, I cannot store the supplier details independently without adding a stock record or leaving some fields empty.
- **Update anomaly:** If ABC Traders changes its phone number, I need to update every row containing that supplier. Missing even one row leads to inconsistent data.
- **Deletion anomaly:** If I delete P103, which is the only product supplied by XYZ Traders in this example, the supplier details are also lost.

## Functional dependencies

I have assumed that each product has one supplier and one category, supplier names are unique in the original data, warehouse names identify warehouses, and reorder levels are maintained separately for each warehouse.

A SKU alone cannot uniquely identify a stock record because the same product can be available in different warehouses. So I use `(sku, warehouse)` as the composite primary key of the original relation.

```text
sku -> product_name, category, supplier_name
supplier_name -> supplier_phone
(sku, warehouse) -> quantity, reorder_level
```

## First Normal Form (1NF)

In 1NF, each column must contain a single value and each row must be uniquely identifiable.

The given spreadsheet already contains single values in each column. By using SKU and warehouse together as the primary key, the relation satisfies 1NF.

```text
retail_inventory(sku, warehouse, product_name, category,
                 supplier_name, supplier_phone, quantity, reorder_level)
PK: (sku, warehouse)
```

## Second Normal Form (2NF)

In 2NF, every non-key attribute must depend on the complete primary key, not just a part of it.

Here, product name, category and supplier details depend only on the SKU. Quantity and reorder level depend on both SKU and warehouse. To remove this partial dependency, I split the relation into two tables.

```text
products(sku, product_name, category, supplier_name, supplier_phone)
PK: sku

inventory(sku, warehouse, quantity, reorder_level)
PK: (sku, warehouse)
FK: sku -> products(sku)
```

This removes the repetition of product details across warehouses. However, the supplier phone number is still repeated across products from the same supplier.

## Third Normal Form (3NF)

In 3NF, there should be no transitive dependency between non-key attributes.

In the products table, the supplier phone number depends on the supplier name, which in turn depends on the SKU.

```text
sku -> supplier_name -> supplier_phone
```

To remove this dependency, I created a separate suppliers table and referenced it using `supplier_id`. I also created separate categories and warehouses tables to maintain consistent names and manage them independently. These two lookup tables are additional design choices, not mandatory splits for 3NF under the original dependencies.

## Final normalized schema

| Table | Columns | Primary Key | Foreign Keys |
|---|---|---|---|
| categories | category_id, category_name | category_id | - |
| suppliers | supplier_id, supplier_name, supplier_phone | supplier_id | - |
| warehouses | warehouse_id, warehouse_name | warehouse_id | - |
| products | sku, product_name, category_id, supplier_id | sku | category_id, supplier_id |
| inventory | sku, warehouse_id, quantity, reorder_level | (sku, warehouse_id) | sku, warehouse_id |

## ER diagram relationships

| Parent Table | Child Table | Relationship |
|---|---|---|
| categories | products | One-to-many |
| suppliers | products | One-to-many |
| products | inventory | One-to-many |
| warehouses | inventory | One-to-many |

A product can be stored in multiple warehouses, and a warehouse can store multiple products. I used the inventory table to handle this many-to-many relationship.

The physical ER diagram will be generated in MySQL Workbench using Reverse Engineer after creating the tables in Task 02.

## Conclusion

By splitting the original spreadsheet into five tables, I removed partial and transitive dependencies and reduced unnecessary data repetition. Supplier details can now be inserted or updated independently, and stock records can be maintained separately for each warehouse. The final design satisfies 3NF under the stated assumptions.

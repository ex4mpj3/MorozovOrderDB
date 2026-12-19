# Morozov Yura — OrderDB

Практическое задание: проектирование, реализация и оптимизация реляционной БД на PostgreSQL.

## Предметная область

Онлайн-магазин электроники. 8 сущностей: customers, categories, suppliers, products, orders, order_items, payments, reviews.

## ER-диаграмма

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : included_in
    CATEGORIES ||--o{ PRODUCTS : classifies
    SUPPLIERS ||--o{ PRODUCTS : supplies
    ORDERS ||--|| PAYMENTS : has
    CUSTOMERS ||--o{ REVIEWS : writes
    PRODUCTS ||--o{ REVIEWS : receives
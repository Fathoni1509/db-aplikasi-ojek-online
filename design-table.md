erDiagram
 Users {
    SERIAL user_id PK
    VARCHAR(60) name
    VARCHAR(50) email
    VARCHAR(20) password
    VARCHAR(16) phone
    TIMESTAMP created_at
    TIMESTAMP updated_at
    BOOLEAN login_status
    VARCHAR(10) role
 }

 Customers {
    SERIAL cust_id PK
    SERIAL user_id FK
    VARCHAR(200) address
 }

 Drivers {
    SERIAL driver_id PK
    SERIAL user_id FK
    VARCHAR(15) vehicle_type
    VARCHAR(15) vehicle_merk
    VARCHAR(10) license_plate
    DECIMAL rating
 }

 Orders {
    SERIAL order_id PK
    SERIAL cust_id FK
    SERIAL driver_id FK
    VARCHAR(200) pickup
    VARCHAR(200) destination
    NUMERIC price
    TIMESTAMP order_time
    VARCHAR(10) order_status
 }

 Users ||--o| Customers : "details as"
 Users ||--o| Drivers : "details as"
 Customers ||--o{ Orders : "has"
 Drivers ||--o{ Orders : "has"
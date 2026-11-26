
create database  electronics_vendor;
use electronics_vendor;

create table CUSTOMER (
    c_id int primary key,
    name varchar(100),
    phone varchar(20),
    address varchar(255),
    account_no varchar(50),
    card_info varchar(50)
);

create table STORE (
    s_id int primary key,
    name varchar(100),
    address varchar(255),
    state varchar(50)
);

create table WAREHOUSE (
    w_id int primary key,
    name varchar(100),
    address varchar(255)
);

create table PRODUCT (
    UPC varchar(20) primary key,
    name varchar(100),
    brand varchar(100),
    price decimal(10, 2)
);

create table CATEGORY (
    cat_id int primary key,
    cat_name varchar(100)
);

create table PRODUCT_CATEGORY (
    UPC varchar(20),
    cat_id int,
    primary key (UPC, cat_id),
    foreign key (UPC) references PRODUCT(UPC),
    foreign key (cat_id) references CATEGORY(cat_id)
);

create table STORE_STOCK (
    s_id int,
    UPC varchar(20),
    qty_on_hand int,
    primary key (s_id, UPC),
    foreign key (s_id) references STORE(s_id),
    foreign key (UPC) references PRODUCT(UPC)
);

create table WAREHOUSE_STOCK (
    w_id int,
    UPC varchar(20),
    qty_on_hand int,
    primary key (w_id, UPC),
    foreign key (w_id) references WAREHOUSE(w_id),
    foreign key (UPC) references PRODUCT(UPC)
);

create table SALE_ORDER (
    order_id int primary key,
    c_id int,
    order_date datetime,
    order_type varchar(20),
    total_amount decimal(10, 2),
    s_id int,
    foreign key (c_id) references CUSTOMER(c_id),
    foreign key (s_id) references STORE(s_id)
);

create table ORDER_ITEM (
    order_id int,
    UPC varchar(20),
    qty int,
    unit_price decimal(10, 2),
    primary key (order_id, UPC),
    foreign key (order_id) references SALE_ORDER(order_id),
    foreign key (UPC) references PRODUCT(UPC)
);

create table SHIPMENT (
    ship_id int primary key auto_increment,
    order_id int,
    tracking_no varchar(50),
    carrier varchar(50),
    promised_date date,
    actual_date date,
    foreign key (order_id) references SALE_ORDER(order_id)
);

create table REORDER (
    reorder_id int primary key auto_increment,
    UPC varchar(20),
    qty int,
    status varchar(20),
    order_date date,
    foreign key (UPC) references PRODUCT(UPC)
);


insert into CUSTOMER (c_id, name, phone, address, account_no, card_info) values
(1, 'Alice Johnson', '555-0101', '123 Maple St, NY', 'ACC-5050', '****-1111'),
(2, 'Bob Smith', '555-0202', '456 Oak Ave, CA', null, '****-2222'),
(3, 'Charlie Davis', '555-0303', '789 Pine Rd, TX', 'ACC-6060', null);

insert into STORE (s_id, name, address, state) values
(101, 'Manhattan Electronics', 'Broadway, NY', 'New York'),
(102, 'Silicon Valley Tech', 'San Jose, CA', 'California');

insert into WAREHOUSE (w_id, name, address) values
(201, 'West Coast Depot', 'Sacramento, CA');

insert into PRODUCT (UPC, name, brand, price) values
('P001', 'Sony 65" 4K TV', 'Sony', 800.00),
('P002', 'Apple iPhone 15', 'Apple', 1000.00),
('P003', 'HP Spectre x360', 'HP', 1200.00);

insert into CATEGORY (cat_id, cat_name) values
(1, 'Televisions'), (2, 'Smartphones'), (3, 'Computers');

insert into PRODUCT_CATEGORY (UPC, cat_id) values
('P001', 1), ('P002', 2), ('P003', 3);

insert into STORE_STOCK (s_id, UPC, qty_on_hand) values
(101, 'P001', 5), (101, 'P002', 15), (101, 'P003', 10),
(102, 'P001', 0), (102, 'P002', 20), (102, 'P003', 0);

insert into WAREHOUSE_STOCK (w_id, UPC, qty_on_hand) values
(201, 'P001', 50), (201, 'P002', 100), (201, 'P003', 75);

insert into SALE_ORDER (order_id, c_id, order_date, order_type, total_amount, s_id) values
(1001, 1, '2026-10-15 10:00:00', 'Online', 1200.00, null),   
(1002, 2, '2026-06-12 14:00:00', 'In-Store', 10000.00, 102),
(1003, 3, '2026-10-25 09:30:00', 'Online', 800.00, null);  

insert into ORDER_ITEM (order_id, UPC, qty, unit_price) values
(1001, 'P003', 1, 1200.00),
(1002, 'P002', 10, 1000.00),
(1003, 'P001', 1, 800.00);

insert into SHIPMENT (ship_id, order_id, tracking_no, carrier, promised_date, actual_date) values
(1, 1001, '123456', 'USPS', '2026-10-20', null),
(2, 1003, '987654', 'FedEx', '2026-10-28', '2026-11-02'); 

insert into REORDER (reorder_id, UPC, qty, status, order_date) values
(1, 'P001', 20, 'Pending', '2026-11-15');
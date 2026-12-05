-- Setup script for customer1.sqlrpgle
-- Creates the MyCustomers table and loads three sample rows.
-- Change SUGANIBMI1 to your own library before running.

create or replace table
    SUGANIBMI1.MyCustomers (
        CustomerNumber for CUSNUM decimal(5, 0) not null,
        CustomerName for NAME varchar(40) not null,
        CustomerBalance for BALANCE decimal(9, 3) not null,
        -- Constraints
        constraint CUSTOMER_PK primary key (CUSNUM)
    );


insert into
    SUGANIBMI1.MyCustomers
values
    (1, 'SUGANYA', 0),
    (2, 'CHANDRASEKARAN', 0),
    (3, 'SURESH', 0);

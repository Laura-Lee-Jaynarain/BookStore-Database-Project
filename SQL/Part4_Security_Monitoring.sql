--  Verify Database Tables

SELECT owner, table_name
FROM all_tables
WHERE table_name LIKE 'TBL%';



--  Create Roles

CREATE ROLE bookstore_manager_role;

CREATE ROLE sales_staff_role;

CREATE ROLE inventory_clerk_role;

--  Create Users

CREATE USER sales_staff IDENTIFIED BY SalesPassword123;
CREATE USER bookstore_manager IDENTIFIED BY ManagerPassword123;
CREATE USER inventory_clerk IDENTIFIED BY ClerkPassword123;

--Create Grant
GRANT CREATE SESSION TO bookstore_manager;

GRANT CREATE SESSION TO sales_staff;

GRANT CREATE SESSION TO inventory_clerk;

--Grant privileges to Roles

GRANT SELECT ON ADMIN.tblAuthors TO bookstore_manager_role;

GRANT SELECT ON ADMIN.tblBook TO bookstore_manager_role;

GRANT SELECT ON ADMIN.tblCustomers TO bookstore_manager_role;

GRANT SELECT ON ADMIN.tblOrder TO bookstore_manager_role;

GRANT SELECT ON ADMIN.tblOrderDetails TO bookstore_manager_role;

GRANT SELECT ON ADMIN.rel_Book_Author TO bookstore_manager_role;



GRANT SELECT, INSERT ON ADMIN.tblOrder TO sales_staff_role;

GRANT SELECT, INSERT ON ADMIN.tblOrderDetails TO sales_staff_role;

GRANT SELECT ON ADMIN.tblBook TO sales_staff_role;

GRANT SELECT ON ADMIN.tblCustomers TO sales_staff_role;


GRANT SELECT, UPDATE ON ADMIN.tblBook TO inventory_clerk_role;

-- Grant Roles to Users

GRANT bookstore_manager_role TO bookstore_manager;

GRANT sales_staff_role TO sales_staff;

GRANT inventory_clerk_role TO inventory_clerk;

--Implementing Password Security Policys 

ALTER PROFILE DEFAULT LIMIT
FAILED_LOGIN_ATTEMPTS 3
PASSWORD_LIFE_TIME 30;

--Verify Users

SELECT username, account_status
FROM dba_users
WHERE username IN (
'BOOKSTORE_MANAGER',
'SALES_STAFF',
'INVENTORY_CLERK'
);

--Verify Roles
SELECT role
FROM dba_roles
WHERE role IN (
'BOOKSTORE_MANAGER_ROLE',
'SALES_STAFF_ROLE',
'INVENTORY_CLERK_ROLE'
);

--Verify Role Assignments

SELECT grantee, granted_role
FROM dba_role_privs
WHERE grantee IN (
'BOOKSTORE_MANAGER',
'SALES_STAFF',
'INVENTORY_CLERK'
);

--Verifying table privileges

SELECT grantee, owner, table_name, privilege
FROM dba_tab_privs
WHERE grantee IN (
'BOOKSTORE_MANAGER_ROLE',
'SALES_STAFF_ROLE',
'INVENTORY_CLERK_ROLE'
)
ORDER BY grantee, table_name;

--Monitoring Active Database sessions
SELECT * 
FROM ADMIN.tblBook;

SELECT Customer_Name, Customer_Email
FROM ADMIN.tblCustomers;

SELECT c.Customer_Name,
       o.Order_ID,
       o.Order_Date
FROM ADMIN.tblCustomers c
JOIN ADMIN.tblOrder o
ON c.Customer_ID = o.tblCustomers_Customer_ID;

SELECT b.Book_Title,
       od.Quantity,
       od.Price
FROM ADMIN.tblBook b
JOIN ADMIN.tblOrderDetails od
ON b.Book_ID = od.tblBook_Book_ID;

--Monitor Database Activity
SELECT username,
       status,
       machine,
       program
FROM v$session
WHERE username IS NOT NULL;

--




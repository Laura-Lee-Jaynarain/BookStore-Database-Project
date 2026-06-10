-- SAMPLE DATA

-- Authors
INSERT INTO ADMIN.tblAuthors (Author_ID, Author_Name) VALUES (1, 'J.K. Rowling');
INSERT INTO ADMIN.tblAuthors (Author_ID, Author_Name) VALUES (2, 'George Orwell');
INSERT INTO ADMIN.tblAuthors (Author_ID, Author_Name) VALUES (3, 'Yuval Noah Harari');
INSERT INTO ADMIN.tblAuthors (Author_ID, Author_Name) VALUES (4, 'Chimamanda Ngozi Adichie');
INSERT INTO ADMIN.tblAuthors (Author_ID, Author_Name) VALUES (5, 'Frank Herbert');
INSERT INTO ADMIN.tblAuthors (Author_ID, Author_Name) VALUES (6, 'J.R.R. Tolkien');

-- Books
INSERT INTO ADMIN.tblBook (Book_ID, Book_Title, Book_Publisher, Book_Publication_Date, Book_Price, Quantity_Stock)
VALUES (1, 'Harry Potter and the Philosopher''s Stone', 'Bloomsbury', DATE '1997-06-26', 299.99, 50);
INSERT INTO ADMIN.tblBook (Book_ID, Book_Title, Book_Publisher, Book_Publication_Date, Book_Price, Quantity_Stock)
VALUES (2, 'Nineteen Eighty-Four', 'Secker & Warburg', DATE '1949-06-08', 189.99, 35);
INSERT INTO ADMIN.tblBook (Book_ID, Book_Title, Book_Publisher, Book_Publication_Date, Book_Price, Quantity_Stock)
VALUES (3, 'Sapiens: A Brief History of Humankind', 'Harper Collins', DATE '2011-01-01', 350.00, 20);
INSERT INTO ADMIN.tblBook (Book_ID, Book_Title, Book_Publisher, Book_Publication_Date, Book_Price, Quantity_Stock)
VALUES (4, 'Half of a Yellow Sun', 'Fourth Estate', DATE '2006-08-11', 225.50, 15);
INSERT INTO ADMIN.tblBook (Book_ID, Book_Title, Book_Publisher, Book_Publication_Date, Book_Price, Quantity_Stock)
VALUES (5, 'Dune', 'Chilton Books', DATE '1965-08-01', 275.00, 40);
INSERT INTO ADMIN.tblBook (Book_ID, Book_Title, Book_Publisher, Book_Publication_Date, Book_Price, Quantity_Stock)
VALUES (6, 'The Lord of the Rings', 'Allen & Unwin', DATE '1954-07-29', 499.99, 25);
INSERT INTO ADMIN.tblBook (Book_ID, Book_Title, Book_Publisher, Book_Publication_Date, Book_Price, Quantity_Stock)
VALUES (7, 'Animal Farm', 'Secker & Warburg', DATE '1945-08-17', 149.99, 60);

-- Book-Author
INSERT INTO ADMIN.rel_Book_Author (tblAuthors_Author_ID, tblBook_Book_ID) VALUES (1, 1);
INSERT INTO ADMIN.rel_Book_Author (tblAuthors_Author_ID, tblBook_Book_ID) VALUES (2, 2);
INSERT INTO ADMIN.rel_Book_Author (tblAuthors_Author_ID, tblBook_Book_ID) VALUES (3, 3);
INSERT INTO ADMIN.rel_Book_Author (tblAuthors_Author_ID, tblBook_Book_ID) VALUES (4, 4);
INSERT INTO ADMIN.rel_Book_Author (tblAuthors_Author_ID, tblBook_Book_ID) VALUES (5, 5);
INSERT INTO ADMIN.rel_Book_Author (tblAuthors_Author_ID, tblBook_Book_ID) VALUES (6, 6);
INSERT INTO ADMIN.rel_Book_Author (tblAuthors_Author_ID, tblBook_Book_ID) VALUES (2, 7);

-- Customers
INSERT INTO ADMIN.tblCustomers (Customer_ID, Customer_Name, Customer_Address, Customer_Email)
VALUES (1, 'Alice Nkosi', '12 Oak Street, Johannesburg', 'alice.nkosi@email.com');
INSERT INTO ADMIN.tblCustomers (Customer_ID, Customer_Name, Customer_Address, Customer_Email)
VALUES (2, 'Brian Mokoena', '45 Maple Ave, Pretoria', 'brian.mokoena@email.com');
INSERT INTO ADMIN.tblCustomers (Customer_ID, Customer_Name, Customer_Address, Customer_Email)
VALUES (3, 'Carla Dlamini', '8 Pine Road, Cape Town', 'carla.dlamini@email.com');
INSERT INTO ADMIN.tblCustomers (Customer_ID, Customer_Name, Customer_Address, Customer_Email)
VALUES (4, 'David Sithole', '3 Birch Lane, Durban', 'david.sithole@email.com');
INSERT INTO ADMIN.tblCustomers (Customer_ID, Customer_Name, Customer_Address, Customer_Email)
VALUES (5, 'Emma van der Berg', '77 Cedar Blvd, Bloemfontein', 'emma.vdb@email.com');

-- Orders
INSERT INTO ADMIN.tblOrder (Order_ID, Order_Date, Order_Time, tblCustomers_Customer_ID)
VALUES (1, DATE '2026-01-10', TIMESTAMP '2026-01-10 09:30:00', 1);
INSERT INTO ADMIN.tblOrder (Order_ID, Order_Date, Order_Time, tblCustomers_Customer_ID)
VALUES (2, DATE '2026-01-15', TIMESTAMP '2026-01-15 14:05:00', 2);
INSERT INTO ADMIN.tblOrder (Order_ID, Order_Date, Order_Time, tblCustomers_Customer_ID)
VALUES (3, DATE '2026-02-03', TIMESTAMP '2026-02-03 11:20:00', 1);
INSERT INTO ADMIN.tblOrder (Order_ID, Order_Date, Order_Time, tblCustomers_Customer_ID)
VALUES (4, DATE '2026-02-20', TIMESTAMP '2026-02-20 16:45:00', 3);
INSERT INTO ADMIN.tblOrder (Order_ID, Order_Date, Order_Time, tblCustomers_Customer_ID)
VALUES (5, DATE '2026-03-05', TIMESTAMP '2026-03-05 10:00:00', 5);

-- Order Details
INSERT INTO ADMIN.tblOrderDetails (OrderDetails_ID, Quantity, Price, tblOrder_Order_ID, tblBook_Book_ID)
VALUES (1, 2, 299.99, 1, 1);
INSERT INTO ADMIN.tblOrderDetails (OrderDetails_ID, Quantity, Price, tblOrder_Order_ID, tblBook_Book_ID)
VALUES (2, 1, 189.99, 1, 2);
INSERT INTO ADMIN.tblOrderDetails (OrderDetails_ID, Quantity, Price, tblOrder_Order_ID, tblBook_Book_ID)
VALUES (3, 1, 350.00, 2, 3);
INSERT INTO ADMIN.tblOrderDetails (OrderDetails_ID, Quantity, Price, tblOrder_Order_ID, tblBook_Book_ID)
VALUES (4, 3, 275.00, 3, 5);
INSERT INTO ADMIN.tblOrderDetails (OrderDetails_ID, Quantity, Price, tblOrder_Order_ID, tblBook_Book_ID)
VALUES (5, 1, 499.99, 4, 6);
INSERT INTO ADMIN.tblOrderDetails (OrderDetails_ID, Quantity, Price, tblOrder_Order_ID, tblBook_Book_ID)
VALUES (6, 2, 225.50, 5, 4);
INSERT INTO ADMIN.tblOrderDetails (OrderDetails_ID, Quantity, Price, tblOrder_Order_ID, tblBook_Book_ID)
VALUES (7, 1, 149.99, 5, 7);

COMMIT;
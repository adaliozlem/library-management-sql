{\rtf1\ansi\ansicpg1252\cocoartf2868
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fmodern\fcharset0 Courier;\f1\fmodern\fcharset0 Courier-Oblique;}
{\colortbl;\red255\green255\blue255;\red195\green123\blue90;\red19\green20\blue21;\red174\green176\blue183;
\red185\green101\blue173;\red89\green158\blue96;\red38\green157\blue169;\red103\green107\blue114;\red72\green151\blue245;
}
{\*\expandedcolortbl;;\csgenericrgb\c76471\c48235\c35294;\csgenericrgb\c7451\c7843\c8235;\csgenericrgb\c68235\c69020\c71765;
\csgenericrgb\c72549\c39608\c67843;\csgenericrgb\c34902\c61961\c37647;\csgenericrgb\c14902\c61569\c66275;\csgenericrgb\c40392\c41961\c44706;\csgenericrgb\c28235\c59216\c96078;
}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx560\tx1120\tx1680\tx2240\tx2800\tx3360\tx3920\tx4480\tx5040\tx5600\tx6160\tx6720\pardirnatural\partightenfactor0

\f0\fs26 \cf2 \cb3 INSERT INTO \cf4 authors (\cf5 first_name\cf4 , \cf5 last_name\cf4 , \cf5 birth_year\cf4 , \cf5 nationality\cf4 )\
\cf2 VALUES\
    \cf4 (\cf6 'George'\cf4 , \cf6 'Orwell'\cf4 , \cf7 1903\cf4 , \cf6 'British'\cf4 ),\
    (\cf6 'Jane'\cf4 , \cf6 'Austen'\cf4 , \cf7 1775\cf4 , \cf6 'British'\cf4 ),\
    (\cf6 'J.R.R.'\cf4 , \cf6 'Tolkien'\cf4 , \cf7 1892\cf4 , \cf6 'British'\cf4 ),\
    (\cf6 'Agatha'\cf4 , \cf6 'Christie'\cf4 , \cf7 1890\cf4 , \cf6 'British'\cf4 ),\
    (\cf6 'Harper'\cf4 , \cf6 'Lee'\cf4 , \cf7 1926\cf4 , \cf6 'American'\cf4 ),\
    (\cf6 'F. Scott'\cf4 , \cf6 'Fitzgerald'\cf4 , \cf7 1896\cf4 , \cf6 'American'\cf4 ),\
    (\cf6 'J.K.'\cf4 , \cf6 'Rowling'\cf4 , \cf7 1965\cf4 , \cf6 'British'\cf4 ),\
    (\cf6 'Ernest'\cf4 , \cf6 'Hemingway'\cf4 , \cf7 1899\cf4 , \cf6 'American'\cf4 );\
\
\cf2 SELECT \cf4 * \cf2 FROM \cf4 authors;\
\cf2 SELECT \cf5 author_id\cf4 , \cf5 first_name\cf4 , \cf5 last_name \cf2 FROM \cf4 authors;\
\cf8 -- TRUNCATE authors RESTART IDENTITY CASCADE;\
\
\
\cf2 INSERT INTO \cf4 books (\cf5 title\cf4 , \cf5 author_id\cf4 , \cf5 isbn\cf4 , \cf5 publication_year\cf4 , \cf5 genre\cf4 , \cf5 price\cf4 , \cf5 stock_quantity\cf4 )\
\cf2 VALUES\
    \cf4 (\cf6 '1984'\cf4 , \cf7 1\cf4 , \cf6 '978-0451524935'\cf4 , \cf7 1949\cf4 , \cf6 'Dystopian'\cf4 , \cf7 12.99\cf4 , \cf7 15\cf4 ),\
    (\cf6 'Animal Farm'\cf4 , \cf7 1\cf4 , \cf6 '978-0451526342'\cf4 , \cf7 1945\cf4 , \cf6 'Political Satire'\cf4 , \cf7 10.99\cf4 , \cf7 20\cf4 ),\
    (\cf6 'Pride and Prejudice'\cf4 , \cf7 2\cf4 , \cf6 '978-0141439518'\cf4 , \cf7 1813\cf4 , \cf6 'Romance'\cf4 , \cf7 11.99\cf4 , \cf7 18\cf4 ),\
    (\cf6 'The Hobbit'\cf4 , \cf7 3\cf4 , \cf6 '978-0547928227'\cf4 , \cf7 1937\cf4 , \cf6 'Fantasy'\cf4 , \cf7 16.99\cf4 , \cf7 12\cf4 ),\
    (\cf6 'The Lord of the Rings'\cf4 , \cf7 3\cf4 , \cf6 '978-0544003415'\cf4 , \cf7 1954\cf4 , \cf6 'Fantasy'\cf4 , \cf7 24.99\cf4 , \cf7 8\cf4 ),\
    (\cf6 'Murder on the Orient Express'\cf4 , \cf7 4\cf4 , \cf6 '978-0062693662'\cf4 , \cf7 1934\cf4 , \cf6 'Mystery'\cf4 , \cf7 13.99\cf4 , \cf7 14\cf4 ),\
    (\cf6 'To Kill a Mockingbird'\cf4 , \cf7 5\cf4 , \cf6 '978-0061120084'\cf4 , \cf7 1960\cf4 , \cf6 'Fiction'\cf4 , \cf7 14.99\cf4 , \cf7 16\cf4 ),\
    (\cf6 'The Great Gatsby'\cf4 , \cf7 6\cf4 , \cf6 '978-0743273565'\cf4 , \cf7 1925\cf4 , \cf6 'Fiction'\cf4 , \cf7 12.50\cf4 , \cf7 22\cf4 ),\
    (\cf6 'Harry Potter and the Philosopher\cf4 ''\cf6 s Stone'\cf4 , \cf7 7\cf4 , \cf6 '978-0439708180'\cf4 , \cf7 1997\cf4 , \cf6 'Fantasy'\cf4 , \cf7 19.99\cf4 , \cf7 25\cf4 ),\
    (\cf6 'The Old Man and the Sea'\cf4 , \cf7 8\cf4 , \cf6 '978-0684801223'\cf4 , \cf7 1952\cf4 , \cf6 'Fiction'\cf4 , \cf7 11.50\cf4 , \cf7 10\cf4 );\
\
\cf8 --DELETE FROM books;  -- Already cleaned\
\
\cf2 SELECT \cf4 * \cf2 FROM \cf4 books;\
\cf2 SELECT 
\f1\i \cf9 COUNT
\f0\i0 \cf4 (*) \cf2 FROM \cf4 books;\
\
\
\cf2 INSERT INTO \cf4 members (\cf5 first_name\cf4 , \cf5 last_name\cf4 , \cf5 email\cf4 , \cf5 phone\cf4 , \cf5 membership_type\cf4 )\
\cf2 VALUES\
    \cf4 (\cf6 'Alice'\cf4 , \cf6 'Johnson'\cf4 , \cf6 'alice.j@email.com'\cf4 , \cf6 '07700123456'\cf4 , \cf6 'Premium'\cf4 ),\
    (\cf6 'Bob'\cf4 , \cf6 'Smith'\cf4 , \cf6 'bob.smith@email.com'\cf4 , \cf6 '07700234567'\cf4 , \cf6 'Standard'\cf4 ),\
    (\cf6 'Carol'\cf4 , \cf6 'Williams'\cf4 , \cf6 'carol.w@email.com'\cf4 , \cf6 '07700345678'\cf4 , \cf6 'Standard'\cf4 ),\
    (\cf6 'David'\cf4 , \cf6 'Brown'\cf4 , \cf6 'david.b@email.com'\cf4 , \cf6 '07700456789'\cf4 , \cf6 'Premium'\cf4 ),\
    (\cf6 'Emma'\cf4 , \cf6 'Davis'\cf4 , \cf6 'emma.d@email.com'\cf4 , \cf6 '07700567890'\cf4 , \cf6 'Standard'\cf4 );\
\
\cf8 -- TRUNCATE members RESTART IDENTITY CASCADE;\
\
\
\cf2 INSERT INTO \cf4 loans (\cf5 book_id\cf4 , \cf5 member_id\cf4 , \cf5 loan_date\cf4 , \cf5 due_date\cf4 , \cf5 return_date\cf4 , \cf5 status\cf4 )\
\cf2 VALUES\
    \cf4 (\cf7 1\cf4 , \cf7 1\cf4 , \cf6 '2025-02-01'\cf4 , \cf6 '2025-02-15'\cf4 , \cf2 NULL\cf4 , \cf6 'Active'\cf4 ),\
    (\cf7 3\cf4 , \cf7 2\cf4 , \cf6 '2025-02-05'\cf4 , \cf6 '2025-02-19'\cf4 , \cf6 '2025-02-18'\cf4 , \cf6 'Returned'\cf4 ),\
    (\cf7 5\cf4 , \cf7 3\cf4 , \cf6 '2025-01-20'\cf4 , \cf6 '2025-02-03'\cf4 , \cf2 NULL\cf4 , \cf6 'Overdue'\cf4 ),\
    (\cf7 7\cf4 , \cf7 1\cf4 , \cf6 '2025-02-10'\cf4 , \cf6 '2025-02-24'\cf4 , \cf2 NULL\cf4 , \cf6 'Active'\cf4 ),\
    (\cf7 9\cf4 , \cf7 4\cf4 , \cf6 '2025-02-12'\cf4 , \cf6 '2025-02-26'\cf4 , \cf2 NULL\cf4 , \cf6 'Active'\cf4 ),\
    (\cf7 2\cf4 , \cf7 5\cf4 , \cf6 '2025-02-08'\cf4 , \cf6 '2025-02-22'\cf4 , \cf2 NULL\cf4 , \cf6 'Active'\cf4 );\
\
\
\cf2 SELECT \cf4 * \cf2 FROM \cf4 members;\
\cf2 SELECT \cf4 * \cf2 FROM \cf4 loans;\
\
\
\cf2 SELECT \cf6 'authors' \cf2 AS table_name\cf4 , 
\f1\i \cf9 COUNT
\f0\i0 \cf4 (*) \cf2 FROM \cf4 authors\
\cf2 UNION ALL\
SELECT \cf6 'books'\cf4 , 
\f1\i \cf9 COUNT
\f0\i0 \cf4 (*) \cf2 FROM \cf4 books\
\cf2 UNION ALL\
SELECT \cf6 'members'\cf4 , 
\f1\i \cf9 COUNT
\f0\i0 \cf4 (*) \cf2 FROM \cf4 members\
\cf2 UNION ALL\
SELECT \cf6 'loans'\cf4 , 
\f1\i \cf9 COUNT
\f0\i0 \cf4 (*) \cf2 FROM \cf4 loans;\
\
\
}
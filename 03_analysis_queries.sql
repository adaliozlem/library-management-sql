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

\f0\fs26 \cf2 \cb3 SELECT \cf4 * \cf2 FROM \cf4 books;\
\
\cf2 SELECT \cf4 * \cf2 FROM \cf4 authors\
\cf2 WHERE \cf5 nationality \cf4 = \cf6 'British'\cf4 ;\
\
\cf2 SELECT \cf5 title\cf4 , \cf5 price\
\cf2 FROM \cf4 books\
\cf2 ORDER BY \cf5 price \cf2 ASC\cf4 ;\
\
\cf2 SELECT \cf5 title\cf4 , \cf5 genre\cf4 , \cf5 price\
\cf2 FROM \cf4 books\
\cf2 WHERE \cf5 genre \cf4 = \cf6 'Fantasy'\cf4 ;\
\
\cf2 SELECT \cf5 title\cf4 , \cf5 publication_year\
\cf2 FROM \cf4 books\
\cf2 WHERE \cf5 publication_year \cf4 > \cf7 1950\
\cf2 ORDER BY \cf5 publication_year\cf4 ;\
\
\
\
\cf8 -- JOIN QUERIES - Combining Tables\
\
\cf2 SELECT\
    \cf4 b.\cf5 title\cf4 ,\
    a.\cf5 first_name \cf4 || \cf6 ' ' \cf4 || a.\cf5 last_name \cf2 AS \cf4 author_name,\
    b.\cf5 publication_year\cf4 ,\
    b.\cf5 price\
\cf2 FROM \cf4 books b\
\cf2 JOIN \cf4 authors a \cf2 ON \cf4 b.\cf5 author_id \cf4 = a.\cf5 author_id\
\cf2 ORDER BY \cf4 b.\cf5 title\cf4 ;\
\
\
\cf2 SELECT\
    \cf4 b.\cf5 title\cf4 ,\
    a.\cf5 first_name \cf4 || \cf6 ' ' \cf4 || a.\cf5 last_name \cf2 AS \cf4 author,\
    a.\cf5 nationality\cf4 ,\
    b.\cf5 genre\
\cf2 FROM \cf4 books b\
\cf2 JOIN \cf4 authors a \cf2 ON \cf4 b.\cf5 author_id \cf4 = a.\cf5 author_id\
\cf2 WHERE \cf4 a.\cf5 nationality \cf4 = \cf6 'British'\cf4 ;\
\
\
\cf2 SELECT\
    \cf4 a.\cf5 first_name \cf4 || \cf6 ' ' \cf4 || a.\cf5 last_name \cf2 AS \cf4 author_name,\
    
\f1\i \cf9 COUNT
\f0\i0 \cf4 (*) \cf2 AS \cf4 book_count\
\cf2 FROM \cf4 authors a\
\cf2 JOIN \cf4 books b \cf2 ON \cf4 a.\cf5 author_id \cf4 = b.\cf5 author_id\
\cf2 GROUP BY \cf4 a.\cf5 author_id\cf4 , a.\cf5 first_name\cf4 , a.\cf5 last_name\
\cf2 ORDER BY \cf4 book_count \cf2 DESC\cf4 ;\
\
\
\cf2 SELECT\
    m\cf4 .\cf5 first_name \cf4 || \cf6 ' ' \cf4 || \cf2 m\cf4 .\cf5 last_name \cf2 AS \cf4 member,\
    b.\cf5 title\cf4 ,\
    l.\cf5 loan_date\cf4 ,\
    l.\cf5 due_date\cf4 ,\
    l.\cf5 status\
\cf2 FROM \cf4 loans l\
\cf2 JOIN \cf4 members \cf2 m\
    ON \cf4 l.\cf5 member_id \cf4 = \cf2 m\cf4 .\cf5 member_id\
\cf2 JOIN \cf4 books b\
    \cf2 ON \cf4 l.\cf5 book_id \cf4 = b.\cf5 book_id\
\cf2 ORDER BY \cf4 l.\cf5 loan_date\cf4 ;\
\
\
\cf2 SELECT\
    m\cf4 .\cf5 first_name \cf4 || \cf6 ' ' \cf4 || \cf2 m\cf4 .\cf5 last_name \cf2 AS \cf4 member,\
    b.\cf5 title\cf4 ,\
    l.\cf5 due_date\
\cf2 FROM \cf4 loans l\
\cf2 JOIN \cf4 members \cf2 m ON \cf4 l.\cf5 member_id \cf4 = \cf2 m\cf4 .\cf5 member_id\
\cf2 JOIN \cf4 books b \cf2 ON \cf4 l.\cf5 book_id \cf4 = b.\cf5 book_id\
\cf2 WHERE \cf4 l.\cf5 return_date \cf2 IS NULL\cf4 ;\
\
\
\cf2 SELECT\
    m\cf4 .\cf5 first_name \cf4 || \cf6 ' ' \cf4 || \cf2 m\cf4 .\cf5 last_name \cf2 AS \cf4 member,\
    b.\cf5 title\cf4 ,\
    l.\cf5 due_date\cf4 ,\
    
\f1\i \cf9 CURRENT_DATE 
\f0\i0 \cf4 - l.\cf5 due_date \cf2 AS \cf4 days_overdue\
\cf2 FROM \cf4 loans l\
\cf2 JOIN \cf4 members \cf2 m ON \cf4 l.\cf5 member_id \cf4 = \cf2 m\cf4 .\cf5 member_id\
\cf2 JOIN \cf4 books b \cf2 ON \cf4 l.\cf5 book_id \cf4 = b.\cf5 book_id\
\cf2 WHERE \cf4 l.\cf5 return_date \cf2 IS NULL\
  AND \cf4 l.\cf5 due_date \cf4 < 
\f1\i \cf9 CURRENT_DATE
\f0\i0 \cf4 ;\
\
\
\cf2 SELECT\
    \cf4 b.\cf5 title\cf4 ,\
    
\f1\i \cf9 COUNT
\f0\i0 \cf4 (*) \cf2 AS \cf4 total_loans\
\cf2 FROM \cf4 loans l\
\cf2 JOIN \cf4 books b \cf2 ON \cf4 l.\cf5 book_id \cf4 = b.\cf5 book_id\
\cf2 GROUP BY \cf4 b.\cf5 title\
\cf2 ORDER BY \cf4 total_loans \cf2 DESC\cf4 ;\
\
\
}
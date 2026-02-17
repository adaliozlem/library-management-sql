{\rtf1\ansi\ansicpg1252\cocoartf2868
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fmodern\fcharset0 Courier;\f1\fmodern\fcharset0 Courier-Oblique;}
{\colortbl;\red255\green255\blue255;\red195\green123\blue90;\red19\green20\blue21;\red174\green176\blue183;
\red185\green101\blue173;\red38\green157\blue169;\red72\green151\blue245;\red89\green158\blue96;}
{\*\expandedcolortbl;;\csgenericrgb\c76471\c48235\c35294;\csgenericrgb\c7451\c7843\c8235;\csgenericrgb\c68235\c69020\c71765;
\csgenericrgb\c72549\c39608\c67843;\csgenericrgb\c14902\c61569\c66275;\csgenericrgb\c28235\c59216\c96078;\csgenericrgb\c34902\c61961\c37647;}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx560\tx1120\tx1680\tx2240\tx2800\tx3360\tx3920\tx4480\tx5040\tx5600\tx6160\tx6720\pardirnatural\partightenfactor0

\f0\fs26 \cf2 \cb3 CREATE TABLE \cf4 authors (\
    \cf5 author_id \cf2 SERIAL PRIMARY KEY\cf4 ,\
    \cf5 first_name \cf2 VARCHAR\cf4 (\cf6 50\cf4 ) \cf2 NOT NULL\cf4 ,\
    \cf5 last_name \cf2 VARCHAR\cf4 (\cf6 50\cf4 ) \cf2 NOT NULL\cf4 ,\
    \cf5 birth_year \cf2 INTEGER\cf4 ,\
    \cf5 nationality \cf2 VARCHAR\cf4 (\cf6 50\cf4 ),\
    \cf5 created_at \cf2 TIMESTAMP DEFAULT 
\f1\i \cf7 CURRENT_TIMESTAMP\

\f0\i0 \cf4 );\
\
\cf2 CREATE TABLE \cf4 books (\
    \cf5 book_id \cf2 SERIAL PRIMARY KEY\cf4 ,\
    \cf5 title \cf2 VARCHAR\cf4 (\cf6 200\cf4 ) \cf2 NOT NULL\cf4 ,\
    \cf5 author_id \cf2 INTEGER REFERENCES \cf4 authors (\cf5 author_id\cf4 ),\
    \cf5 isbn \cf2 VARCHAR\cf4 (\cf6 20\cf4 ) \cf2 UNIQUE\cf4 ,\
    \cf5 publication_year \cf2 INTEGER\cf4 ,\
    \cf5 genre \cf2 VARCHAR\cf4 (\cf6 50\cf4 ),\
    \cf5 price \cf2 DECIMAL\cf4 (\cf6 10\cf4 , \cf6 2\cf4 ),\
    \cf5 stock_quantity \cf2 INTEGER DEFAULT \cf6 0\cf4 ,\
    \cf5 created_at \cf2 TIMESTAMP DEFAULT 
\f1\i \cf7 CURRENT_TIMESTAMP\

\f0\i0 \cf4 );\
\
\cf2 CREATE TABLE \cf4 members (\
    \cf5 member_id \cf2 SERIAL PRIMARY KEY\cf4 ,\
    \cf5 first_name \cf2 VARCHAR\cf4 (\cf6 50\cf4 ) \cf2 NOT NULL\cf4 ,\
    \cf5 last_name \cf2 VARCHAR\cf4 (\cf6 50\cf4 ) \cf2 NOT NULL\cf4 ,\
    \cf5 email \cf2 VARCHAR\cf4 (\cf6 100\cf4 ) \cf2 UNIQUE NOT NULL\cf4 ,\
    \cf5 phone \cf2 VARCHAR\cf4 (\cf6 20\cf4 ),\
    \cf5 membership_date \cf2 DATE DEFAULT 
\f1\i \cf7 CURRENT_DATE
\f0\i0 \cf4 ,\
    \cf5 membership_type \cf2 VARCHAR\cf4 (\cf6 20\cf4 ) \cf2 DEFAULT \cf8 'Standard'\cf4 ,\
    \cf5 created_at \cf2 TIMESTAMP DEFAULT 
\f1\i \cf7 CURRENT_TIMESTAMP\

\f0\i0 \cf4 );\
\
\cf2 CREATE TABLE \cf4 loans (\
    \cf5 loan_id \cf2 SERIAL PRIMARY KEY\cf4 ,\
    \cf5 book_id \cf2 INTEGER REFERENCES \cf4 books(\cf5 book_id\cf4 ),\
    \cf5 member_id \cf2 INTEGER REFERENCES \cf4 members(\cf5 member_id\cf4 ),\
    \cf5 loan_date \cf2 DATE DEFAULT 
\f1\i \cf7 CURRENT_DATE
\f0\i0 \cf4 ,\
    \cf5 due_date \cf2 DATE\cf4 ,\
    \cf5 return_date \cf2 DATE\cf4 ,\
    \cf5 status \cf2 VARCHAR\cf4 (\cf6 20\cf4 ) \cf2 DEFAULT \cf8 'Active'\cf4 ,\
    \cf5 created_at \cf2 TIMESTAMP DEFAULT 
\f1\i \cf7 CURRENT_TIMESTAMP\

\f0\i0 \cf4 );\
}
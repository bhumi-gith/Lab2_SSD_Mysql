Lab 2: SQL - Stored Procedures and Cursors
Course Code- CS6.302 - Software System Development 
Student: Bhumika Mehndiratta 
Roll Number: 2025204025
Submission Date: 16 Aug 2025 


Git Repository Link: https://github.com/bhumi-gith/Lab2_SSD_Mysql
----------------------------------------------------


Steps to execute the scripts:
------------------------------

1. Open MySQL Workbench and connect to your local MySQL server.

2. Create the required tables and insert sample data using the provided SQL statements.

3. Execute each of the following scripts in order by opening them in MySQL Workbench:
-------------------------------------------------------------------------------------

a) Open and run the contents of q1.sql for stored procedure ListAllSubscribers()

b) Open and run the contents of q2.sql for stored procedure GetWatchHistoryBySubscriber(IN Watch_Time_Subscriber_Subcriber_ID INT)

c) Open and run the contents of q3.sql for stored procedure AddSubscriberIfNotExists(IN Subsciber_Name_New VARCHAR(100))

d) Open and run the contents of q4.sql for stored procedure SendWatchTimeReport()

e) Open and run the contents of q5.sql for stored procedure Print_All_Subscribers_WatchHistory()


4. Test the procedures by executing the following CALL statements in the query editor to verify the output:
---------------------------------------------------------------------------------------------------------

a) CALL ListAllSubscribers();
- Description: Uses a cursor to iterate through all subscribers and prints their names.

b) CALL GetWatchHistoryBySubscriber(IN Watch_Time_Subscriber_Subcriber_ID INT);
-Description: Returns all shows watched by the subscriber along with watch time.

c) CALL AddSubscriberIfNotExists(IN Subsciber_Name_New VARCHAR(100));
-Description: Adds a new subscriber into the Subscribers table if the name doesn't already exist.

d) CALL SendWatchTimeReport();
-Description: Calls GetWatchHistoryBySubscriber() for all subscribers who have watched at least one show.

e) CALL Print_All_Subscribers_WatchHistory()
  - Description: Uses a cursor to loop through each subscriber and calls GetWatchHistoryBySubscriber() to print their watch history.



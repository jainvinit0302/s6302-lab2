
Steps to execute the scripts:

1. Open MySQL Workbench and connect to your database.
2. Create the tables and insert sample data given in the lab instructions.
3. For each question:
    a. Open and run q1.sql – creates ListAllSubscribers()
    b. Open and run q2.sql – creates GetWatchHistoryBySubscriber()
    c. Open and run q3.sql – creates AddSubscriberIfNotExists()
    d. Open and run q4.sql – creates SendWatchTimeReport()
    e. Open and run q5.sql – creates PrintAllWatchHistories()
4. To test the procedures, use calls like:
      CALL ListAllSubscribers();
      CALL GetWatchHistoryBySubscriber(1);
      CALL AddSubscriberIfNotExists('John Doe');
      CALL SendWatchTimeReport();
      CALL PrintAllWatchHistories();

---

Git Repository Link:

https://github.com/jainvinit0302/s6302-lab2.git

(Replace the link above with your actual GitHub repository)


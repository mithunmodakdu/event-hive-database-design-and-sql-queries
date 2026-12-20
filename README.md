# EventHive — Database Design & SQL Queries


## Project Overview
EventHive is a PostgreSQL database project for an event management system. We can store data in users, events and bookings tables. User with organizer role can store events data and manage bookings data. We can find useful information such as which events have no bookings, which tech events have available seats, and how much revenue popular events have earned.

This project shows how to design a relational database using primary keys, foreign keys, and constraints. It covers important SQL concepts: INNER JOIN, NOT EXISTS, WHERE, AND, ORDER BY, GROUP BY, HAVING, COUNT, and SUM.


## Design Considerations
- EventHive database has three tables: users, events, and bookings.
- User with organizer role can create many events, but each event has one organizer.
- Both attendees and organizers can book events, but organizers cannot book their own events.
- A user can book the same event more than once.
- User roles and booking statuses use CHECK constraints.
- Total seats of Event is considered as starting available seats for that event.
- Confirmed bookings reduce available seats, while cancelled bookings restore them.
- Cancelled bookings remain in the booking history but they are excluded from total tickets sold and revenue calculation.
- Booking total price are saved at the time of booking. It is not affected by ticket prices change later.
- All tables have automatic created_at and updated_at timestamps.



## Database Tables

### Users Table
Stores the user who will organize events or will book events.

Attributes:
- id (Primary Key, auto-generated)
- name (required)
- email (Unique, required)
- password (hashed)
- role (attendee or organizer, default attendee)
- created_at, 
- updated_at


### Events Table
Stores the events organized by the user whose role is organizer.

Attributes:
- id (Primary Key, auto-generated)
- title (required)
- description
- category (required)
- date (required, timestamp for date and time)
- location 
- total_seats (0 or more )
- available_seats (between 0 and total_seats)
- price (0 or more, two decimal places)
- organizer_id (Foreign Key referencing users)
- created_at, 
- updated_at


### Bookings Table
Stores every time a user book an event. Both roles(attendee or organizer) can book an event. An organizer can only book tickets for events run by other organizer. It is linked with users and events tables.

Attributes:
- id (Primary Key, auto-generated)
- event_id (Foreign Key referencing events)
- attendee_id (Foreign Key referencing users)
- tickets_booked (greater than 0)
- total_price (number of tickets multiplied by the ticket price)
- status (confirmed or cancelled, default confirmed)
- created_at, 
- updated_at


## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|:---:|:---:|---|
| User → Events | 1:N | N:1 | An organizer can run zero or more events. Each event has one organizer. |
| User → Bookings | 1:N | N:1 | A user can make zero or more bookings. Each booking belongs to one user. |
| Event → Bookings | 1:N | N:1 | An event can have zero or more bookings. Each booking is for one event. |
| Users ↔ Events | M:N | M:N | A user can attend many events, and an event can have many attendees.|



## ERD
[Link to EventHive ERD](https://drawsql.app/teams/mithun-modak/diagrams/event-hive)


## Explanation of Queries written in queries.sql file 

All four queries are written in the queries.sql file, in order, and each one is labelled with a comment.

### Query 1: INNER JOIN
Requirement:  
Show every booking with booking ID, attendee’s name, event ID, event title, ticket quantity, original booking total, status. Include cancelled bookings and order by booking ID from lowest to highest.

Explanation:  
The bookings table is joined to users through user id and to events through event id, both with INNER JOIN. Every booking has a valid user and a valid event because of the foreign keys, so no booking is lost. Confirmed and cancelled both bookings appear, and ORDER BY booking ID gives the required order.


### Query 2: NOT EXISTS
Requirement:  
Find events that have never received a booking. An event with only cancelled bookings still has booking history.

Explanation:  
NOT EXISTS is used in a WHERE clause to filter events rows when subquery returns zero bookings rows.
An event with only cancelled bookings still has booking history, so it is not returned. 


### Query 3: WHERE, AND and ORDER BY
Requirement: 
Find tech category events that have at least one available seat and start on or after 1 February 2027 at 09:00 in Dhaka (2027-02-01 09:00:00+06).

Explanation:  
Three conditions 1. category is tech, 2. available seats is greater than zero, 3. event start date is on or after 2027-02-01 09:00:00+06 are joined with AND in WHERE clause.
The >= operator includes events records that start on or after 2027-02-01 09:00:00+06.
Events with zero available seats are filtered out.
The result returns the event ID, title, available seats and price. It is sorted by event date, then by event ID, both in ascending order.


### Query 4: WHERE, GROUP BY, HAVING, COUNT and SUM
Requirement:  
List events that have more than two confirmed bookings. For each qualifying event, display the event ID, title, number of confirmed bookings, total tickets sold, and total revenue generated from confirmed bookings. Keep events with the same title separate by grouping them using their event ID. Sort the results by revenue in descending order. If two events have the same revenue, sort them by event ID in ascending order.

Explanation:  
WHERE clause filters only confirmed bookings. 
INNER JOIN connects the events and bookings tables using their event IDs.
COUNT() function calculates the number of confirmed bookings. 
SUM() function calculates the total tickets sold and total revenue for each event.
GROUP BY clause groups rows by event ID and event title so that events with the same title remain separate.
HAVING clause filters grouped results to include only events with more than two confirmed bookings.
ORDER BY clause sorts events by revenue from highest to lowest. If two events have the same revenue, the event with the smaller ID appears first.



## Key Features
- Three-table(users, events, bookings) database design with proper keys and constraints.
- Booking total prices are saved at the time of booking without being affected by later price change. 
- Seat availability is updated when bookings are confirmed or cancelled.
- INNER JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT, and SUM have been used.
- SQL queries have been tested in PostgreSQL with sample data.



## Viva Video
[Link to folder which includes 4 Viva Videos](https://drive.google.com/drive/folders/1iMeVe-Cv3hkUB6FKIjMSkTPMDiXhnahE?usp=sharing)



## Conclusion
EventHive is a simple event management database with three related tables. It shows how to manage events, bookings, available seats, ticket sales and revenue using PostgreSQL.








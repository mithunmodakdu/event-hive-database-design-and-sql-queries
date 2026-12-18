# EventHive — Database Design & SQL Queries


## Project Overview


---

## Design Considerations


---

## Database Tables

### Users Table
Stores the user who will organize events or will book events.

Attributes:
- id (Primary Key, auto-generated)
- name (required)
- email (Unique, required)
- password (required, hashed)
- role (attendee or organizer, default attendee)
- created_at, 
- updated_at


### Events Table
Stores the events organized by the user whose role is organizer.

Attributes:
- id (Primary Key, auto-generated)
- title (required)
- description (required)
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
Stores every time a user book an event. Both roles(attendee or organizer) can book an event. An organizer can only book tickets for events run by other organizer. It links users and events tables.

Attributes:
- id (Primary Key, auto-generated)
- event_id (Foreign Key referencing events)
- attendee_id (Foreign Key referencing users)
- tickets_booked (greater than 0)
- total_price (number of tickets multiplied by the ticket price)
- status (confirmed or cancelled, default confirmed)
- created_at, 
- updated_at

---
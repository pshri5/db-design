# BookMyShow Database Design Assignment
## Overview
This repository includes an implementation of a MySQL database design for a ticketing platform similar to BookMyShow that allows customers to purchase movie tickets. The database architecture incorporates all entities and relationships required to model a movie ticket booking system and adheres to normalisation standards (1NF, 2NF, 3NF, and BCNF).
## Database Structure
### Entities and Their Attributes
The database includes six main entities:
1. **Theatre** - Movie theatre information
2. **Movie** - Movie details
3. **Screen** - Screens within theatres
4. **Show** - Movie showtimes
5. **User** - Customer information
6. **Booking** - Ticket booking details
### Entity Relationship Diagram
The database follows these relationships:
- A Theatre has multiple Screens
- A Screen hosts multiple Shows
- A Movie can be shown in multiple Shows
- A User can make multiple Bookings
- A Booking is for a specific Show
## Implementation Details
### Normalization
The database design adheres to:
- **1NF**: All tables have atomic values and primary keys
- **2NF**: Non-key attributes depend on the entire primary key
- **3NF**: No transitive dependencies
- **BCNF**: For each functional dependency X → Y, X is a superkey
### Special Cases Handled
- Movies playing on multiple screens within the same theatre
- Multiple showtimes for the same movie
- Different movies on the same screen at different times

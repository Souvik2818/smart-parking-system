# Smart Parking System

A web-based parking management application built with **Java**, **Spring Boot**, **Spring Data JPA**, **JSP**, **PostgreSQL** and **Maven**. It manages parking slots, vehicle bookings and check-in/check-out records, and sends email notifications, through a server-rendered Spring MVC interface.

## Features
- **4 modules:** slot availability, booking, check-in/check-out and payment estimate
- Real-time slot availability and dynamic slot allocation for 2 vehicle types (car, bike), with EV and non-EV categories
- Spring Boot RESTful APIs for booking and slot management, following MVC architecture
- Dynamic UI built with JSP, jQuery and AJAX that updates data without full page reloads
- Booking and slot data stored in PostgreSQL through Spring Data JPA to support check-in/check-out tracking
- Email notifications

## Tech Stack
| Layer | Technology |
|---|---|
| Language | Java 8 |
| Backend | Spring Boot, Spring Data JPA, RESTful APIs, MVC |
| Frontend | JSP, jQuery, AJAX |
| Database | PostgreSQL |
| Build tool | Maven (`mvnw`) |

## Local Setup

### 1. Prerequisites
- Java 8 (JDK 1.8)
- PostgreSQL installed and running locally (default port `5432`)
- A Gmail account with 2-Step Verification and an App Password (only needed to test email notifications)

### 2. Create the database
```sql
CREATE DATABASE smartparkingsystem;
```

### 3. Configure the application
Copy `src/main/resources/application.properties.example` to `application.properties` and set your own values:
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/smartparkingsystem
spring.datasource.username=<your database username>
spring.datasource.password=<your database password>
spring.mail.username=<your Gmail address>
spring.mail.password=<your Gmail app password>
```
Never commit real passwords to the repository.

### 4. Run the application
```bash
git clone https://github.com/Souvik2818/smart-parking-system.git
cd smart-parking-system
./mvnw spring-boot:run
```
Open `http://localhost:8081` in your browser.

## Author
**Souvik Singha Roy**: [LinkedIn](https://www.linkedin.com/in/souvik-singha-roy-4367822a4/) | [GitHub](https://github.com/Souvik2818)

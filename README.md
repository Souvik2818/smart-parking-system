# Smart Parking System

A web-based parking management application built with **Java**, **Spring Boot**, **JSP**, **PostgreSQL**, and **Maven**. It helps manage parking slots, vehicle bookings/records, and email notifications through a server-rendered Spring MVC interface.

## Tech Stack
* **Backend:** Java, Spring Boot
* **Frontend:** JSP (JavaServer Pages)
* **Database:** PostgreSQL
* **Build Tool:** Maven (`mvnw`)

## Local Setup & Configuration

### 1. Prerequisites
* Java (JDK 1.8 or compatible version used in your project)
* PostgreSQL installed and running locally (default port `5432`)
* A Gmail account with **2-Step Verification** and an **App Password** (if testing email notifications)

### 2. Create the Database
Create a PostgreSQL database matching your configuration (for example, `smartparkingsystem`):
```sql
CREATE DATABASE smartparkingsystem;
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

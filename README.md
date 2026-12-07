# Smart Parking System

A web-based parking management application built with **Java**, **Spring Boot**, **Spring Data JPA / Hibernate**, **JSP**, **PostgreSQL**, and **Maven**. It helps manage parking slots, vehicle bookings/records, and email notifications through a server-rendered Spring MVC interface.

## Tech Stack
* **Backend:** Java, Spring Boot, Spring Data JPA / Hibernate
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

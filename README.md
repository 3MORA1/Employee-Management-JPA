# Employee Management System (Java JPA & PostgreSQL)

A Java Maven application built with **Jakarta Persistence (JPA / Hibernate)** and **PostgreSQL** to manage employees, departments, skills, and employee profiles using object-relational mapping.

---

## Tech Stack

- **Language:** Java (Maven Project)
- **ORM / Persistence:** Jakarta Persistence API (JPA 3.1) with Hibernate
- **Database:** PostgreSQL
- **IDE:** Apache NetBeans

---

## Project Structure

```text
Employee-Management-JPA/
├── src/
│   └── main/
│       ├── java/com/mycompany/application/
│       │   ├── Application.java          # Entry point & sample data insertion
│       │   ├── Entity.java               # Employee entity
│       │   ├── Department.java           # Department entity (dept)
│       │   ├── Skills.java               # Skills entity (skill)
│       │   ├── EmployeeProfile.java      # Employee profile entity
│       │   └── ...
│       └── resources/META-INF/
│           └── persistence.xml           # JPA & database connection settings
├── testoro.sql                           # PostgreSQL database schema & dump
├── pom.xml                               # Maven dependencies & build config
└── .gitignore

# Flight Management System

This project is a Swing-based Flight Management System created in the same bright showcase style as the existing Hospital Management System, but organized into modular packages for `model`, `dao`, `service`, `ui`, and `database`.

## Project Structure

```text
src/
  flightmanagement/
    model/
    dao/
    service/
    ui/
    database/
    Main.java
schema.sql
```

## Database Setup

1. Open MySQL.
2. Run `schema.sql`.
3. Update credentials in `src/flightmanagement/database/DatabaseConnection.java` if your MySQL username/password is not `root/root`.

## JDBC Driver

Add the MySQL Connector/J JAR to your VS Code Java project classpath.

## Run In VS Code

1. Open this folder in VS Code.
2. Install the Java Extension Pack.
3. Add the MySQL JDBC driver JAR to the project libraries.
4. Run `src/flightmanagement/Main.java`.

## Default Login

- Admin: `admin`
- Password: `admin123`

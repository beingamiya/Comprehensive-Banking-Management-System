Abibo Banking

A Spring Boot + JSP demo banking app with Oracle DB, dark mode, responsive navigation, and OTP verification for sensitive operations.

## Features
- Modern UI with dark mode toggle beside `About`
- Responsive navigation (hamburger on mobile, hidden on desktop)
- OTP verification for:
  - Create Account
  - Check Balance
  - Deposit
  - Withdraw
  - Transfer
  - Close Account
- OTP is displayed on the OTP page (no SMS dependency required)

## Tech Stack
- Spring Boot 2.7.x
- Java 17
- JSP views under `src/main/webapp/views`
- Oracle Database (JPA/Hibernate)
- Styling/JS in `src/main/webapp/static`

## Prerequisites
- Java 17+
- Maven 3.8+
- Oracle XE/DB reachable locally

## Configuration
Edit `src/main/resources/application.properties`:

```
server.port=1870

# Oracle DB
spring.datasource.driver-class-name=oracle.jdbc.driver.OracleDriver
spring.datasource.url=jdbc:oracle:thin:@localhost:1521:xe
spring.datasource.username=YOUR_USERNAME
spring.datasource.password=YOUR_PASSWORD

# JPA
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.Oracle10gDialect

# JSP View Resolver
spring.mvc.view.prefix=/views/
spring.mvc.view.suffix=.jsp
```

## Run
Using Maven wrapper from the project root (`Abibobanking/`):

```
./mvnw spring-boot:run
```
On Windows PowerShell:
```
./mvnw.cmd spring-boot:run
```
App will start at `http://localhost:1870/`.

## Key Pages
- `/` Dashboard
- `/newaccount` Create account
- `/balance` Check balance (form) → `/check`
- `/deposit` Deposit (form) → `/checking`
- `/withdraw` Withdraw (form) → `/with`
- `/transfer` Transfer (form) → `/checked`
- `/closeacnt` Close account (form) → `/click`
- `/about` About page

## OTP Flow (On-page)
- When you submit any protected action, you’ll be redirected to `/views/otp.jsp`.
- The OTP is shown on the page (field `otpDemo`). Copy or click Copy, then submit.
- After a correct OTP, the original action is executed and success/failure page is shown.

## UI Notes
- Dark mode: Click the small moon/sun icon next to `About` in the nav. Preference is saved in localStorage.
- Mobile nav: hamburger button toggles the menu under 768px width.

## Troubleshooting
- OTP not visible: ensure the controller sets `model.addAttribute("otpDemo", otp)` and returns `"otp"`.
- DB errors: verify Oracle is running and credentials/URL are correct.
- Port already in use: change `server.port` in `application.properties`.
- Static assets: CSS/JS are served from `/static/css` and `/static/js` under `webapp`.

## Project Structure (high-level)
```
Abibobanking/
  pom.xml
  src/main/java/com/banking/
    AbibobankingApplication.java
    controller/bankingcontroller.java
    model/Banking.java
    repository/bankingrepo.java
    service/
      Bank.java
      Bankimp.java
      OtpService.java
  src/main/resources/
    application.properties
  src/main/webapp/
    static/
      css/banking-style.css
      js/banking-script.js
    views/
      dashboard.jsp, reg.jsp, viewbalance.jsp, deposit.jsp,
      withdraw.jsp, transfer.jsp, success*.jsp, sc*.jsp,
      authentication-failed.jsp, otp.jsp, about.jsp
```

## Notes
- This demo shows OTP on-page for simplicity. If you later want SMS/email OTP, add a provider and disable on-page display.
- Entity `Banking` uses `accountno` as the primary key and stores `amount` as the balance.

## License
This project is for educational/demo purposes.



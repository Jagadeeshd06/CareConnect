# 🤝 CareConnect – Connecting Care

CareConnect is a Java web application that connects **donors** with **orphanages and old-age homes**. Institutions can register their home, list their residents, and receive donations. Donors can discover homes, view details, donate, and even request to support/adopt a resident, with an **admin approval workflow**.

![Java](https://img.shields.io/badge/Java-8-orange)
![Servlet](https://img.shields.io/badge/Servlets-JSP-blue)
![MySQL](https://img.shields.io/badge/MySQL-8-4479A1)
![Maven](https://img.shields.io/badge/Build-Maven-C71A36)
![Tomcat](https://img.shields.io/badge/Server-Tomcat%209-F8DC75)

---

## ✨ Features

### 👤 Authentication & Roles
- Registration and login with **role-based redirects**
- Roles: `DONOR`, `ORPHANAGE`, `OLDAGE_HOME`, `ADMIN`
- Session-based access control and logout
- Passwords stored as SHA-256 hashes

### 🏠 Institutions (Orphanages / Old-Age Homes)
- Create and manage an institution profile
- Add and manage residents
- View donations and adoption requests for their home

### 💝 Donors
- Create a donor profile and personal dashboard
- Browse all orphanages and old-age homes
- Search homes by **city** and **institution type**
- View home details, photos, and residents
- Make donations (with UTR/transaction reference)
- Request adoption/support for a resident

### 🛡️ Admin
- View all donations (donation report)
- Approve or reject adoption requests
- View residents across homes

---

## 🛠️ Tech Stack

| Layer      | Technology                              |
|------------|-----------------------------------------|
| Backend    | Java 8, Servlets (`javax.servlet` 4.0)  |
| Frontend   | JSP, HTML5, CSS3                        |
| Database   | MySQL 8 (JDBC, `mysql-connector-java` 8.0.32) |
| Build tool | Maven (WAR packaging)                   |
| Server     | Apache Tomcat 9                         |
| IDE        | Eclipse (Dynamic Web Project)           |

---

## 📁 Project Structure

```
CareConnect/
├── pom.xml
└── src/main/
    ├── java/com/careconnect/
    │   ├── db/            # DBConnection (JDBC)
    │   ├── util/          # PasswordUtil (hashing)
    │   └── servlet/       # Login, Register, Donate, Adoption, Search, etc.
    └── webapp/
        ├── *.jsp          # Dashboards, login, signup, profiles
        ├── admin/         # Admin pages
        ├── UI/            # Static pages: home list, gallery, donations, images
        └── WEB-INF/
```

---

## 🔗 Main Routes

| URL                  | Purpose                          |
|----------------------|----------------------------------|
| `/register`          | User registration                |
| `/login`, `/logout`  | Authentication                   |
| `/institutionProfile`| Create institution profile       |
| `/donorProfile`      | Create donor profile             |
| `/searchHomes`       | Search homes by city/type        |
| `/viewInstitutions`  | List all institutions            |
| `/homeDetails`       | Home details page                |
| `/homeResidents`, `/viewResidents`, `/addResident` | Resident management |
| `/residentProfile`   | Single resident profile          |
| `/donate`, `/SaveDonationServlet` | Donation flow       |
| `/viewDonations`, `/adminDonations` | Donation lists    |
| `/requestAdoption`   | Donor requests adoption          |
| `/adminAdoptions`, `/approveAdoption`, `/rejectAdoption` | Admin approval |

---

## 🗄️ Database

Database name: `careconnect`

Main tables used: `users`, `institution_profile`, `donor_profile`, `residents`, `resident_photos`, `home_photos`, `donations`, `adoption_requests`.

> Import the schema from `database/schema.sql` (see Setup).

---

## 🚀 Getting Started

### Prerequisites
- JDK 8 or later
- Apache Tomcat 9
- MySQL 8
- Maven (or Eclipse with WTP)

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/Jagadeeshd06/CareConnect.git
   cd CareConnect
   ```

2. **Create the database**
   ```sql
   CREATE DATABASE careconnect;
   ```
   Then import `database/schema.sql`.

3. **Configure DB credentials** in
   `src/main/java/com/careconnect/db/DBConnection.java`
   ```java
   "jdbc:mysql://localhost:3306/careconnect", "YOUR_DB_USER", "YOUR_DB_PASSWORD"
   ```

4. **Build the WAR**
   ```bash
   mvn clean package
   ```

5. **Deploy** `target/CareConnect-0.0.1-SNAPSHOT.war` to Tomcat's `webapps/` folder (or run it from Eclipse via *Run on Server*).

6. **Open** `http://localhost:8080/CareConnect/`

---

## 🔄 How It Works

1. A user signs up and chooses a role.
2. On first login, they are asked to complete a **profile** (institution or donor).
3. Donors browse and search homes, then donate or request adoption of a resident.
4. Admin reviews adoption requests and approves or rejects them.

---

## 🔮 Future Improvements

- Use **BCrypt** with salt instead of plain SHA-256
- Move DB credentials to environment variables / config file
- Add online payment gateway integration
- Add email notifications for donations and adoption status
- Image upload for homes and residents
- Responsive UI redesign (Bootstrap) and Spring Boot migration

---

## 👨‍💻 Author

**<Jagadeesh D>**
GitHub: [@Jagadeeshd06](https://github.com/Jagadeeshd06) · LinkedIn: [profile link](https://www.linkedin.com/in/jagadeesh-babu-daggupati-179513273/)

---

## 📄 License

This project is licensed under the MIT License.

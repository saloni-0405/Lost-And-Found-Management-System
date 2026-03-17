# 📦 Lost and Found Management System

### 👩‍💻 Developed by: **Saloni Paygude**

---

## 📌 Project Description

The **Lost and Found Management System** is a web-based application designed for a college campus to help students and staff report, search, and recover lost belongings in an organized way.

This system provides a centralized platform where users can report lost or found items, and administrators can manage and verify claims efficiently.

---

## 🚀 Features

### 👤 User Features

* User Registration & Login
* Report Lost Items
* Report Found Items
* Search Items by keyword, category, or location
* Claim Found Items
* View Personal Reports

---

### 🛡️ Admin Features

* Admin Login
* View All Items
* Update Item Status (OPEN / CLAIMED / RETURNED)
* Manage Claims (Approve / Reject)
* View All Users

---

## 🛠️ Technologies Used

* **Backend:** Java (Servlets, JSP)
* **Frontend:** HTML, CSS, JavaScript
* **Database:** MySQL
* **Server:** Apache Tomcat
* **Build Tool:** Maven
* **IDE:** VS Code

---

## ⚙️ How to Run the Project

### 1️⃣ Start MySQL

Make sure MySQL server is running and database `lost_found_db` is created.

---

### 2️⃣ Build Project

Run in VS Code terminal:

```
mvn clean package -U
```

---

### 3️⃣ Deploy on Tomcat

```
taskkill /F /IM java.exe

cd /d "C:\Program Files\Apache Software Foundation\Tomcat 10.1\webapps"

rmdir /s /q LostAndFoundSystem
del /f /q LostAndFoundSystem.war

copy "YOUR_PROJECT_PATH\target\LostAndFoundSystem.war" .

mkdir LostAndFoundSystem
cd LostAndFoundSystem
jar -xvf "..\LostAndFoundSystem.war"

cd /d "C:\Program Files\Apache Software Foundation\Tomcat 10.1\bin"
startup.bat
```

---

### 4️⃣ Open in Browser

```
http://localhost:8080/LostAndFoundSystem/
```

---

## 🔗 Important Links

| Page        | URL                                                           |
| ----------- | ------------------------------------------------------------- |
| Login       | http://localhost:8080/LostAndFoundSystem/login.jsp            |
| Register    | http://localhost:8080/LostAndFoundSystem/register.jsp         |
| Admin Login | http://localhost:8080/LostAndFoundSystem/admin/adminLogin.jsp |
| View Items  | http://localhost:8080/LostAndFoundSystem/adminViewItems       |
| View Users  | http://localhost:8080/LostAndFoundSystem/admin/viewUsers      |

---

## 🎯 Project Highlights

* Clean MVC Architecture (Servlet + JSP)
* Role-based access (User/Admin)
* Dynamic database integration
* Fully functional CRUD operations
* Responsive UI with modern design

---

## 📸 Future Improvements

* Image upload for items
* Email notifications
* Mobile responsive UI
* Advanced search filters

---

## ⭐ Conclusion

This project demonstrates full-stack development using Java technologies and provides a real-world solution for managing lost and found items efficiently.

---

## 🙌 Thank You

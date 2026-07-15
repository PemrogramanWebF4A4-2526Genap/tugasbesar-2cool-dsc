# 🍽️ DineFlow

> Modern Food Marketplace Website built with Laravel 11.

DineFlow is a web-based food marketplace platform that connects buyers and sellers in one integrated system. The application provides a modern shopping experience with secure authentication, product management, online ordering, payment verification, customer reviews, and an administration dashboard.

---

## ✨ Features

### 👤 Buyer

- User Registration & Login
- Email OTP Authentication
- Browse Products
- Search & Category Filter
- Wishlist
- Shopping Cart
- Checkout
- Midtrans QRIS Sandbox Payment
- Upload Payment Proof
- Order History
- Invoice
- Product Reviews & Ratings
- Responsive Interface

---

### 🛍 Seller

- Seller Registration
- Admin Verification
- Seller Dashboard
- Product CRUD
- Image Upload / URL
- Incoming Orders
- Order Status Management
- Sales Statistics

---

### 🛡 Admin

- Dashboard Analytics
- User Management
- Seller Verification
- Product Moderation
- Payment Verification
- Order Monitoring
- Revenue Analytics

---

## 💳 Payment Flow

DineFlow implements a **hybrid payment workflow**.

### Available Payment Methods

- QRIS (Midtrans Sandbox)
- DinePay (Manual Verification)
- Cash on Delivery (COD)

### QRIS Payment

QRIS payments are integrated using **Midtrans Snap Sandbox**.

Workflow:

1. Buyer places an order.
2. Buyer selects **QRIS** as the payment method.
3. Midtrans Snap generates a secure QR Code.
4. Buyer completes the payment using any QRIS-supported application.
5. Buyer uploads the payment proof.
6. Admin verifies the uploaded proof.
7. Seller processes the order.

> Midtrans Sandbox is used only to simulate the QRIS payment process during development and testing.

---

## 🔐 Security Features

- Password Hashing (Laravel Hash)
- Email OTP Authentication
- CSRF Protection
- Form Validation
- Role-Based Access Control (RBAC)
- Authorization Middleware
- Suspended Account Protection
- Seller Approval Workflow
- Secure File Upload Validation
- Secure Payment Flow using Midtrans Sandbox

---

## 🛠 Tech Stack

### Backend

- Laravel 11
- PHP 8.3
- MySQL

### Frontend

- Blade Template Engine
- Tailwind CSS
- JavaScript (ES6)
- Alpine.js
- AJAX (Fetch API)

### Libraries

- SweetAlert2
- Anime.js
- Swiper.js
- Lucide Icons
- Auto Animate
- Lenis Smooth Scroll
- Chart.js
- Midtrans PHP SDK

### Payment Gateway

- Midtrans Snap Sandbox
- QRIS Payment Integration

---

## 🗄 Database

Main Tables

- users
- categories
- products
- orders
- order_items
- payments
- reviews
- wishlists
- carts
- cart_items

---

## 📷 Main Modules

- Authentication
- Product Management
- Shopping Cart
- Wishlist
- Checkout
- Midtrans QRIS Payment
- Payment Verification
- Reviews
- Dashboard Analytics
- Order Management

---

## 🚀 Installation

Clone repository

```bash
git clone https://github.com/Andrewbima27/dineflow.git
```

Go to project

```bash
cd dineflow
```

Install dependencies

```bash
composer install
npm install
```

Install Midtrans Package

```bash
composer require midtrans/midtrans-php
```

Copy environment

```bash
cp .env.example .env
```

Generate application key

```bash
php artisan key:generate
```

Configure database inside

```
.env
```

Example Midtrans Configuration

```env
MIDTRANS_SERVER_KEY=SB-Mid-server-xxxxxxxxxxxxxxxx
MIDTRANS_CLIENT_KEY=SB-Mid-client-xxxxxxxxxxxxxxxx
MIDTRANS_IS_PRODUCTION=false
MIDTRANS_IS_SANITIZED=true
MIDTRANS_IS_3DS=true
```

Run migration

```bash
php artisan migrate --seed
```

Create storage link

```bash
php artisan storage:link
```

Run Vite

```bash
npm run dev
```

Start server

```bash
php artisan serve
```

---

## 📁 Project Structure

```
app/
bootstrap/
config/
database/
public/
resources/
routes/
storage/
vendor/
```

---

## 👥 User Roles

| Role | Description |
|------|-------------|
| Admin | Manage marketplace |
| Seller | Manage products & orders |
| Buyer | Purchase products |

---

## 📈 System Workflow

```text
Buyer
    │
    ▼
Browse Products
    │
    ▼
Add to Cart
    │
    ▼
Checkout
    │
    ▼
Choose Payment Method
    │
    ├───────────────┐
    ▼               ▼
 QRIS           DinePay / COD
(Midtrans)
    │
    ▼
Complete Payment
    │
    ▼
Upload Payment Proof
    │
    ▼
Admin Verification
    │
    ▼
Seller Processes Order
    │
    ▼
Delivered
    │
    ▼
Review Product
```

---

## 📢 Demo Information

> **Note**
>
> The source code in this repository reflects the latest development version of DineFlow.
>
> The online demo may not always include the newest features due to deployment schedules.
>
> The latest implemented features include:
>
> - Midtrans QRIS Sandbox Integration
> - Improved Payment Workflow
> - UI Enhancements
> - Bug Fixes & Performance Improvements

---

## 🌐 Live Demo

Website

https://dineflow.my.id

---

## 👨‍💻 Author

**Muhammad Andrew Bima**

Student Project

Faculty of Computer Science

---

## 📄 License

This project was developed for educational purposes.

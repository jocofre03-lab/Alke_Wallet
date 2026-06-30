# 💰 AlkeWallet - Sistema de Base de Datos

Proyecto de base de datos relacional para una billetera digital desarrollada en MySQL.

---

## 📌 Descripción

AlkeWallet es un sistema de base de datos que permite gestionar usuarios, monedas y transacciones financieras, asegurando integridad referencial y buenas prácticas de diseño.

---

## 🗂️ Modelo de datos

La base de datos incluye las siguientes tablas:

### 👤 usuario
- user_id (PK)
- nombre
- correo (UNIQUE)
- contrasena
- saldo
- currency_id (FK → moneda)

### 💱 moneda
- currency_id (PK)
- currency_name
- currency_symbol

### 💸 transaccion
- transaction_id (PK)
- sender_user_id (FK → usuario)
- receiver_user_id (FK → usuario)
- importe
- transaction_date
- currency_id (FK → moneda)

---

## ⚙️ Funcionalidades

✔ Integridad referencial (FK)  
✔ Restricción de saldo no negativo  
✔ Restricción de importe positivo  
✔ Índices para optimización de consultas  
✔ Vista de top 5 usuarios con mayor saldo  
✔ Transacciones con control ACID  

---

## 🧠 Conceptos aplicados

- SQL DDL (CREATE, ALTER)
- SQL DML (INSERT, UPDATE, SELECT)
- Claves primarias y foráneas
- Índices
- Views
- Transacciones (ACID)

---

## 📊 Vista incluida

```sql
SELECT * FROM top5_usuarios;
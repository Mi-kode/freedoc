# 🩺 FreeDoc - Book Your Doctor

Welcome to **FreeDoc**, a mini Rails application that simulates a simple doctor appointment booking system.  
This project is part of The Hacking Project curriculum and aims to practice building relational databases using Ruby on Rails.

## 🎯 Learning Objectives

- Build a Rails app focused only on the backend (models & database).
- Practice setting up relations like `belongs_to`, `has_many`, and `has_many :through`.
- Work with migrations and seed data.
- Interact with the data using ActiveRecord via the Rails console.

## ⚙️ Models and Relationships

### 📁 Models

- `Doctor`: `first_name`, `last_name`, `specialty`, `zip_code`
- `Patient`: `first_name`, `last_name`
- `Appointment`: `date`, `doctor_id`, `patient_id`

### 🔗 Relationships

- A doctor has many appointments.
- A patient has many appointments.
- An appointment belongs to one doctor and one patient.
- A doctor has many patients **through** appointments.
- A patient has many doctors **through** appointments.

## 🛠️ Setup Instructions

```bash
git clone https://github.com/your-username/freedoc.git
cd freedoc
bundle install
rails db:create
rails db:migrate
rails db:seed
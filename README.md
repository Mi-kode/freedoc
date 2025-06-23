# 🩺 FreeDoc - Réserve ton docteur

Bienvenue sur **FreeDoc**, une mini application Rails qui simule un système de réservation de rendez-vous médicaux.  
Ce projet est réalisé dans le cadre de la formation The Hacking Project, pour s'entraîner à la modélisation de bases de données relationnelles avec Ruby on Rails.

## 🚀 Objectif pédagogique

- Créer un projet Rails sans vues ni controllers (backend pur).
- Utiliser les modèles, relations `belongs_to`, `has_many`, `has_many :through`.
- Travailler avec les migrations et les seeds.
- Manipuler les données en console avec ActiveRecord.

## ⚙️ Modèles et relations

### 📁 Modèles créés

- `Doctor` : prénom, nom, spécialité, code postal
- `Patient` : prénom, nom
- `Appointment` : date, doctor_id, patient_id

### 🔗 Relations

- Un docteur a plusieurs rendez-vous (`has_many :appointments`)
- Un patient a plusieurs rendez-vous (`has_many :appointments`)
- Un rendez-vous appartient à un seul docteur et un seul patient (`belongs_to`)
- Un docteur a plusieurs patients **à travers** les rendez-vous (`has_many :patients, through: :appointments`)
- Un patient a plusieurs docteurs **à travers** les rendez-vous (`has_many :doctors, through: :appointments`)

## 🛠️ Installation

```bash
git clone https://github.com/ton_pseudo/freedoc.git
cd freedoc
bundle install
rails db:create
rails db:migrate
rails db:seed
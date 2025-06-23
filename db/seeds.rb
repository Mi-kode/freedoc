# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'faker'

# Clear existing data
Doctor.destroy_all
Patient.destroy_all
Appointment.destroy_all

# Create Doctors
5.times do
    Doctor.create!(
        first_name: Faker::Name.first_name,
        last_name: Faker::Name.last_name,
        specialty: ["Cardiologue", "Dermatologue", "Pédiatre", "Généraliste", "Malozizi"].sample,
        zip_code: Faker::Address.zip_code
    )
end

# Create Patients
10.times do
    Patient.create!(
        first_name: Faker::Name.first_name,
        last_name: Faker::Name.last_name
    )
end

# Create Appointments
10.times do
    Appointment.create!(
        date: Faker::Time.forward(days: 30, period: :day),
        doctor: Doctor.all.sample,
        patient: Patient.all.sample
    )
end
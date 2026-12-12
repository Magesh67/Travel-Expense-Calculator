# Travel Expense Calculator

A Flutter-based mobile and web application that calculates vehicle mileage, fuel expenses, and total trip expenses. It also saves the latest trip details using local storage.

## Live Demo

**Live Application:** https://frolicking-douhua-5d90d3.netlify.app

## Project Overview

The Travel Expense Calculator helps users calculate their vehicle's mileage and estimate the total cost of a trip by entering distance travelled, fuel consumed, fuel price, and other expenses.

## Features

- Calculate vehicle mileage.
- Calculate fuel expenses.
- Calculate total trip expenses.
- Save last trip details.
- Input validation for empty and invalid values.
- Reset trip details with confirmation.
- Simple and user-friendly interface.

## Technologies Used

- **Frontend:** Flutter
- **Programming Language:** Dart
- **Local Storage:** SharedPreferences
- **Deployment:** Netlify

## Calculation Logic

**Mileage**

Mileage = Distance Travelled(km) / Fuel Consumed(L)

**Fuel Expense**

Fuel Expense = Fuel Consumed × Fuel Price

**Total Trip Expense**

Total Expense = Fuel Expense + Other Expenses

##  Screenshots

Project screenshots are available in the screenshots folder.

Testing evidence is available in the testing evidence folder.

## Testing

The application was tested for:

- Mileage and expense calculations.
- Input validation.
- Reset and cancellation functionality.
- Local data persistence after app restart.
- Android physical-device functionality.
- Flutter web functionality in Chrome.

## Local Storage

SharedPreferences is used to save and retrieve the latest trip information locally.

##  Run the Project Locally

1. Clone the repository:

   git clone https://github.com/Magesh67/Travel-Expense-Calculator.git
   
3. Open the project folder:

   cd travel_expense_calculator
   
4. Install dependencies:

   flutter pub get
  
6. Run the application:
   
   flutter run
  
## Internship Project

**Organization:** CreareMind

**Project:** Travel Expense Calculator

**Assignment ID:** MOB-012



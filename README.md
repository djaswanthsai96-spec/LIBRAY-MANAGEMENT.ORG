# 📚 LibraryHub: Library Management System

A premium, responsive, dark-mode-first web application designed with a modern **Glassmorphic interface** to manage libraries, borrow assets, and track transactions. Built using **Python**, **Django**, and **SQLite**.

---

## 🌟 Key Features

### 👨‍💼 Administrator Portal
- **Catalog Management (CRUD)**: Easily add new books, edit existing details, and delete entries.
- **Stock Tracking**: Keep track of available book volumes.
- **Auditing**: Review the complete log of active and historical transactions (who borrowed what, issue date, return date).
- **System Metrics**: Track key statistics like total unique titles, total copies, active borrows, and registered students on the dashboard.

### 👨‍🎓 Student Portal
- **Secure Registration/Login**: Register student accounts with ID/Roll Number and branch details.
- **Smart Catalog Search**: Instantly filter books by title, author, or category using search query matches.
- **Asset Borrowing**: Borrow books instantly (automatically validates availability and limits duplicate active borrows).
- **Asset Returns**: Return books via a simple post action, updating stock numbers and logs dynamically.
- **Transaction History**: View personal history logs of active borrows and past returns.

---

## 🛠️ Technology Stack

- **Backend Framework**: Python (v3+) & Django
- **Database Engine**: SQLite (default, self-contained)
- **Frontend / Styling**: Semantic HTML5, Vanilla CSS3 (Custom Glassmorphism theme, CSS variables, transitions, CSS grid/flexbox)
- **Typography**: Google Fonts ("Outfit")

---

## 📊 Database Models

```
   ┌──────────────┐             ┌──────────────┐
   │     User     │ 1         1 │   Student    │
   │  (Built-in)  ├─────────────┤  (Profile)   │
   └──────────────┘             └──┬───────────┘
                                   │ 1
                                   │
                                   │ *
   ┌──────────────┐ *           ┌──┴───────────┐
   │     Book     ├─────────────┤ BorrowRecord │
   │  (Catalog)   │ 1         * │ (Transaction)│
   └──────────────┘             └──────────────┘
```

- **`Book`**: `id`, `title`, `author`, `category`, `quantity`
- **`Student`**: `id`, `user` (OneToOne), `student_id`, `branch`
- **`BorrowRecord`**: `id`, `student` (FK), `book` (FK), `issue_date`, `return_date`, `status`

---

## 🚀 Getting Started

Follow these steps to clone the repository and run it locally on your computer.

### Prerequisites
- Python 3.8 or higher installed on your system.
- Git command-line tool installed.

### 1. Clone the Repository
Clone the repository using Git:
```bash
git clone https://github.com/DheerajBathi/Library-Management-System-Using-Django.git
cd Library-Management-System-Using-Django
```

### 2. Quick Start (Windows Users)
We have included a bootstrap batch file `run_project.bat` which handles everything automatically (virtual env setup, packages installation, DB migrations, superuser creation, seed catalog inserting, test validations, and starting the server):
```cmd
.\run_project.bat
```

### 3. Manual Start (macOS / Linux / WSL Users)
If you are on a non-Windows OS, perform the following steps in order:

```bash
# Create and activate virtual environment
python -m venv .venv
source .venv/bin/activate

# Install Django
pip install django

# Run database migrations
python manage.py makemigrations library
python manage.py migrate

# Create default admin superuser (Username: admin, Password: adminpassword123)
python -c "import django; django.setup(); from django.contrib.auth.models import User; User.objects.create_superuser('admin', 'admin@example.com', 'adminpassword123') if not User.objects.filter(username='admin').exists() else print('Admin already exists.')"

# Seed books database with initial sample books catalog
python -c "import django; django.setup(); from library.models import Book; Book.objects.bulk_create([Book(title='To Kill a Mockingbird', author='Harper Lee', category='Fiction', quantity=5), Book(title='1984', author='George Orwell', category='Dystopian', quantity=3), Book(title='The Great Gatsby', author='F. Scott Fitzgerald', category='Classic', quantity=4), Book(title='A Brief History of Time', author='Stephen Hawking', category='Science', quantity=2), Book(title='Introduction to Algorithms', author='Cormen, Leiserson, Rivest', category='Computer Science', quantity=6)]) if not Book.objects.exists() else print('Catalog already seeded.')"

# Start development server
python manage.py runserver
```

---

## 🔑 Default Credentials

- **Admin Account**:
  - **Username**: `admin`
  - **Password**: `adminpassword123`
- **Student Accounts**: Feel free to create new student profiles directly on the site via the **Register** form.

---

## 🧪 Testing and Quality Control

The project includes unit tests to verify access permissions, catalog CRUD rules, borrowing limits, and stock quantity updates. Run tests using:
```bash
python manage.py test
```

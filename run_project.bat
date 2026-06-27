@echo off
echo ======================================================================
echo          📚 Bootstrapping Library Management System 📚
echo ======================================================================
echo.

:: Step 1: Initialize Virtual Environment
if not exist .venv (
    echo Creating virtual environment [.venv]...
    python -m venv .venv
    if errorlevel 1 (
        echo [ERROR] Failed to create virtual environment. Make sure Python is installed and in your PATH.
        pause
        exit /b 1
    )
) else (
    echo Virtual environment found.
)

:: Step 2: Activate Environment
echo Activating virtual environment...
call .venv\Scripts\activate

:: Step 3: Install Django
echo Installing Django...
pip install django
if errorlevel 1 (
    echo [ERROR] Failed to install Django. Check internet connection.
    pause
    exit /b 1
)

:: Step 4: Make & Run Migrations
echo Creating database migrations...
python manage.py makemigrations library
if errorlevel 1 (
    echo [ERROR] Failed to create migrations.
    pause
    exit /b 1
)

echo Applying database migrations...
python manage.py migrate
if errorlevel 1 (
    echo [ERROR] Failed to run migrations.
    pause
    exit /b 1
)

:: Step 5: Setup Default Superuser
echo Setting up default admin superuser [admin / adminpassword123]...
python -c "import django; django.setup(); from django.contrib.auth.models import User; User.objects.create_superuser('admin', 'admin@example.com', 'adminpassword123') if not User.objects.filter(username='admin').exists() else print('Admin already exists.')"

:: Step 6: Populate Seed Data
echo Seeding initial books database catalog...
python -c "import django; django.setup(); from library.models import Book; Book.objects.bulk_create([Book(title='To Kill a Mockingbird', author='Harper Lee', category='Fiction', quantity=5), Book(title='1984', author='George Orwell', category='Dystopian', quantity=3), Book(title='The Great Gatsby', author='F. Scott Fitzgerald', category='Classic', quantity=4), Book(title='A Brief History of Time', author='Stephen Hawking', category='Science', quantity=2), Book(title='Introduction to Algorithms', author='Cormen, Leiserson, Rivest', category='Computer Science', quantity=6)]) if not Book.objects.exists() else print('Books catalog already seeded.')"

:: Step 7: Run Automated Tests
echo Running unit tests to verify stability...
python manage.py test
if errorlevel 1 (
    echo [WARNING] Test suite encountered warnings or errors. Check console above.
) else (
    echo [SUCCESS] All unit tests passed!
)
echo.

:: Step 8: Start server
echo ======================================================================
echo [READY] Launching local Django server at: http://127.0.0.1:8000/
echo Default Admin credentials:
echo   Username: admin
echo   Password: adminpassword123
echo ======================================================================
echo.
python manage.py runserver

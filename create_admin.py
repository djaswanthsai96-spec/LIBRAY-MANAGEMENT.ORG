import os
import django

# Set up Django environment
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'library_system.settings')
django.setup()

from django.contrib.auth.models import User

# Query/Update admin superuser
admin_users = User.objects.filter(username='admin')

if admin_users.exists():
    admin = admin_users.first()
    admin.set_password('adminpassword123')
    admin.is_staff = True
    admin.is_superuser = True
    admin.save()
    print("SUCCESS: Existing superuser 'admin' password reset to 'adminpassword123'.")
else:
    User.objects.create_superuser('admin', 'admin@example.com', 'adminpassword123')
    print("SUCCESS: Superuser 'admin' created with password 'adminpassword123'.")

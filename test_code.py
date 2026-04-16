import os
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'learning_log.settings')
import django
django.setup()

from MainApp.models import Topic, Entry
from django.contrib.auth.models import User

# List all users
users = User.objects.all()
for u in users:
    print(u.id, u.username)

# List all topics
topics = Topic.objects.all()
for t in topics:
    print(t.id, t.text, t.date_added)

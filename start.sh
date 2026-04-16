#\!/usr/bin/env bash
python manage.py migrate
gunicorn learning_log.wsgi

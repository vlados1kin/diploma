#!/bin/bash

# Script for managing the antireddit project

case "$1" in
    up)
        echo "🚀 Starting the project..."
        docker compose up -d
        echo "✅ Project started!"
        echo "📍 Access at: http://127.0.0.1:8000/"
        echo "👤 Admin superuser: admin / admin123"
        ;;
    down)
        echo "🛑 Stopping the project..."
        docker compose down
        echo "✅ Project stopped!"
        ;;
    stop)
        echo "⏸️ Pausing containers..."
        docker compose stop
        echo "✅ Containers paused!"
        ;;
    restart)
        echo "🔄 Restarting the project..."
        docker compose restart
        echo "✅ Project restarted!"
        ;;
    logs)
        echo "📋 Django logs:"
        docker compose logs -f web
        ;;
    logs-db)
        echo "📋 PostgreSQL logs:"
        docker compose logs -f db
        ;;
    shell)
        echo "🐚 Opening Django shell..."
        docker compose exec web python manage.py shell
        ;;
    migrate)
        echo "📦 Running migrations..."
        docker compose exec web python manage.py migrate
        ;;
    superuser)
        echo "👤 Creating superuser..."
        docker compose exec web python manage.py createsuperuser
        ;;
    fill-db)
        echo "📝 Filling database with test data..."
        docker compose exec web python fill_db.py
        ;;
    status)
        echo "📊 Project status:"
        docker compose ps
        ;;
    clean)
        echo "🧹 Cleaning up containers and volumes..."
        docker compose down -v
        echo "✅ Cleaned!"
        ;;
    rebuild)
        echo "🔨 Rebuilding Docker image..."
        docker compose build --no-cache
        docker compose up -d
        echo "✅ Rebuilt and started!"
        ;;
    *)
        echo "Usage: $0 {up|down|stop|restart|logs|logs-db|shell|migrate|superuser|fill-db|status|clean|rebuild}"
        echo ""
        echo "Examples:"
        echo "  $0 up          - Start the project"
        echo "  $0 down        - Stop and remove containers"
        echo "  $0 logs        - Show Django logs"
        echo "  $0 shell       - Open Django shell"
        echo "  $0 superuser   - Create a new superuser"
        echo "  $0 fill-db     - Fill database with test data"
        exit 1
        ;;
esac

exit 0


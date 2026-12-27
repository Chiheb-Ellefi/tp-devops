# Image de base : Python officiel, variante légère
FROM python:3.11-slim
# Pas de .pyc ; journaux affichés immédiatement ; version de l'application
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 APP_VERSION=1.0.0
WORKDIR /app
# Dépendances d'abord : couche réutilisée tant que requirements.txt ne change pas
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
# Le code ensuite
COPY . .
# Exécution sans privilèges root
RUN useradd --create-home appuser && chown -R appuser /app
USER appuser
EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]

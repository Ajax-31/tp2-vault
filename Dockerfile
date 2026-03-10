# Image de base Python
FROM python:3.11-slim-bookworm

# Répertoire de travail dans le container
WORKDIR /app

# Copier les dépendances d'abord (pour le cache Docker)
COPY requirements.txt .

# Installer les dépendances Python
RUN pip install --no-cache-dir -r requirements.txt

# Copier le code source
COPY . .

# Créer un utilisateur non-root
RUN useradd --create-home --shell /bin/bash appuser
USER appuser

# Exposer le port de l'application
EXPOSE 5000

# Variables d'environnement par défaut
ENV REDIS_HOST=localhost
ENV REDIS_PORT=6379

# Commande de lancement
CMD ["python", "app.py"]

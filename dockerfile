# 1. Image bookworm-slim
FROM debian:bookworm-slim

# 2. Avoir des metadatas
LABEL maintainer="votre_pseudo"
LABEL version="1.0"
LABEL description="Image web Apache/PHP basée sur debian bookworm-slim"

# 3. Avoir un environnement non interactive
ENV DEBIAN_FRONTEND=noninteractive

# 4. Installer les paquets nécessaires à la mise en place d'une stack LAMP (Apache et PHP)
RUN apt-get update && \
    apt-get install -y apache2 php libapache2-mod-php && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 5. Obtenir les logs
RUN ln -sf /dev/stdout /var/log/apache2/access.log && \
    ln -sf /dev/stderr /var/log/apache2/error.log

# 6. Définir un dossier de travail
WORKDIR /var/www/html

# 7. Supprimer la page par défaut
RUN rm -f index.html

# 8. Copier les fichiers locaux sur cette image
COPY . /var/www/html/

# 9. Avoir un port d'exposition
EXPOSE 80

# Commande pour démarrer Apache en arrière-plan
CMD ["apache2ctl", "-D", "FOREGROUND"]
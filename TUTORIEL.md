# Projet 13 : Synchronisation de données avec Kafka + WSO2

# Groupe 8 M1SI : ZONGO Rachid
#                 NABA Philippe Adjima
#                 ZONGO Emma Jannette
#                 COULIBALY Dieudonné

# Objectif du projet 
Mettre en place une architecture de synchronisation en temps réel permettant de répliquer et harmoniser les données provenant :
•	d’un fichier CSV,
•	d’une base MySQL (source),
•	d’une base PostgreSQL (source),
vers une base PostgreSQL (cible).
L’objectif était de garantir que toute modification, insertion ou suppression opérée dans les bases sources soit automatiquement propagée dans la base cible.

# Contenu du projet
- docker-compose.yml : composition des services
- connectors/: JSON prêtes pour Kafka Connect
- wso2/: configuration WSO2 MI (API ETL simple)
- mysql/ , postgres/ : scripts d'initialisation
- connectors/data.csv : fichier CSV
- TUTORIEL.md : ce guide

# Prérequis
1. Installer Docker Desktop (avec WSL2 activé).
2. Allouer au moins 4GB de RAM et 4 CPU dans les settings Docker.
3. Ouvrir PowerShell ou un terminal WSL (recommandé).

# Lancer le projet
1. Copier ce dossier sur ta machine Windows (ex : C:\Users\...\kafka_sync)
2. Ouvrir un terminal dans le dossier et lancer :
  
   docker compose up -d
  
3. Vérifier que les services sont up :
   - Kafka REST Connect : http://localhost:8083
   - WSO2 MI (API) : http://localhost:8290
   - Netdata : http://localhost:19999

## Déployer les connecteurs
1. CSV source :

   curl -X POST -H "Content-Type: application/json" --data @connectors/csv-source.json http://localhost:8083/connectors

2. MySQL source (assure-toi que le driver JDBC est présent dans Kafka Connect image) :

   curl -X POST -H "Content-Type: application/json" --data @connectors/mysql-source.json http://localhost:8083/connectors

3. Postgres source :

   curl -X POST -H "Content-Type: application/json" --data @connectors/postgres-source.json http://localhost:8083/connectors

4. Postgres sink :

   curl -X POST -H "Content-Type: application/json" --data @connectors/postgres-sink.json http://localhost:8083/connectors


## Observabilité
- Ouvrir Netdata : http://localhost:19999
- Dans Kafka Connect, monitorer les tasks via l'API REST : http://localhost:8083/connectors/status


## Pour Aller loin :

  a. Une fois les conteneurs lancer : Se loger dans l'une des BD source postgresSQL ou MySQL ou CSV puis ajouter une ligne à l'une des tables déjà configurer pour envoyer aux topics Kafka via les connectors.
  b. Se connecter aux Topics Kafka pour voir les messages
  c. Observer le changement au niveau de la BD cibe

  ## Remarques
- Les images `confluentinc/cp-kafka-connect` n'incluent pas toujours les drivers JDBC ; il peut être nécessaire d'ajouter les JARs (MySQL/Postgres) dans le dossier `/usr/share/java` du conteneur connect.
# 🍕 Base de données - Le Tifosi

Projet de création et de gestion d'une base de données relationnelle pour le restaurant de street-food italien "Le Tifosi".

## 📋 Description de la mission
Le Tifosi souhaite numériser sa carte. Ce projet contient les scripts SQL permettant de générer la base de données dynamique hébergeant les informations sur les focaccias, les ingrédients, les marques et les boissons.

## 🛠️ Fichiers inclus
Ce dépôt contient 3 scripts SQL :
1. `1_schema.sql` : Script de création de l'utilisateur, de la base de données (`tifosi`) et des tables avec leurs contraintes d'intégrité (clés primaires et étrangères).
2. `2_donnees.sql` : Script de peuplement de la base avec les données de test (focaccias, ingrédients, boissons, etc.).
3. `3_requetes_tests.sql` : Script contenant les 10 requêtes SQL permettant de vérifier que la base correspond aux besoins du client (avec commentaires des résultats).

## 🚀 Comment utiliser ce projet
1. Importez le script `1_schema.sql` dans votre SGBD (ex: MySQL) pour créer la structure.
2. Exécutez le script `2_donnees.sql` pour insérer les données.
3. Testez la base avec les requêtes du script `3_requetes_tests.sql`.
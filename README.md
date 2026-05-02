# Farmers Market POS – Application Flutter

[![Flutter Version](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-00BCD4)](https://flutter.dev)
[![Riverpod](https://img.shields.io/badge/State%20Management-Riverpod-2C3E50)](https://riverpod.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## 📱 À propos

Cette application mobile (et web) est le **frontend** de la plateforme **Farmers Market POS**. Elle est destinée aux **opérateurs de points de vente** (POS) pour gérer les agriculteurs, les commandes, les crédits et les remboursements.

**Fonctionnalités principales :**
- Authentification sécurisée via **Laravel Sanctum** (token).
- Recherche d’agriculteur par identifiant ou numéro de téléphone.
- Création de nouveaux profils agriculteurs (limite de crédit personnalisable).
- Catalogue de produits (catégories arborescentes, ajout au panier).
- Choix du mode de paiement : **Espèces** (transaction immédiate) ou **Crédit** (avec taux d’intérêt configurable).
- Vérification automatique de la limite de crédit avant validation.
- Consultation des dettes impayées d’un agriculteur.
- Enregistrement des remboursements en **produits agricoles** (kg reçus, taux de conversion) avec **règle FIFO** (premier dû, premier remboursé).
- Affichage des dernières transactions sur le tableau de bord.
- Rafraîchissement des données (pull-to-refresh et bouton dédié).

---

## 🌐 Démo en ligne (GitHub Pages)

L’application est déployée publiquement sur GitHub Pages :  
🔗 **[https://doumbia07.github.io/farmers_market_pos](https://doumbia07.github.io/farmers_market_pos)**

> Le backend associé est accessible via `https://farmers-market-backend-production-9194.up.railway.app`.

---

## 📲 Identifiants de test

| Rôle        | Email                    | Mot de passe |
|-------------|--------------------------|--------------|
| Admin       | `admin@example.com`      | `password`   |
| Superviseur | `super@example.com`      | `password`   |
| Opérateur   | `operator@example.com`   | `password`   |

Ces comptes sont pré‑configurés dans le seeder du backend. L’application mobile ne fait pas de distinction UI entre les rôles, mais les droits d’accès sont validés côté API (403 si non autorisé).

---

## 💻 Prérequis pour l’exécution locale

- Flutter SDK (≥ 3.5) avec Dart SDK
- Un appareil Android/iOS ou un émulateur, ou un navigateur web
- Le backend Laravel doit être accessible (localement ou via l’URL en ligne)

---

## 🚀 Installation et lancement local

```bash
# 1. Cloner le dépôt
git clone https://github.com/Doumbia07/farmers_market_pos.git
cd farmers_market_pos

# 2. Récupérer les dépendances
flutter pub get

# 3. Configurer l’URL de l’API
# Créer un fichier .env à la racine (ou modifier le fichier existant) :
API_BASE_URL=https://farmers-market-backend-production-9194.up.railway.app/api

# 4. Lancer l’application (sur mobile ou web)
flutter run

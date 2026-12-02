# Homelab Proxmox

> Proxmox · Virtualisation · Bridges · Snapshots · Sauvegarde

**État :** 🚧 en cours de documentation

## Objectif

Monter un homelab sous Proxmox pour héberger mes labs (Windows Server, Debian, pare-feu) et m'entraîner en conditions proches de la réalité.

## Environnement

- Proxmox VE
- VM : Windows Server, Debian, pare-feu, clients
- Réseau virtuel : bridges Linux, VLAN

## Architecture

_Schéma réseau à ajouter (`captures/schema.png`), avec le plan d'adressage :_

| Machine | Rôle | Adresse IP | Réseau / VLAN |
|---|---|---|---|
| | | | |

## Étapes

1. Installer Proxmox et configurer le réseau (bridges)
2. Créer les modèles de VM (templates)
3. Créer les réseaux internes par lab
4. Mettre en place les sauvegardes et snapshots
5. Héberger les autres labs de ce dépôt

## Tests et vérifications

- [ ] Les VM communiquent sur leurs réseaux internes
- [ ] Restauration d'une VM depuis une sauvegarde

## Difficultés rencontrées et solutions

- _Problème :_ …  
  _Solution :_ …

## Ce que j'ai appris

- …

## Captures

_Ajouter les captures dans le dossier `captures/`._

← [Retour au dépôt](../../)

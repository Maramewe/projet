# Infrastructure Windows Server

> Windows Server · Active Directory · GPO · DNS · DHCP · NAT · VPN SSTP

**État :** 🚧 en cours de documentation

## Objectif

Déployer un domaine Active Directory avec les services DNS et DHCP, puis donner un accès Internet (NAT) et un accès distant sécurisé (VPN SSTP) aux postes du domaine.

## Environnement

- Hyperviseur : VMware (ou Proxmox)
- Serveur : Windows Server (contrôleur de domaine, DNS, DHCP, RRAS)
- Client : Windows 10/11 joint au domaine

## Architecture

_Schéma réseau à ajouter (`captures/schema.png`), avec le plan d'adressage :_

| Machine | Rôle | Adresse IP | Réseau / VLAN |
|---|---|---|---|
| | | | |

## Étapes

1. Installer Windows Server et fixer une IP statique
2. Installer le rôle AD DS et promouvoir le serveur en contrôleur de domaine
3. Créer les OU, utilisateurs et groupes
4. Créer et appliquer des GPO (ex. fond d'écran, restriction du panneau de configuration)
5. Configurer le DNS (zone directe et inverse)
6. Configurer le DHCP (étendue, options 003 / 006 / 015)
7. Installer RRAS : NAT puis VPN SSTP (certificat, port 443)
8. Joindre un client au domaine et tester

## Tests et vérifications

- [ ] Le client reçoit une IP du DHCP (`ipconfig /all`)
- [ ] Résolution des noms (`nslookup`)
- [ ] Connexion d'un utilisateur du domaine sur le client
- [ ] La GPO s'applique (`gpresult /r`)
- [ ] Connexion VPN SSTP depuis l'extérieur

## Difficultés rencontrées et solutions

- _Problème :_ …  
  _Solution :_ …

## Ce que j'ai appris

- …

## Captures

_Ajouter les captures dans le dossier `captures/`._

← [Retour au dépôt](../../)

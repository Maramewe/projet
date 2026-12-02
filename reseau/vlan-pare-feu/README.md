# Réseau segmenté et sécurisé

> VLAN · Pare-feu · Règles de filtrage · Segmentation · DHCP

**État :** 🚧 en cours de documentation

## Objectif

Découper un réseau en plusieurs VLAN (ex. administration, utilisateurs, serveurs) et contrôler le trafic entre eux avec un pare-feu.

## Environnement

- Hyperviseur : Proxmox ou VMware
- Pare-feu : pfSense / OPNsense
- Une VM cliente par VLAN

## Architecture

_Schéma réseau à ajouter (`captures/schema.png`), avec le plan d'adressage :_

| Machine | Rôle | Adresse IP | Réseau / VLAN |
|---|---|---|---|
| | | | |

## Étapes

1. Définir le plan d'adressage et les VLAN
2. Créer les VLAN et les interfaces sur le pare-feu
3. Activer le DHCP sur chaque VLAN
4. Écrire les règles de filtrage (ce qui est autorisé et bloqué entre VLAN)
5. Tester chaque règle

## Tests et vérifications

- [ ] Chaque VM reçoit une IP de son VLAN
- [ ] Les flux autorisés passent, les flux interdits sont bloqués (ping, accès web, SSH)
- [ ] Les journaux du pare-feu montrent les blocages

## Difficultés rencontrées et solutions

- _Problème :_ …  
  _Solution :_ …

## Ce que j'ai appris

- …

## Captures

_Ajouter les captures dans le dossier `captures/`._

← [Retour au dépôt](../../)

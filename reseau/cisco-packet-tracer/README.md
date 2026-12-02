# Réseau multi-VLAN sous Cisco Packet Tracer

> Cisco · Packet Tracer · VLAN · Trunk · Routage inter-VLAN · DHCP

**État :** 🚧 en cours de documentation

## Objectif

Concevoir un petit réseau d'entreprise sur Cisco Packet Tracer : switchs, routeur, VLAN, routage inter-VLAN et DHCP.

## Environnement

- Cisco Packet Tracer
- Switchs Cisco 2960, routeur Cisco 1941 (ou équivalent)
- Postes clients

## Architecture

_Schéma réseau à ajouter (`captures/schema.png`), avec le plan d'adressage :_

| Machine | Rôle | Adresse IP | Réseau / VLAN |
|---|---|---|---|
| | | | |

## Étapes

1. Câbler la topologie (câbles droits / croisés, ports)
2. Créer les VLAN et affecter les ports (mode access)
3. Configurer le lien trunk vers le routeur
4. Routage inter-VLAN (router-on-a-stick, sous-interfaces)
5. Configurer le DHCP sur le routeur
6. Sécuriser l'accès (mots de passe, SSH)

## Tests et vérifications

- [ ] `show vlan brief`, `show interfaces trunk`, `show ip route`
- [ ] Ping entre postes de VLAN différents
- [ ] Les postes reçoivent leur IP du DHCP

## Difficultés rencontrées et solutions

- _Problème :_ …  
  _Solution :_ …

## Ce que j'ai appris

- …

## Captures

_Ajouter les captures dans le dossier `captures/`._

← [Retour au dépôt](../../)

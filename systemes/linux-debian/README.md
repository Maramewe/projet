# Services réseau sous Linux

> Debian · Bash · Routage · NAT · DHCP · DNS BIND9

**État :** 🚧 en cours de documentation

## Objectif

Transformer un serveur Debian en routeur et en serveur de services réseau : DHCP et DNS BIND9 avec zones directe et inverse.

## Environnement

- Hyperviseur : VMware (ou Proxmox)
- Serveur : Debian (2 cartes réseau)
- Client : une VM Linux ou Windows sur le réseau interne

## Architecture

_Schéma réseau à ajouter (`captures/schema.png`), avec le plan d'adressage :_

| Machine | Rôle | Adresse IP | Réseau / VLAN |
|---|---|---|---|
| | | | |

## Étapes

1. Configurer les interfaces réseau (`/etc/network/interfaces`)
2. Activer le routage (`net.ipv4.ip_forward=1`) et le NAT (nftables/iptables)
3. Installer et configurer `isc-dhcp-server`
4. Installer BIND9, créer la zone directe et la zone inverse
5. Vérifier la syntaxe (`named-checkconf`, `named-checkzone`)
6. Tester depuis le client

## Tests et vérifications

- [ ] Le client obtient une IP et une passerelle
- [ ] Le client accède à Internet via le routeur Debian
- [ ] `dig` / `nslookup` résolvent les noms (zone directe) et les IP (zone inverse)

## Difficultés rencontrées et solutions

- _Problème :_ …  
  _Solution :_ …

## Ce que j'ai appris

- …

## Captures

_Ajouter les captures dans le dossier `captures/`._

← [Retour au dépôt](../../)

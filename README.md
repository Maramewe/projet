# Juan Fajardo · Portfolio et projets techniques

Étudiant en Bachelor Réseaux, Cloud & Cybersécurité à IGENSIA Tech Toulouse. Je recherche un **stage de 2 à 6 mois à partir de février 2027** en systèmes, réseaux ou cybersécurité.

- 🌐 Site : [juan-fajardo.pages.dev](https://juan-fajardo.pages.dev)
- 💼 LinkedIn : [linkedin.com/in/juan-fajardo-it](https://www.linkedin.com/in/juan-fajardo-it)

## Labs

Chaque lab est documenté dans le dossier [`labs/`](labs/) : objectif, architecture, étapes, tests et difficultés rencontrées.

| Lab | Contenu | Technologies |
|---|---|---|
| [Infrastructure Windows Server](labs/01-windows-server/) | Domaine Active Directory, GPO, DNS, DHCP, NAT et accès VPN SSTP | Windows Server, AD, VMware |
| [Services réseau sous Linux](labs/02-linux-debian/) | Routage, DHCP et DNS BIND9 (zones directe et inverse) | Debian, BIND9, Bash |
| [Réseau segmenté et sécurisé](labs/03-vlan-pare-feu/) | Découpage en VLAN et filtrage du trafic avec un pare-feu | VLAN, pare-feu |
| [Réseau Cisco multi-VLAN](labs/04-cisco-packet-tracer/) | Switchs, routeur, trunk, routage inter-VLAN et DHCP | Cisco, Packet Tracer |
| [Homelab Proxmox](labs/05-homelab-proxmox/) | Virtualisation de tous les labs, réseaux internes, sauvegardes | Proxmox |

## Le site

Ce dépôt contient aussi le code de mon portfolio : site statique (HTML, CSS, JavaScript et Three.js pour les animations 3D), sans serveur ni base de données, hébergé sur Cloudflare Pages et redéployé automatiquement à chaque push.

### Modifier le site

1. Modifier `contenu.html` (le texte, et l'objet `CONFIG` en haut du script pour les coordonnées).
2. Reconstruire les pages : `python3 _outils/construire.py`
3. Vérifier en local : `python3 _outils/serveur.py . 8000` puis ouvrir http://127.0.0.1:8000
4. Publier : `git add -A`, `git commit -m "…"`, `git push`. Cloudflare Pages redéploie tout seul.

### Sécurité

- En-têtes HTTP de sécurité (CSP, HSTS…) dans `_headers`, générés par `construire.py`.
- Aucun cookie, aucun traceur, aucun service tiers : polices et scripts sont servis par le site lui-même.
- Le formulaire de contact ne stocke rien : il ouvre la messagerie du visiteur.

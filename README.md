# Juan Fajardo · Projets réseaux, systèmes et cybersécurité

Étudiant en Bachelor Réseaux, Cloud & Cybersécurité à IGENSIA Tech Toulouse. Je recherche un **stage de 2 à 6 mois à partir de février 2027** en systèmes, réseaux ou cybersécurité.

- 🌐 Site : [juan-fajardo.pages.dev](https://juan-fajardo.pages.dev)
- 💼 LinkedIn : [linkedin.com/in/juan-fajardo-it](https://www.linkedin.com/in/juan-fajardo-it)
- 🎯 Entraînement : [Root-Me](https://www.root-me.org/Maramewe-1143869?lang=fr) · [TryHackMe](https://tryhackme.com/p/Maramewe)

Ce dépôt regroupe **tous mes projets**, rangés par thème. Chaque projet est documenté : objectif, architecture, étapes, tests et difficultés rencontrées.

## 🖥️ [Systèmes](systemes/)

| Projet | Technologies |
|---|---|
| [Infrastructure Windows Server](systemes/windows-server/) | Windows Server · Active Directory · GPO · DNS · DHCP · VPN SSTP |
| [Services réseau sous Linux](systemes/linux-debian/) | Debian · Routage · DHCP · DNS BIND9 |
| [Homelab Proxmox](systemes/homelab-proxmox/) | Proxmox · Virtualisation · Sauvegardes |

## 🌐 [Réseau](reseau/)

| Projet | Technologies |
|---|---|
| [Réseau Cisco multi-VLAN](reseau/cisco-packet-tracer/) | Cisco · Packet Tracer · Trunk · Routage inter-VLAN |
| [Réseau segmenté et sécurisé](reseau/vlan-pare-feu/) | VLAN · Pare-feu · Segmentation |

## 🛡️ [Sécurité](securite/)

Pentest web (OWASP Top 10), analyse de trafic, entraînement sur Root-Me et TryHackMe.

## 💻 [Programmation et scripts](programmation/)

Scripts [Bash](programmation/bash/) et [Python](programmation/python/) pour automatiser l'administration système et réseau.

## 🌍 Le site

Les fichiers à la racine (`index.html`, `contenu.html`, `_outils/`…) sont le code de mon portfolio : site statique (HTML, CSS, JavaScript et Three.js), sans serveur ni base de données, hébergé sur Cloudflare Pages et redéployé automatiquement à chaque push.

<details>
<summary>Modifier le site</summary>

1. Modifier `contenu.html` (le texte, et l'objet `CONFIG` en haut du script pour les coordonnées).
2. Reconstruire les pages : `python3 _outils/construire.py`
3. Vérifier en local : `python3 _outils/serveur.py . 8000` puis ouvrir http://127.0.0.1:8000
4. Publier : `git add -A`, `git commit -m "…"`, `git push`. Cloudflare Pages redéploie tout seul.

**Sécurité :** en-têtes HTTP (CSP, HSTS…) dans `_headers`, générés par `construire.py`. Aucun cookie, aucun traceur, aucun service tiers. Le formulaire de contact ne stocke rien : il ouvre la messagerie du visiteur.

</details>

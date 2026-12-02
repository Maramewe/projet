# Juan Fajardo · Portfolio et projets techniques

Étudiant en Bachelor Réseaux, Cloud & Cybersécurité à IGENSIA Tech Toulouse. Je recherche un **stage de 2 à 6 mois à partir de février 2027** en systèmes, réseaux ou cybersécurité.

- 🌐 Site : [juan-fajardo.pages.dev](https://juan-fajardo.pages.dev)
- 💼 LinkedIn : [linkedin.com/in/juan-fajardo-it](https://www.linkedin.com/in/juan-fajardo-it)

## Projets

| Projet | Contenu | Technologies |
|---|---|---|
| Infrastructure Windows Server | Domaine Active Directory, DNS, DHCP, NAT et accès VPN SSTP | Windows Server, AD, VMware |
| Services réseau sous Linux | Routage, DHCP et DNS BIND9 (zones directe et inverse) | Debian, BIND9 |
| Réseau segmenté et sécurisé | Découpage en VLAN et filtrage du trafic avec un pare-feu | VLAN, pare-feu |
| Portfolio web | Ce dépôt : site statique déployé automatiquement sur Cloudflare | HTML, CSS, JS, Cloudflare |

## Le site

Site statique (HTML, CSS, JavaScript et Three.js pour les animations 3D), sans serveur ni base de données, hébergé sur Cloudflare Pages.

### Modifier le site

1. Modifier `contenu.html` (le texte, et l'objet `CONFIG` en haut du script pour les coordonnées).
2. Reconstruire les pages : `python3 _outils/construire.py`
3. Vérifier en local : `python3 _outils/serveur.py . 8000` puis ouvrir http://127.0.0.1:8000
4. Publier : `git add -A`, `git commit -m "…"`, `git push`. Cloudflare Pages redéploie tout seul.

### Sécurité

- En-têtes HTTP de sécurité (CSP, HSTS…) dans `_headers`, générés par `construire.py`.
- Aucun cookie, aucun traceur, aucun service tiers : polices et scripts sont servis par le site lui-même.
- Le formulaire de contact ne stocke rien : il ouvre la messagerie du visiteur.

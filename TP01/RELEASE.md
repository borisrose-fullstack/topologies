## Topologie 1

### Fichiers

| Fichier            | Rôle                   |
| ------------------ | ---------------------- |
| `TP01_v1.0.0.pkt`  | Topologie              |
| `TP01_insight.png` | Aperçu de la topologie |

### Prérequis

- Cisco Packet Tracer **8.2** ou plus récent
- Ne téléchargez **pas** « Source code (zip) »

### Changements

- v1.0.0 — Première publication

### Aperçu

<img src="./TP01_insight.png">

### Résumé des configurations

- Deux hôtes
  - 192.168.20.10 et 192.168.20.11
  - netmask 255.255.255.0 ( permissif )
  - Passerelle par défaut : 192.168.20.1

- Un Switch L2 (MARKETING)
  - Déclaration / Annonce des VLANs (20,998,999)
  - Deux interfaces FastEthernet (Utilisateurs)
    - Fa0/1 et Fa0/2:
      - access
      - access 20
      - port-security
      - bpduguard enable
      - portfast
      - nonegotiate
  - Les autres sont configurées sur 998 (PARKING) en shutdown

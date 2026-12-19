# Topologies

## Topologie 1

### Fichiers

| Fichier                                       | Rôle                   |
| --------------------------------------------- | ---------------------- |
| [`TP01_v1.0.0.pkt`](./TP01/TP01_v1.0.0.pkt)   | Topologie              |
| [`TP01_insight.png`](./TP01/TP01_insight.png) | Aperçu de la topologie |

### Prérequis

- Cisco Packet Tracer **8.2** ou plus récent
- Ne téléchargez **pas** « Source code (zip) »

### Changements

- v1.0.0 — Première publication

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

> Source : [TP01/RELEASE.md](./TP01/RELEASE.md)

## Topologie 2

### Fichiers

| Fichier            | Rôle                   |
| ------------------ | ---------------------- |
| `TP02_v1.0.0.pkt`  | Topologie              |
| `TP02_insight.png` | Aperçu de la topologie |

### Prérequis

- Cisco Packet Tracer **8.2** ou plus récent
- Ne téléchargez **pas** « Source code (zip) »

### Changements

- v1.0.0 — Première publication

### Résumé des configurations

## DEPARTEMENT MARKETING

- Deux Hôtes dans le service MARKETING
  - 192.168.20.10 et 192.168.20.11
  - netmask 255.255.255.0 ( permissif )
  - Passerelle par défaut : 192.168.20.1

- Un Switch L2 (MARKETING)
  - Déclaration / Annonce des VLANs (20,998,999,23)
  - Deux interfaces FastEthernet (Utilisateurs)
    - Fa0/1 et Fa0/2:
      - access
      - access 20
      - port-security
      - bpduguard enable
      - portfast
      - nonegotiate
  - Les autres sont configurées sur 998 (PARKING) en shutdown

## DEPARTEMENT ACCOUNTING

- Deux hôtes dans le service ACCOUTING
  - 192.168.23.10 et 192.168.23.11
  - netmask 255.255.255.0 ( permissif )
  - Passerelle par défaut : 192.168.20.1

- Un Switch L2 (ACCOUNTING)
  - Déclaration / Annonce des VLANs (23,998,999,20)
  - Deux interfaces FastEthernet (Utilisateurs)
    - Fa0/1 et Fa0/2:
      - access
      - access 20
      - port-security
      - bpduguard enable
      - portfast
      - nonegotiate
  - Les autres sont configurées sur 998 (PARKING) en shutdown

## CORE01

- Multilayer-Switch (Core01)

### Interfaces (ACCESS)

- Trunk (prévision)

### SVI

- MK-Gateway:
  - 192.168.20.2
  - standby ip 192.168.20.1 (prévision)
    standby priority 110 (prévision)
  - ip access-group ACL-MK-IN in (prévision)

- ACC-Gateway:
  - 192.168.23.2
  - standby ip 192.168.23.1 (prévision)
    standby priority 110 (prévision)
  - ip access-group ACL-MK-IN in (prévision)

- Activation de la possibilité de faire du routage inter-VLANs

> Source : [TP02/RELEASE.md](./TP02/RELEASE.md)

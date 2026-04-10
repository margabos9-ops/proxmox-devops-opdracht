proxmox devops opdracht

Deze repository bevat alle documentatie, scripts en configuraties die zijn ontwikkeld voor de opdracht “Beheer en uitrol van Proxmox cluster en webapplicaties”. De focus ligt op het opzetten van een productie‑waardig Proxmox cluster, het implementeren van monitoring, en het geautomatiseerd uitrollen van WordPress‑applicaties voor twee verschillende klantcases.

Architectuur en omgeving
Proxmox cluster
Het cluster bestaat uit meerdere nodes die gezamenlijk:

Compute leveren

Ceph storage beheren

HA‑functionaliteit bieden

Containers (LXC) en virtuele machines (VM’s) hosten

Monitoring
Monitoring wordt ingericht om:

Clusterstatus te bewaken

Resourcegebruik te meten

Beschikbaarheid van applicaties te controleren

Tools kunnen o.a. zijn:

Proxmox metrics

Prometheus

Grafana

Node exporters

Klantcases
Klant 1 – WordPress in LXC (kosten-efficiënt)
Deze klant wil meerdere WordPress‑instellingen voor trainingsdoeleinden.
Eisen:

Zo goedkoop mogelijk

Gebruik van LXC containers

Automatische installatie via Bash → Ansible

Basis monitoring

Klant 2 – WordPress in VM met HA (kritische CRM-applicatie)
Deze klant stelt hoge eisen aan:

Beschikbaarheid

Beveiliging

Stabiliteit

Eisen:

WordPress draait in een VM

VM is onderdeel van Proxmox HA

Extra beveiligingslagen (firewall, updates, fail2ban, SSL)

Monitoring en failover‑tests

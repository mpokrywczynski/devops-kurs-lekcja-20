# Lekcja 20 – Docker cz. 1

| Zadanie | Katalog | Co jest w środku |
|---|---|---|
| 4 – kontener bazy danych | `zadanie-4/` | PostgreSQL 17 w kontenerze: wolumin, `--env-file`, limit 512 MB, `unless-stopped`, port tylko na `127.0.0.1`, kopia i odtworzenie woluminu |
| 5 – Ansible stawia Dockera | `zadanie-5/` | rola `roles/docker` – instalacja Docker Engine z oficjalnego repozytorium |

Wymagania: Docker Engine, ansible-core 2.17, Ubuntu 22.04 lub 24.04.

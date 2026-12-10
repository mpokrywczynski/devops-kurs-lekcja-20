# Zadanie 5 – Ansible stawia Dockera

Rola `roles/docker` robi to samo co instalacja z lekcji
i z [oficjalnej dokumentacji](https://docs.docker.com/engine/install/ubuntu/), tylko jako kod:

| Krok procedury | Zadanie w `roles/docker/tasks/main.yml` |
|---|---|
| usunięcie pakietów konfliktujących | `Remove conflicting packages` |
| `ca-certificates` | `Install ca-certificates` |
| katalog `/etc/apt/keyrings` | `Create /etc/apt/keyrings` |
| klucz GPG Dockera | `Download Docker GPG key` |
| plik `docker.sources` | `Add Docker repository` – szablon `templates/docker.sources.j2` |
| pięć pakietów | `Install Docker packages` |
| `daemon.json` (rotacja logów) | `Configure Docker daemon` – plik `files/daemon.json` |
| włączenie usługi | `Enable and start Docker` |

Nazwa kodowa systemu nie jest wpisana na sztywno – szablon bierze ją z faktów Ansible:
`{{ ansible_facts['distribution_release'] }}`. Ten sam plik działa na Ubuntu 22.04 i 24.04.

Zmiana `daemon.json` restartuje Dockera przez handler `Restart docker`.

## Uruchomienie

    ansible-playbook site.yml -K

`-K` pyta o hasło sudo. Inwentarz to jeden host – ta maszyna (`ansible_connection=local`).

## Sprawdzenie

    ansible-playbook site.yml -K            # drugi raz: changed=0
    ansible-playbook site.yml -K --check    # bez błędów
    ansible-lint                            # 0 uwag

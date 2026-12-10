# Zadanie 4 – kontener bazy danych gotowy do pracy zespołu

PostgreSQL 17 w kontenerze:

| Wymaganie | Jak |
|---|---|
| wolumin nazwany | `-v pgdane:/var/lib/postgresql/data` |
| hasło z pliku | `--env-file .env` (plik poza repo, prawa 600, wzór w `.env.example`) |
| limit pamięci | `--memory=512m` |
| restart | `--restart unless-stopped` |
| port tylko lokalnie | `-p 127.0.0.1:5432:5432` – baza nie jest widoczna z sieci |

## 1. Uruchomienie

    cp .env.example .env
    chmod 600 .env
    nano .env                       # wpisz własne hasło

    docker volume create pgdane
    docker run -d --name baza \
      --env-file .env \
      -v pgdane:/var/lib/postgresql/data \
      --memory=512m \
      --restart unless-stopped \
      -p 127.0.0.1:5432:5432 \
      postgres:17-alpine

    until docker exec baza pg_isready -h 127.0.0.1 -U zespol -d sklep; do sleep 1; done

Baza `sklep` powstaje przy pierwszym starcie ze zmiennej `POSTGRES_DB`.

## 2. Tabela i dane

    docker exec -i baza psql -U zespol -d sklep < dane.sql
    docker exec baza psql -U zespol -d sklep -c 'SELECT * FROM produkty;'

## 3. Sprawdzenie

    sudo ss -tlnp | grep 5432
    docker inspect -f '{{.HostConfig.Memory}} {{.HostConfig.RestartPolicy.Name}}' baza

Oczekiwane: nasłuch tylko na `127.0.0.1:5432` oraz `536870912 unless-stopped`
(536870912 bajtów = 512 MB).

## 4. Kopia zapasowa woluminu

Bazę najpierw zatrzymuję – kopia plików działającej bazy może być niespójna.

    docker stop baza
    docker run --rm -v pgdane:/zrodlo:ro -v "$PWD":/kopia ubuntu:24.04 \
      tar czf /kopia/pgdane.tar.gz -C /zrodlo .
    ls -lh pgdane.tar.gz

## 5. „Awaria” – usunięcie kontenera i woluminu

    docker rm baza
    docker volume rm pgdane

## 6. Odtworzenie z kopii

    docker volume create pgdane
    docker run --rm -v pgdane:/cel -v "$PWD":/kopia ubuntu:24.04 \
      tar xzf /kopia/pgdane.tar.gz -C /cel

Potem to samo `docker run` i `until ... pg_isready` co w kroku 1, i:

    docker exec baza psql -U zespol -d sklep -c 'SELECT * FROM produkty;'

## Wynik

Przed usunięciem i po odtworzeniu `SELECT` zwraca te same 3 wiersze:

     id |  nazwa   | cena
    ----+----------+-------
      1 | Kubek    | 25.00
      2 | Koszulka | 59.90
      3 | Naklejka |  4.50
    (3 rows)

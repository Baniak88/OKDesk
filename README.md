# OKDesk 0.2.0 · Windows i Chromebook

[![Windows i Chromebook](https://github.com/Baniak88/OKDesk/actions/workflows/windows.yml/badge.svg)](https://github.com/Baniak88/OKDesk/actions/workflows/windows.yml)

Eksperymentalna wersja [RustDesk](https://github.com/rustdesk/rustdesk/tree/c3ba6f9b8e82266c839e86d104966ec568eb5f5f) z panelem OKDesk i wskazówkami bezpiecznej pomocy po polsku i angielsku. Projekt niezależny od zespołu RustDesk. Kod zmian i instrukcje budowania są dostępne tutaj, a oryginalne źródła pobierane z ustalonej rewizji podczas kompilacji.

## Windows 0.2.1 (zmiany w kodzie)

**Wstrzymaj używanie wersji Windows do wyjaśnienia zgłoszonej blokady antywirusowej.** Dotyczy to również paczek testowych w Actions. Wersja 0.2.0 przeszła skan ClamAV, lecz środowisko testowe Microsoft Defender pominęło skan EXE. Wynik jest niepełny. Nie wyłączaj zabezpieczeń. Zachowaj nazwę wykrycia i nazwę pliku, bez haseł i identyfikatorów sesji. Odśwież każde ujawnione hasło jednorazowe. Wersja testowa jest niepodpisana.

Usunięto kartę zachęcającą do instalacji. Uprawnienia i ograniczenia wersji przenośnej pozostają bez zmian. Hasło w panelu głównym jest widoczne podczas przytrzymania oka, maksymalnie 5 sekund. Usunięto kopiowanie hasła dwuklikiem. Skan w CI to dodatkowa kontrola, nie gwarantuje bezpieczeństwa.

## Chromebook 0.2.0

- [OKDesk-Chromebook-amd64](https://github.com/Baniak88/OKDesk/actions/runs/52378305305/artifacts/18087930551)
- [OKDesk-Chromebook-arm64](https://github.com/Baniak88/OKDesk/actions/runs/52378305305/artifacts/18085944460)

Archiwa z GitHub Actions wymagają zalogowania i mają ograniczony okres dostępności. Na Chromebooku zamknij aplikację i uruchom w terminalu Linux:

```bash
cd ~ && curl -fL https://raw.githubusercontent.com/Baniak88/OKDesk/8687829fcec42d0e5b301efda2e730af4ac76167/install-chromebook.sh -o install-chromebook.sh && bash install-chromebook.sh && okdesk
```

Instalator szuka archiwum w katalogu domowym i pobranych plikach. W razie braku pobiera je przez nightly.link i weryfikuje SHA-256 względem wartości z GitHub Actions. Jeśli pobieranie się nie powiedzie, przenieś ZIP z GitHuba bez rozpakowania do katalogu domowego Linux i ponów polecenie.

Panel 0.2.0 ma elastyczny nagłówek, wklejanie numerycznego ID, skrót transferu plików w szerokim oknie i widok historii. W pakiecie dla ChromeOS panel odbierania połączeń zastąpiono instrukcją obsługi. Stan usługi przychodzącej nie jest w tym trybie wyświetlany. Kompilacja nie potwierdza dostępności sieci ani skuteczności zdalnego sterowania.

## Lista urządzeń na Windows i Chromebooku

[Pobierz OKDesk.html](https://github.com/Baniak88/OKDesk/raw/refs/heads/main/OKDesk.html) i otwórz lokalnie w Chrome. Dodaj nazwę, system i identyfikator. Przycisk „Kopiuj ID” pozwala wkleić numer w kliencie desktopowym lub w RustDesk Web. Sam panel nie steruje pulpitem. Lista nie synchronizuje się automatycznie. Do przenoszenia danych służy eksport i import JSON. Kopia zawiera jawne ID, nie publikuj jej na GitHubie. Test logiki w Node.js: `node test.cjs`.

## Chromebook z Linuksem (Crostini)

To klient do obsługi innych komputerów z Chromebooka. Uruchamia się z opcją `--no-server`, bez instalowania usługi systemowej. Nie udostępnia pulpitu ChromeOS. Linux i Windows korzystają z tej samej zmiany panelu OKDesk.

1. W terminalu Linux wpisz `dpkg --print-architecture`. Obsługiwane wyniki to **amd64** (Intel/AMD) i **arm64** (ARM).
2. W [Actions](https://github.com/Baniak88/OKDesk/actions/workflows/windows.yml) otwórz kompilację, w której zadanie Chromebook dla Twojego procesora zakończyło się sukcesem. Pobierz **OKDesk-Chromebook-amd64** lub **OKDesk-Chromebook-arm64**. Rozpakuj pliki do katalogu głównego „Pliki systemu Linux”.
3. W terminalu wykonaj:

```bash
cd ~
pkg="OKDesk-Chromebook-$(dpkg --print-architecture).deb"
sha256sum -c "$pkg.sha256" && sudo apt install "./$pkg"
okdesk
```

Po instalacji OKDesk znajdziesz także w menu aplikacji Linux. Usuwanie pakietu: `sudo apt remove okdesk`. Zaakceptuj instalację tylko po sprawdzeniu listy zmian. Program może współdzielić ustawienia z RustDesk w kontenerze. Nie uruchamiaj obu klientów jednocześnie.

## Połączenia z różnymi systemami

Na komputerze z Windows, Linux lub macOS, którym chcesz sterować, uruchom zgodny [klient RustDesk](https://rustdesk.com/docs/en/client/). Na obu urządzeniach ustaw tę samą infrastrukturę serwerową. Na komputerze docelowym wybierz ręczne zatwierdzanie. W OKDesk podaj ID zdalnego urządzenia i wybierz połączenie. Po zatwierdzeniu sprawdź sterowanie i rozłączenie. Zakres kontroli zależy od uprawnień systemu docelowego. Do kolejnych połączeń używaj historii klienta. Nie zapisuj haseł w repozytorium.

## Windows x64

1. Otwórz [GitHub Actions](https://github.com/Baniak88/OKDesk/actions/workflows/windows.yml) i wybierz udany przebieg dla gałęzi main.
2. Po zalogowaniu do GitHub pobierz z sekcji Artifacts archiwum **OKDesk-0.2.1-x64**. Jeżeli kompilacja jeszcze trwa lub zakończyła się błędem, plik może być niedostępny.
3. Rozpakuj archiwum na testowym komputerze Windows x64. Plik wykonywalny jest niepodpisany. Nie wyłączaj zabezpieczeń systemu. Sprawdź źródła przed uruchomieniem.
4. Do próby użyj dwóch własnych urządzeń. Sprawdź nazwę na panelu głównym, otwórz wskazówki i sprawdź oba języki. Wybierz ręczne zatwierdzanie sesji w ustawieniach bezpieczeństwa RustDesk. Najpierw odrzuć próbę połączenia, następnie zaakceptuj kolejną i sprawdź rozłączenie po obu stronach.

## Zakres

Zmiany dotyczą ekranu głównego klienta desktopowego. Obsługę ID, haseł, uprawnień, połączeń i aktualizacji zapewnia RustDesk. Pozostałe ekrany i nazwy systemowe mogą nadal pokazywać RustDesk. Wskazówki są informacyjne. Projekt nie wymusza konkretnych ustawień bezpieczeństwa. Przed testem sprawdź zapisane ustawienia istniejącej instalacji RustDesk. Brak własnego serwera, osobnego klienta WWW i pakietu Android.

## Odtworzenie kodu

W Bash z zainstalowanym Git uruchom w katalogu repozytorium:

```bash
bash prepare.sh
git -C rustdesk diff --check
```

Skrypt tworzy nowy katalog rustdesk z podmodułami i nakłada okdesk.patch. Pełne kroki kompilacji zawiera [.github/workflows/windows.yml](.github/workflows/windows.yml). W Actions można też wybrać Run workflow. Przy zmianie rewizji zaktualizuj prepare.sh, windows.yml i bridge.yml oraz ponownie sprawdź łatkę.

## Licencja

GNU AGPL v3, patrz [LICENSE](LICENSE). Źródła bazowe i konfiguracja kompilacji pochodzą z rustdesk/rustdesk, rewizja `c3ba6f9b8e82266c839e86d104966ec568eb5f5f`. Modyfikacje OKDesk z 28 grudnia 2026 obejmują panel Flutter i adaptację procesu budowania dla Windows x64. Zachowaj informacje o autorach i udostępnij odpowiadające wersji źródła przy dystrybucji.

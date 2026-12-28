# OKDesk 0.1.0 · Windows x64

[![Windows x64](https://github.com/Baniak88/OKDesk/actions/workflows/windows.yml/badge.svg)](https://github.com/Baniak88/OKDesk/actions/workflows/windows.yml)

Eksperymentalna wersja [RustDesk](https://github.com/rustdesk/rustdesk/tree/c3ba6f9b8e82266c839e86d104966ec568eb5f5f) z panelem OKDesk i wskazówkami bezpiecznej pomocy po polsku i angielsku. Projekt niezależny od zespołu RustDesk. Kod zmian i instrukcje budowania są dostępne tutaj, a oryginalne źródła pobierane z ustalonej rewizji podczas kompilacji.

## Wersja testowa

1. Otwórz [GitHub Actions](https://github.com/Baniak88/OKDesk/actions/workflows/windows.yml) i wybierz udany przebieg dla gałęzi main.
2. Po zalogowaniu do GitHub pobierz z sekcji Artifacts archiwum **OKDesk-0.1.0-x64**. Jeżeli kompilacja jeszcze trwa lub zakończyła się błędem, plik może być niedostępny.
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

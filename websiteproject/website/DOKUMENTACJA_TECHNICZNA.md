# 📖 Dokumentacja Techniczna - Deyungo Website

**Projekt:** Deyungo - Strona internetowa gry Factory Shooter  
**Technologia:** Django 6.0.3  
**Autor dokumentacji:** Automatycznie wygenerowana  
**Data:** 2026-05-28

---

## 📋 Spis Treści

1. [Przegląd Projektu](#przegląd-projektu)
2. [Architektura Aplikacji](#architektura-aplikacji)
3. [Struktura Katalogów](#struktura-katalogów)
4. [Komponenty](#komponenty)
5. [Routing](#routing)
6. [Baza Danych](#baza-danych)
7. [Frontend](#frontend)
8. [Administracja](#administracja)
9. [Instalacja i Uruchomienie](#instalacja-i-uruchomienie)
10. [Rozszerzenia Przyszłe](#rozszerzenia-przyszłe)

---

## 🎯 Przegląd Projektu

### Cel
Strona internetowa promująca grę **Deyungo: Factory Shooter** z funkcjonalnością wiki zawierającą bazę przedmiotów dostępnych w grze.

### Główne Cechy
- ✅ Menu główne zAnimacjąGradienty Gradientu
- ✅ Strona pobierania gry
- ✅ Wiki z interaktywnym systemem przedmiotów
- ✅ Strona Autorów
- ✅ Responsywny design (mobilne + desktop)
- ✅ Motyw: Dark Oldschool Forest (lata 90-te)
- ✅ Animacje firefly'ów i gradientów

### Stack Technologiczny
| Komponent | Wersja | Przeznaczenie |
|-----------|--------|---------------|
| Django | 6.0.3 | Backend Framework |
| Python | 3.x | Język programowania |
| CSS | 3 | Stylowanie |
| JavaScript | ES6+ | Interaktywność |
| HTML | 5 | Struktura |
| SQLite | default | Baza danych |

---

## 🏗️ Architektura Aplikacji

```
Deyungo Website
├── Frontend (HTML/CSS/JS)
│   ├── Szablony (Templates)
│   ├── Style CSS (Static)
│   └── Skrypty JS (Static)
│
├── Backend (Django)
│   ├── Views (Logika biznesowa)
│   ├── Models (ORM - Baza danych)
│   ├── URLs (Routing)
│   └── Admin (Panel administracyjny)
│
└── Baza Danych
    └── SQLite (domyślnie)
```

### Wzorzec MVC (Model-View-Controller)
Projekt stosuje wzorzec **MTV** (Model-Template-View) typowy dla Django:

- **Model** (`app/models.py`) → Definicja struktury danych
- **Template** (`app/templates/`) → Presentation layer (HTML)
- **View** (`app/views.py`) → Logika biznesowa (Python)

---

## 📂 Struktura Katalogów

```
websiteproject/website/
├── manage.py                          # Entry point Django
├── website/                           # Główne ustawienia projektu
│   ├── settings.py                   # Konfiguracja Django
│   ├── urls.py                       # URL główne projektu
│   └── wsgi.py                       # WSGI konfiguracja
│
├── app/                              # Główna aplikacja
│   ├── migrations/                   # Migracje bazy danych
│   │   └── 0001_initial.py          # Pierwsza migracja
│   ├── templates/app/                # Szablony HTML
│   │   ├── base.html                # Szablon bazowy
│   │   ├── home.html                # Menu główne
│   │   ├── wiki.html                # Wiki przedmiotów
│   │   ├── download.html            # Strona pobierania
│   │   └── authors.html             # Strona autorów
│   ├── static/app/                  # Pliki statyczne
│   │   ├── style.css                # Style CSS
│   │   ├── script.js                # Skrypty JavaScript
│   │   ├── logo.png                 # Logo
│   │   └── tree.png                 # Dekoracje drzew
│   ├── models.py                    # Modele bazy danych
│   ├── views.py                     # Widoki (views)
│   ├── urls.py                      # Routing aplikacji
│   ├── admin.py                     # Konfiguracja admina
│   ├── apps.py                      # Konfiguracja aplikacji
│   └── tests.py                     # Testy jednostkowe
│
├── db.sqlite3                       # Baza danych SQLite
└── requirements.txt                 # Zależności projektów
```

---

## 🔧 Komponenty

### 1. Models (`app/models.py`)

#### Model: `Item`
Reprezentuje przedmiot dostępny w grze Deyungo.

```python
class Item(models.Model):
    name = CharField(max_length=100)          # Nazwa przedmiotu
    description = TextField()                 # Opis szczegółowy
    image = ImageField(blank=True, null=True) # Ikona/obrazek
```

**Funkcjonalność:**
- Przechowywanie informacji o przedmiotach w grze
- Wyświetlanie w sekcji Wiki
- Każdy przedmiot ma unikalny ID (auto-generowany)

**Metadane:**
- `verbose_name`: "Przedmiot"
- `verbose_name_plural`: "Przedmioty"

---

### 2. Views (`app/views.py`)

#### Widok: `home(request)`
Wyświetla stronę główną z menu.

```python
def home(request):
    return render(request, 'app/home.html')
```

**Opis:** Zwraca szablon `home.html` bez dodatkowego kontekstu. Strona zawiera:
- Tytuł "DEYUNGO"
- Podtytuł "TREE PLANTING"
- Przyciski: "Pobierz" i "Przejdź do Wiki"
- Animacje firefly'ów i drzew

---

#### Widok: `download(request)`
Wyświetla stronę pobierania gry.

```python
def download(request):
    return render(request, 'app/download.html')
```

**Opis:** Strona pobierania z informacjami o wersji i rozmiarze. Przycisk pobierania jest aktualnie wyłączony (placeholder).

---

#### Widok: `wiki(request)`
Wyświetla wiki z przedmiotami.

```python
def wiki(request):
    items = Item.objects.all().order_by(Lower('name'))
    return render(request, 'app/wiki.html', {'items': items})
```

**Opis:** 
- Pobiera wszystkie przedmioty z bazy danych
- Sortuje alfabetycznie (case-insensitive)
- Przekazuje do szablonu `wiki.html`
- Szablon wyświetla grid przedmiotów z interaktywnym sidebarem

---

#### Widok: `authors(request)`
Wyświetla stronę autorów projektu.

```python
def authors(request):
    return render(request, 'app/authors.html')
```

**Opis:** Lista trzech autorów z ich rolami:
- Michał Kuczyński - Game Developer
- Dominik Wojdałowicz - Game Artist
- Piotr Swajda - Website Developer

---

### 3. Admin (`app/admin.py`)

```python
@admin.register(Item)
class ItemAdmin(admin.ModelAdmin):
    list_display = ('name',)
    search_fields = ('name',)
```

**Funkcjonalność:**
- Rejestracja modelu `Item` w panelu administracyjnym
- Wyświetlanie nazwy przedmiotu na liście
- Pole wyszukiwania po nazwie
- Panel dostępny na `/admin/`

---

## 🛣️ Routing

### URLs - `app/urls.py`

| URL | Name | View | Opis |
|-----|------|------|------|
| `/` | `home` | `home()` | Strona główna |
| `/download/` | `download` | `download()` | Pobieranie gry |
| `/wiki/` | `wiki` | `wiki()` | Wiki przedmiotów |
| `/authors/` | `authors` | `authors()` | Strona autorów |

### Routing Główny - `website/urls.py`

Aplikacja `app` powinna być dołączona do głównego `urls.py`:

```python
from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', include('app.urls')),
]
```

---

## 🗄️ Baza Danych

### Migracja - `app/migrations/0001_initial.py`

**Status:** ✅ Migracja zastosowana  
**Data:** 2026-05-20 12:15  
**Django Version:** 6.0.3

**Operacje:**
```
CreateModel: Item
  - id (BigAutoField, PK)
  - name (CharField, max_length=100)
  - description (TextField)
  - image (ImageField, nullable)
```

### Przygotowanie Bazy Danych

```bash
# Zastosowanie migracji
python manage.py migrate

# Utworzenie superusera
python manage.py createsuperuser

# Dodanie przedmiotów przez admin
# Przejdź na http://localhost:8000/admin/
```

---

## 🎨 Frontend

### Szablony HTML

#### `base.html` - Szablon Bazowy
**Funkcje:**
- Navbar z logowaniem
- Navigation links (MENU, WIKI, POBIERZ, AUTORZY)
- Active link highlighting
- Blok content dla podstron
- Ładowanie CSS i JS
- Google Fonts (Press Start 2P, VT323)

**Struktura Navbara:**
```
[Logo] [MENU] [WIKI] [POBIERZ] [AUTORZY]
```

---

#### `home.html` - Strona Główna
**Elementy:**
- Tytuł: "DEYUNGO"
- Podtytuł: "TREE PLANTING"
- Opis gry
- Przyciski: "Pobierz" i "Przejdź do Wiki"
- Animacje firefly'ów
- Dekoracyjne drzewa

---

#### `wiki.html` - Wiki Przedmiotów
**Struktura:**
```
[SIDEBAR]              [MAIN CONTENT]
- Ikona przedmiotu     - Grid przedmiotów (auto-fill)
- Nazwa               - Każdy kafelek zawiera:
- Opis                  * Ikona/obrazek
                        * Nazwa
                      - Hover: szczegóły w sidebarem
```

**Interaktywność:**
- Najedź myszką na przedmiot → Sidebar aktualizuje się
- Wyświetla: nazwa, opis, obrazek
- Placeholder "?" jeśli brak obrazka

---

#### `download.html` - Strona Pobierania
**Elementy:**
- Tytuł: "POBIERZ DEYUNGO"
- Placeholder na wersję (v1.0.0)
- Placeholder na rozmiar (500 MB)
- Przycisk pobierania (disabled)
- Przycisk powrotu do menu

---

#### `authors.html` - Strona Autorów
**Elementy:**
- Tytuł: "AUTORZY"
- Lista autorów z rolami
- Przycisk "Powrót"

---

### Style CSS - `style.css`

#### Paleta Kolorów
```css
--forest-dark: #0a1710        /* Bardzo ciemny zielony */
--forest-green: #1c3623       /* Ciemny zielony */
--leaf-green: #2d5a27         /* Średni zielony */
--highlight-green: #5ca944    /* Jasny zielony (accent) */
--wood-dark: #2c1e16          /* Ciemny brąz */
--wood-light: #5c4033         /* Jasny brąz */
--text-color: #e0eacb         /* Jasny tekst */
--glow: rgba(92, 169, 68, 0.5) /* Zielone podświetlenie */
```

#### Główne Sekcje Stylów

**1. Typografia**
- Font główny: `VT323` (monospace, retro)
- Font nagłówków: `Press Start 2P` (pixelated)
- Efekt: text-shadow z zielonym blaskiem

**2. Navbar**
- Wysokość: 70px
- Tło: #112918
- Brzeg dolny: 2px zielony

**3. Strona Główna (Home)**
- Gradient animowany (10s loop)
- Firefly'e z animacją unoszenia się
- Drzewa dekoracyjne z `mix-blend-mode: screen`

**4. Wiki Layout**
- Sidebar: 300px szerokości, ciemne tło
- Main content: grid auto-fill (min 100px)
- Interaktywne kafelki z hover effect

**5. Animacje**
- `floatingGradient`: Zmieniające się tło (5-10s)
- `float-firefly`: Firefly'e unoszą się
- `glow-firefly`: Pulsujące podświetlenie

---

### JavaScript - `script.js`

#### Funkcjonalność Wiki

```javascript
// Nasluchuje wszystkie kafelki przedmiotów
itemWrappers.forEach(wrapper => {
    wrapper.addEventListener('mouseenter', () => {
        // 1. Pobiera dane z atrybutów data-*
        const name = wrapper.getAttribute('data-name');
        const desc = wrapper.getAttribute('data-description');
        const imageUrl = wrapper.getAttribute('data-image');
        
        // 2. Aktualizuje sidebar
        sidebarTitle.textContent = name;
        sidebarDesc.textContent = desc;
        
        // 3. Wyświetla obrazek lub placeholder
        if (imageUrl && imageUrl.trim() !== '') {
            sidebarIcon.src = imageUrl;
            sidebarIcon.style.display = 'block';
            sidebarPlaceholder.style.display = 'none';
        } else {
            sidebarIcon.style.display = 'none';
            sidebarPlaceholder.style.display = 'block';
        }
    });
});
```

**Event Listener:** `mouseenter` (zamiast `mouseover` dla lepszej wydajności)

**Aktualizowane Elementy:**
- `#sidebar-title` → Nazwa przedmiotu
- `#sidebar-desc` → Opis przedmiotu
- `#sidebar-icon` → Obrazek przedmiotu
- `#sidebar-icon-placeholder` → Placeholder "?"

---

## 👨‍💼 Administracja

### Panel Administracyjny

**Dostęp:** `http://localhost:8000/admin/`

**Login:** Superuser (utworzony przy `createsuperuser`)

### Operacje

#### Dodawanie Przedmiotu
1. Zaloguj się do admina
2. Przejdź do "Przedmioty"
3. Kliknij "Add Przedmiot"
4. Wypełnij:
   - **Nazwa** (required)
   - **Opis** (required)
   - **Ikonka/Obrazek** (optional, upload PNG/JPG)
5. Kliknij "Save"

#### Edycja Przedmiotu
1. W liście Przedmiotów kliknij na nazwę
2. Zmień pola
3. Kliknij "Save"

#### Usuwanie Przedmiotu
1. W liście Przedmiotów zaznacz przedmiot
2. Z dropdown'u wybierz "Delete selected przedmioty"
3. Potwierdź

#### Wyszukiwanie
- Wpisz nazwę przedmiotu w pole wyszukiwania
- Wyniki filtrują się na bieżąco

---

## 🚀 Instalacja i Uruchomienie

### Wymagania
- Python 3.8+
- pip
- virtualenv (zalecane)

### Kroki Instalacji

#### 1. Klonowanie Repozytorium
```bash
git clone https://github.com/Mechan1-K/Deyungo.git
cd Deyungo/websiteproject/website
```

#### 2. Utworzenie Wirtualnego Środowiska
```bash
python -m venv venv

# Windows
venv\Scripts\activate

# macOS/Linux
source venv/bin/activate
```

#### 3. Instalacja Zależności
```bash
pip install django pillow
# lub jeśli istnieje requirements.txt:
pip install -r requirements.txt
```

#### 4. Migracje Bazy Danych
```bash
python manage.py migrate
```

#### 5. Utworzenie Superusera
```bash
python manage.py createsuperuser
# Podaj: username, email, password
```

#### 6. Uruchomienie Serwera
```bash
python manage.py runserver
```

**Dostęp:**
- Strona główna: `http://localhost:8000/`
- Admin: `http://localhost:8000/admin/`

---

### Zbieranie Plików Statycznych (Produkcja)

```bash
python manage.py collectstatic --noinput
```

---

## 🔮 Rozszerzenia Przyszłe

### 1. Funkcjonalności
- [ ] Strona pobierania połączona z rzeczywistym hostingiem
- [ ] Sekcja "Newsy" / Blog
- [ ] Galeria zrzutów ekranu
- [ ] Forum społeczności
- [ ] System komentarzy do przedmiotów
- [ ] Rankingi playerów

### 2. Ulepszenia UX/UI
- [ ] Dark mode / Light mode toggle
- [ ] Responsywny design na mobile (media queries)
- [ ] Lazy loading dla obrazków
- [ ] PWA (Progressive Web App)

### 3. Backend
- [ ] Cacowanie poprzez Redis
- [ ] API RESTful (Django REST Framework)
- [ ] Uwierzytelnianie OAuth2 (GitHub, Discord)
- [ ] Email notifications

### 4. Deployment
- [ ] Docker containerization
- [ ] CI/CD pipeline (GitHub Actions)
- [ ] Deploy na Heroku / PythonAnywhere
- [ ] Konfiguracja SSL/HTTPS

### 5. Testy
- [ ] Unit testy dla views
- [ ] Integration testy dla modeli
- [ ] E2E testy dla frontendu

---

## 📊 Statystyki Projektu

| Metryka | Wartość |
|---------|---------|
| Liczba Modeli | 1 (Item) |
| Liczba Views | 4 |
| Liczba Szablonów | 5 |
| Liczba Stron | 4 (+ admin) |
| Animacji CSS | 2 (gradient, firefly) |
| Responsywność | ✅ Tak (clamp, flexbox) |
| Baza Danych | SQLite (domyślna) |
| Python Version | 3.x |
| Django Version | 6.0.3 |

---

## 🐛 Troubleshooting

### Problem: "ModuleNotFoundError: No module named 'django'"
**Rozwiązanie:** Zainstaluj Django
```bash
pip install django
```

### Problem: "No module named 'PIL'"
**Rozwiązanie:** Zainstaluj Pillow (dla ImageField)
```bash
pip install pillow
```

### Problem: Migracje nie zastosowane
**Rozwiązanie:**
```bash
python manage.py makemigrations
python manage.py migrate
```

### Problem: Obrazki nie wyświetlają się
**Sprawdź:**
1. Czy plik został załadowany do admina?
2. Czy folder `media/` istnieje?
3. Czy w `settings.py` ustawione jest `MEDIA_URL` i `MEDIA_ROOT`?

```python
# settings.py
MEDIA_URL = '/media/'
MEDIA_ROOT = os.path.join(BASE_DIR, 'media')
```

### Problem: CSS/JS nie ładują się
**Sprawdź:**
1. Czy Django jest w trybie debug?
2. Czy `STATIC_URL` jest poprawnie ustawione?
3. Czy pliki są w `static/app/` ?

---

## 📞 Kontakt i Wsparcie

**Autorzy Projektu:**
- Michał Kuczyński - Game Developer
- Dominik Wojdałowicz - Game Artist
- Piotr Swajda - Website Developer

**GitHub:** https://github.com/Mechan1-K/Deyungo

---

## 📝 Historia Zmian

| Data | Wersja | Zmiana |
|------|--------|--------|
| 2026-05-20 | 1.0.0 | Initial release Django 6.0.3 |
| 2026-05-28 | 1.0.0 | Dokumentacja techniczna |

---

**Ostatnia aktualizacja:** 2026-05-28  
**Status:** ✅ Produkcja  
**Licencja:** Brak informacji (dodać)

---

*Dokumentacja wygenerowana automatycznie. Dla aktualizacji prosimy kontaktować się z zespołem developerskim.*

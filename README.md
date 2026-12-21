# SOLE — Your Favorite Recipe Journal

SOLE is a recipe discovery application built with Flutter. It allows users to explore food categories, discover new meals, search for recipes and follow step-by-step cooking instructions.

Designed with a warm, minimal and elegant visual identity, SOLE makes discovering your next favorite meal a simple and enjoyable experience.

## Screenshots

### Home Screen
![SOLE Home Screen](screenshots/home_page.png)

### Categories
![Categories](screenshots/categories.png)

### Search
![Search](screenshots/search_view.png)

### Recipe Details
![Recipe Details](screenshots/meal_recipe_details.png)

### Cooking Instructions
![Cooking Instructions](screenshots/meals_from_category.png)

## Features

- **Explore Categories** — Browse food categories with images and descriptions.
- **Search Categories** — Find categories quickly using the search bar.
- **Browse Recipes** — Discover meals belonging to each category.
- **Search Recipes** — Search for meals by name within a selected category.
- **Recipe Details** — View recipe images, ingredients, measurements and cooking instructions.
- **YouTube Tutorials** — Open video tutorials directly from recipe details.
- **Chef's Choice of the Day** — Discover a random recipe with a single tap.

## Technologies

- Flutter
- Dart
- Material Design
- Google Fonts
- HTTP package
- URL Launcher
- TheMealDB API

## API Integration

SOLE uses [TheMealDB API](https://www.themealdb.com/api.php) to retrieve recipe and category information.

| Functionality | API Endpoint |
|---|---|
| Get all categories | `categories.php` |
| Get meals by category | `filter.php?c={category}` |
| Search meals | `search.php?s={query}` |
| Get recipe details | `lookup.php?i={id}` |
| Get a random recipe | `random.php` |

Base URL:

`https://www.themealdb.com/api/json/v1/1/`

## Project Structure

```text
lib/
│
├── main.dart
│
├── models/
│   ├── category.dart
│   ├── meal.dart
│   └── meal_details.dart
│
├── screens/
│   ├── categories_screen.dart
│   ├── meals_screen.dart
│   └── recipe_details_screen.dart
│
├── services/
│   └── api_service.dart
│
└── theme/
    ├── app_colors.dart
    ├── app_theme.dart
    └── app_text_styles.dart

screenshots/
├── 01-home.png
├── 02-categories.png
├── 03-search.png
├── 04-recipe-details.png
└── 05-instructions.png
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- An Android emulator or physical device

### Installation

1. Clone the repository:

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

2. Navigate to the project directory:

```bash
cd sole_app
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## Design Philosophy

SOLE features a warm, natural and minimal visual identity inspired by the experience of collecting and discovering recipes.

The design combines soft neutral backgrounds, olive green accents, elegant typography and food photography to create a calm and inviting cooking experience.

---

**SOLE — Your Favorite Recipe Journal.**
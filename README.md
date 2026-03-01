# A5bar Cloud - News App

A modern Flutter news application that displays news from various categories using NewsAPI.

## Features

- 📰 Browse news by category (General, Business, Entertainment, Health, Science, Sports, Technology)
- ⚡ Dynamic news loading with loading indicators
- 🔄 Error handling with retry functionality
- 📱 Responsive design that works on different screen sizes

## Tech Stack

- **Flutter** for cross-platform app development
- **Dio** for HTTP requests
- **NewsAPI** for fetching news data

## Quick Start

```bash
# Clone and run
git clone <repository-url>
cd a5bar
flutter pub get
flutter run
```

## Setup

1. **Get NewsAPI Key**
   - Sign up at [NewsAPI.org](https://newsapi.org/)
   - Get your free API key
   - Replace the key in `lib/services/news_service.dart`

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
├── services/                 # External services
├── views/                    # Main screens
└── widgets/                  # Reusable components
```

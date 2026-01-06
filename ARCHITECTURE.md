# Project Architecture

## Structure

```
lib/
├── core/
│   └── utils/
│       └── google_auth_client.dart      # HTTP client for Google Auth
├── data/
│   ├── models/
│   │   └── drive_file.dart              # DriveFile model
│   └── repositories/
│       └── google_drive_repository.dart # Google Drive API operations
├── presentation/
│   ├── providers/
│   │   └── drive_provider.dart          # State management (ChangeNotifier)
│   ├── screens/
│   │   └── home_screen.dart             # Main screen
│   └── widgets/
│       └── image_grid_item.dart         # Reusable image card widget
└── main.dart                             # App entry point

```

## Architecture Pattern: MVVM + Repository

### Layers:

1. **Data Layer** (`data/`)
   - **Models**: Plain data classes (DriveFile)
   - **Repositories**: Handle data operations and API calls

2. **Presentation Layer** (`presentation/`)
   - **Providers**: State management using ChangeNotifier
   - **Screens**: UI pages
   - **Widgets**: Reusable UI components

3. **Core Layer** (`core/`)
   - **Utils**: Helper classes and utilities

### Data Flow:
```
UI (Screen) → Provider → Repository → API
                ↓
            notifyListeners()
                ↓
            UI Updates
```

## Benefits:
- ✅ Separation of concerns
- ✅ Testable code
- ✅ Reusable components
- ✅ Easy to maintain and scale
- ✅ Clear data flow

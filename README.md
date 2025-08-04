# Restaurant Menu App – iOS (SwiftUI + Combine)

## Overview

Restaurant Menu App is a modular iOS application built using SwiftUI, Combine, and Clean Architecture principles.  
It allows users to browse a restaurant menu by category, apply filters and sorting, and enjoy full offline functionality through local caching.

The project emphasizes scalability, testability, and a clean separation of concerns across layers.

---

## Features

### UI & UX
- Built entirely with SwiftUI and modern Apple UI standards
- Modular components: `MenuItemView`, `TagView`, `RatingView`, `ErrorView`, `FilterView`
- Offline banner and friendly error views
- Responsive UI that adapts to dynamic content and network status

### Functional Capabilities
- Fetches categorized menu from a remote API (JSONBin)
- Caches data locally for offline usage using file-based storage
- Real-time network monitoring using NWPathMonitor
- Filtering options:
  - Vegan
  - Hot
  - Available
- Sorting options:
  - Price (Low to High / High to Low)
  - Rating

---

## Architecture

The project follows MVVM with Clean Architecture layering.

- **Presentation**: SwiftUI Views + ViewModels (`ObservableObject`)
- **Domain**: Business logic via UseCases and domain models
- **Data**: DTOs, repositories, local/remote data sources
- **Core**: Shared infrastructure such as networking, local storage, monitoring

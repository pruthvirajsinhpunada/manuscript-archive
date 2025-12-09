# Manuscript Archive - iPad App

A professional iPad application for annotating Italian manuscript collections with real-time status tracking and persistent data storage.

## 🎯 Features

- **8 Italian Manuscript Collections** - Complete dataset with 1,290 manuscript images
- **Real Dataset Integration** - XML metadata, actual image counts, authentic historical data
- **Smart Status Tracking** - Pending → In Progress → Done workflow
- **Persistent Storage** - All statuses and activities saved across app restarts
- **Activity Feed** - Real-time tracking of annotations and drafts
- **Responsive Design** - Beautiful iPad-optimized interface

## 📚 Dataset

| Collection | Author/Content | Date | Images |
|------------|----------------|------|--------|
| Brescia | Felix Felicianus | 1490-1510 | 191 |
| Cassino | Petrarch's Canzoniere | 1401-1500 | 391 |
| Milano | Medieval collection | 14th-15th c. | 401 |
| Pavia | Renaissance docs | 16th century | 266 |
| Modena II.13 | Ancient letters | 14th-15th c. | 27 |
| Modena II.14 | Ancient letters cont. | 14th-15th c. | 6 |
| Modena II.12 | Medieval codex | 14th-15th c. | 7 |
| Bologna | Oratio fragment | 1501-1550 | 1 |

**Total: 1,290 manuscripts**

## 🚀 Getting Started

### Requirements
- Xcode 15.0+
- iOS 17.0+
- iPad (recommended: iPad Pro 13-inch)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/pruthvirajsinhpunada/manuscript-archive.git
cd manuscript-archive
```

2. Open the project:
```bash
open manuscript.xcodeproj
```

3. Select iPad Pro 13-inch simulator

4. Run the app (Cmd + R)

## 💡 How It Works

1. **Browse Collections** - View all 8 Italian manuscript collections
2. **Open Manuscript** - Status automatically changes to "In Progress"
3. **Annotate** - Fill out the annotation form with metadata
4. **Submit** - Status changes to "Done" with green checkmark
5. **Track Activity** - See your recent annotations in the activity feed

## 🏗️ Architecture

- **SwiftUI** - Modern declarative UI framework
- **UserDefaults** - Persistent status and activity storage
- **MVVM Pattern** - Clean separation of concerns
- **Modular Components** - Reusable view components

## 📁 Project Structure

```
manuscript/
├── Models/           # Data models (Collection, Manuscript, Activity)
├── Views/            # SwiftUI views
│   ├── Components/   # Reusable UI components
│   ├── HomeView.swift
│   ├── CollectionDetailView.swift
│   └── ManuscriptDetailView.swift
├── Services/         # Business logic
│   ├── DataService.swift
│   └── AnnotationStorage.swift
└── Theme/           # Design system (colors, fonts, dimensions)
```

## 🎨 Features in Detail

### Status Tracking
- **Pending** (orange) - Not yet started
- **In Progress** (pink) - Annotation form opened
- **Done** (green) - Annotation submitted

### Activity Logging
- Automatic timestamping ("2 hours ago", "Yesterday")
- Tracks completions and draft saves
- Persists across app restarts
- Shows 10 most recent activities

### Data Persistence
- Manuscript statuses saved to UserDefaults
- Activity history maintained
- Survives app restarts and updates

## 🔮 Future Enhancements

- [ ] Backend API integration
- [ ] CoreData migration for better performance
- [ ] Multi-user support with authentication
- [ ] Offline sync queue
- [ ] Advanced search and filtering
- [ ] Export annotations to PDF/CSV

## 📄 License

MIT License - see LICENSE file for details

## 👤 Author

**Pruthvirajsinh Punada**

---

Built with ❤️ for preserving historical manuscripts

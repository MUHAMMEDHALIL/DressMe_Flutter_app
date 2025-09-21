# DressMe - Smart Wardrobe Manager 👗🌦️

DressMe is an intelligent Flutter mobile application that helps users manage their wardrobe and get personalized outfit recommendations based on real-time weather conditions. The app combines fashion with technology to provide users with smart clothing suggestions.

## ✨ Features

- **User Authentication**: Secure Firebase authentication with login and registration
- **Smart Wardrobe Management**: Organize clothing items by categories (Upper wear, Lower wear, Outerwear, Shoes, Accessories)
- **Weather Integration**: Real-time weather data using OpenWeatherMap API
- **Intelligent Outfit Recommendations**: Weather-based clothing suggestions
- **Seasonal Organization**: Sort clothes by seasons (Spring, Summer, Fall, Winter)
- **Image Management**: Upload and manage clothing photos with Firebase Storage
- **Category System**: Organize items with custom categories
- **Profile Management**: User profile with preferences
- **Fashion Tips**: Built-in styling hints and recommendations
- **Location-based**: GPS location for accurate weather data

## 🛠️ Technologies Used

- **Flutter** - Cross-platform mobile development
- **Firebase** - Authentication, Firestore database, Storage
- **Provider** - State management
- **OpenWeatherMap API** - Weather data
- **MongoDB** - Additional database support
- **Cloudinary** - Image management
- **Geolocator** - Location services
- **Image Picker** - Camera and gallery access

## 📱 Screenshots

*Add screenshots here to showcase your app*

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.7.2)
- Dart SDK
- Android Studio / VS Code
- Firebase account
- OpenWeatherMap API key

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/MUHAMMEDHALIL/DressMe_Flutter_app.git
   cd DressMe_Flutter_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a new Firebase project
   - Enable Authentication, Firestore, and Storage
   - Download `google-services.json` (Android) and place in `android/app/`
   - Download `GoogleService-Info.plist` (iOS) and place in `ios/Runner/`

4. **API Keys Setup**
   - Get an API key from [OpenWeatherMap](https://openweathermap.org/api)
   - Copy `lib/config/app_config.example.dart` to `lib/config/app_config.dart`
   - Update your API key in the configuration file
   - **Never commit your actual API keys to version control!**

5. **Run the app**
   ```bash
   flutter run
   ```

## 📂 Project Structure

```
lib/
├── db_helper/          # Database helper classes
├── global/             # Global variables and configurations
├── models/             # Data models
├── screen/             # UI screens
│   ├── authentication/ # Login/Register screens
│   └── ...            # Other screens
├── services/           # API services and providers
├── widgets/            # Reusable UI components
└── main.dart          # App entry point
```

## 🔧 Configuration

### Firebase Configuration
1. Set up Firebase project
2. Enable Authentication methods (Email/Password)
3. Configure Firestore rules
4. Set up Storage bucket

### Weather API Configuration
1. Register at OpenWeatherMap
2. Get your API key
3. Copy `lib/config/app_config.example.dart` to `lib/config/app_config.dart`
4. Replace `YOUR_OPENWEATHERMAP_API_KEY_HERE` with your actual API key

## 🤝 Contributing

Contributions are welcome! Please read our [Contributing Guidelines](CONTRIBUTING.md) for details.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- **MUHAMMED HALIL** - Initial work - [GitHub](https://github.com/MUHAMMEDHALIL)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- OpenWeatherMap for weather data
- All contributors who helped with this project

## 📞 Support

If you have any questions or need help, please open an issue on GitHub.

---

**Made with ❤️ using Flutter**

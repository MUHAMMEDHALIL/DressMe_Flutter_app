# Contributing to DressMe App 🤝

Thank you for your interest in contributing to DressMe! We welcome contributions from everyone.

## How to Contribute

### Getting Started

1. Fork the repository
2. Clone your fork: `git clone https://github.com/MUHAMMEDHALIL/DressMe_Flutter_app.git`
3. Create a new branch: `git checkout -b feature/your-feature-name`
4. Make your changes
5. Test your changes
6. Commit your changes: `git commit -m 'Add some feature'`
7. Push to your branch: `git push origin feature/your-feature-name`
8. Submit a pull request

### Development Setup

1. **Install Flutter**
   - Follow the [Flutter installation guide](https://docs.flutter.dev/get-started/install)
   - Ensure Flutter SDK >=3.7.2

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup Firebase**
   - Create a Firebase project
   - Add your configuration files
   - Enable required services (Auth, Firestore, Storage)

4. **API Keys**
   - Get OpenWeatherMap API key
   - Copy `lib/config/app_config.example.dart` to `lib/config/app_config.dart`
   - Update configuration files with your actual API keys
   - **Never commit actual API keys to the repository**

### Code Style

- Follow [Dart style guide](https://dart.dev/guides/language/effective-dart/style)
- Use meaningful variable and function names
- Add comments for complex logic
- Format code: `dart format .`
- Analyze code: `flutter analyze`

### Commit Message Convention

Use clear and meaningful commit messages:

- `feat: add new feature`
- `fix: bug fix`
- `docs: update documentation`
- `style: formatting changes`
- `refactor: code refactoring`
- `test: add or update tests`
- `chore: maintenance tasks`

Example:
```
feat: add weather-based outfit suggestions

- Implement algorithm for temperature-based recommendations
- Add seasonal clothing filtering
- Update UI to display weather info
```

### Pull Request Guidelines

- **Title**: Clear and descriptive
- **Description**: Explain what changes you made and why
- **Testing**: Describe how you tested your changes
- **Screenshots**: Include screenshots for UI changes
- **Breaking Changes**: Clearly mark any breaking changes

### Types of Contributions

#### 🐛 Bug Reports
- Use the issue template
- Include reproduction steps
- Provide environment details
- Add screenshots if applicable

#### ✨ Feature Requests
- Describe the feature clearly
- Explain the use case
- Consider implementation complexity
- Discuss with maintainers first for major features

#### 📝 Documentation
- Fix typos and grammar
- Improve examples
- Add missing documentation
- Update outdated information

#### 🧪 Testing
- Add unit tests
- Add widget tests
- Improve test coverage
- Fix failing tests

### Code Review Process

1. Automated checks must pass (linting, tests)
2. At least one maintainer review required
3. Address review feedback
4. Squash commits if needed
5. Maintainer will merge when ready

### Areas That Need Help

- [ ] Unit and widget tests
- [ ] UI/UX improvements
- [ ] Performance optimizations
- [ ] Accessibility features
- [ ] Internationalization (i18n)
- [ ] Dark mode support
- [ ] Additional weather providers
- [ ] Machine learning for better recommendations

### Getting Help

- Check existing issues and discussions
- Ask questions in issues
- Join our community discussions
- Read the documentation

### Code of Conduct

Be respectful and inclusive:
- Use welcoming and inclusive language
- Be respectful of different viewpoints
- Accept constructive criticism gracefully
- Focus on what is best for the community
- Show empathy towards other community members

### Recognition

Contributors will be:
- Listed in the README
- Credited in release notes
- Invited to join the contributors team

## Thank You! 🙏

Your contributions make DressMe better for everyone. We appreciate your time and effort!

---

*Questions? Feel free to open an issue or start a discussion.*
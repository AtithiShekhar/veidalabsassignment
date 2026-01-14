# Learn with Jiji - The AI Learning Companion

A Flutter application for VeidaLabs' AI-driven learning companion.

## About the Screen

This is the main landing screen of "Learn with Jiji" featuring:

- **Jiji Avatar**: A custom-painted AI companion avatar with glowing tech orbs
- **Search Input**: Clean search bar with placeholder "Explain RAG"
- **Response Card**: Displays Jiji's AI responses with formatted text and bullet points
- **Resource Tiles**: Interactive tiles for PPTs, videos, and documents with action buttons

## Architecture

- **State Management**: Provider pattern for clean, scalable state management
- **Separation of Concerns**: Models, Providers, Screens, and Widgets are organized separately
- **Custom Painting**: Avatar created using Flutter's CustomPainter for pixel-perfect rendering

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── chat_message.dart     # Data models
├── providers/
│   └── chat_provider.dart    # State management
├── screens/
│   └── home_screen.dart      # Main screen
└── widgets/
    ├── jiji_avatar.dart      # Custom painted avatar
    ├── chat_input.dart       # Search input field
    └── jiji_response_card.dart # Response display
```

## Security Considerations

- Input sanitization before processing
- No hardcoded API keys or secrets
- Provider pattern prevents state exposure
- Clean separation prevents data leakage

## Running the App

```bash
flutter pub get
flutter run
```

## Building APK

```bash
flutter build apk --release
```

## Dependencies

- provider: ^6.1.1 (State Management)
- google_fonts: ^6.1.0 (Typography)
- flutter_svg: ^2.0.9 (SVG Support)

## AI Tools Usage

Claude AI was used to assist with:
- Code structure and architecture decisions
- Widget implementation patterns
- Custom painter logic for the avatar
- State management setup

---

**VeidaLabs** - Make AI your Friend

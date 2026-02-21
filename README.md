# VangtiChai - Taka Change Calculator

A Flutter application for **CSE 489: Mobile Application Development - Assignment 1**.

## Description

VangtiChai lets you enter a money amount via a custom numeric keypad and calculates the change breakdown in Bangladeshi Taka notes (৳500, ৳100, ৳50, ৳20, ৳10, ৳5, ৳2, ৳1).

## Features

- **Custom Numeric Keypad**: Digits 0-9, Clear (C), and Backspace (⌫) buttons
- **Real-time Change Calculation**: Greedy algorithm breaks down the entered amount into minimum Taka notes
- **Responsive Layouts**: Adapts to portrait and landscape orientations
- **Phone & Tablet Support**: Scales gracefully across screen sizes

## How to Run

```bash
# Get dependencies
flutter pub get

# Run on connected device or emulator
flutter run

# Run tests
flutter test
```

## Tested Devices

| Device        | Screen Size   | Portrait | Landscape |
|---------------|---------------|----------|-----------|
| Pixel XL      | 411 x 731 dp  | ✅        | ✅         |
| Nexus 10      | 800 x 1280 dp | ✅        | ✅         |
| Pixel 5       | 393 x 851 dp  | ✅        | ✅         |
| Pixel 7 Pro   | 412 x 892 dp  | ✅        | ✅         |
| iPad Air      | 820 x 1180 dp | ✅        | ✅         |

## Tech Stack

- **Framework**: Flutter
- **Language**: Dart
- **Min SDK**: Android 5.0 (API 21)

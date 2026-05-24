# all_state

## About

`all_state` is a specialized Flutter project designed to compare and contrast the top three state management solutions in the Flutter ecosystem: **Provider**, **Riverpod**, and **Bloc**.

It implements the same logical feature (a Counter) using each pattern to help developers understand the syntax, setup, and boilerplate differences between them.

## Features

- **Multi-Engine Support:** Switch between state management engines in `main.dart`.
- **Provider Implementation:** Classic ChangeNotifier pattern.
- **Riverpod Implementation:** Modern functional approach with global providers.
- **Bloc Implementation:** Event-driven architecture with structured states.

## Table of Contents

- [About](#about)
- [Features](#features)
- [Install & Setup](#install--setup)
- [Project Structure](#project-structure)
- [How to Switch Engines](#how-to-switch-engines)
- [Comparison Overview](#comparison-overview)

## Install & Setup

```sh
# Install all dependencies
flutter pub get
```

## Project Structure

```text
lib/
├── providers/
│   ├── counter_bloc_impl.dart      (Bloc & Events)
│   ├── counter_provider_impl.dart  (ChangeNotifier)
│   └── counter_riverpod_impl.dart  (Riverpod Providers)
├── ui/
│   └── counter_page.dart           (Shared/Specific UI logic)
└── main.dart                       (Entry point & engine selector)
```

## How to Switch Engines

In `lib/main.dart`, you can select which state management engine to run by changing the `selectedManager` constant:

```dart
// Change this value to switch engines
const StateEngine selectedManager = StateEngine.riverpod;
// Options: StateEngine.provider, StateEngine.riverpod, StateEngine.bloc
```

## Comparison Overview

| Engine       | Strategy                         | Key Components                                     |
| :----------- | :------------------------------- | :------------------------------------------------- |
| **Provider** | InheritedWidget / ChangeNotifier | `ChangeNotifierProvider`, `Consumer`               |
| **Riverpod** | Functional / Global State        | `ProviderScope`, `ConsumerWidget`, `StateProvider` |
| **Bloc**     | Streams / Events / States        | `BlocProvider`, `BlocBuilder`, `Events`            |

---

This project serves as a "Rosetta Stone" for state management, making it easier to migrate or choose the best tool for your next project.

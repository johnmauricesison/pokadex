# 📱 Pokadex – Productivity, Journaling, and Learning App (SwiftUI + SwiftData + Firebase)

**Author:** John Maurice P. Sison  
**Course:** ITWM105 – Swift Prelim Project  
**Status:** 🚧 In Progress  
**Date:** 2025  

---

## 🧭 Overview

**Pokadex** is a creative, productivity-focused mobile app built with **SwiftUI**, **SwiftData**, and **Firebase**.  
It serves as a **personal space for knowledge, creativity, and productivity**, allowing users to organize their life through **flashcards, journals, notes, and community sharing**.

Originally designed as a study tool, Pokadex now extends to a wider audience —  
whether you’re a **student**, **artist**, **writer**, or **organizer**, Pokadex helps you store, manage, and share your ideas with others.  

The name **Pokadex** reflects its core features:  
**Po** → Pomodoro, **Ka** → Kanban, **Dex** → Decks (Flashcards / Notes / Journals)

---

## ✨ Key Features

### 🔐 Firebase Authentication
- Secure user **login, registration, and logout**  
- Fully functional **password reset via email**  
- Firebase handles authentication and user sessions  

### 🧠 Decks, Notes, and Journals
- Create **different types of decks**:
  - 🧩 **Study Decks** – Question and Answer format for review sessions  
  - 📝 **Note Decks** – Text-based cards for thoughts, ideas, or quick notes  
  - 📔 **Journal Decks** – Aesthetic entries with text + image combinations  
- Each flashcard supports **images**, allowing creative or visual journals  
- Cards can be edited, deleted, or organized by topic or theme  
- Users can **share decks** publicly with the **community** (in development)

### 🧑‍🎓 Study Mode
- Focused mode that only displays **question and answer** pairs  
- Interactive card flipping and navigation (Prev / Next)  
- Designed for minimal distraction and easy recall learning  

### 🗂 Kanban Board
- Task management using a **three-column system**:
  - **To Do**
  - **In Progress**
  - **Done**
- Clean, minimal layout for managing goals and projects  

### ⏱ Pomodoro Timer
- Built-in **focus timer** with customizable intervals  
- Start, stop, and reset controls  
- Encourages focus through time-boxed work sessions  

### 🏠 Dashboard
- Displays **daily goals**, recent decks, and progress tracking  
- Personalized greeting and profile picture  
- Fast navigation to all major features  

### 👤 Profile & Settings
- View and edit personal profile information  
- Manage preferences and app settings  

---

## 🧩 Development Details

**Frameworks & Tools Used:**
- 🧱 **SwiftUI** – Declarative interface for all views  
- 💾 **SwiftData** – Local data storage for decks, cards, and settings  
- 🔥 **Firebase Authentication** – Secure login and password reset  
- 🧠 **MVVM Architecture** – Clean, reactive data flow between model and UI  
- 🎨 **Figma** – UI/UX design and prototyping  

---

## 💡 Vision

Pokadex is built for **everyone** — not just students.  
It aims to become a **digital space for productivity and creativity**, where users can:

- Store and organize **study materials**, **personal notes**, and **journals**  
- Create **visual archives** with text and image flashcards  
- Build **aesthetic collections** for ideas or inspiration  
- Connect with others by **sharing decks publicly** within a community  

Future versions will include:
- 🌐 **Community Sharing** – Let users upload and explore shared decks  
- 💬 **Collaborative Decks** – Shared decks for study groups or creative projects  
- ☁️ **Cloud Sync** – Access decks across devices using Firebase Firestore  
- 🖼️ **Rich Media Support** – Add photos, links, and styled text to cards  

---

## 💻 Current Progress

✅ **Implemented**
- Firebase Authentication (Login, Register, Logout)  
- Password Reset via email  
- Flashcard Decks (create, edit, delete, study mode)  
- Pomodoro Timer (basic functionality)  
- Kanban Board (static version)  
- Dashboard & Profile screens  

🚧 **In Progress**
- Deck type customization (Notes, Journal, Study)  
- Community sharing and social integration  
- Cloud sync and Firestore data support  
- Enhanced UI for card image uploads  

---

## 🧩 Project Structure

```text
Pokadex/
│
├── Models/
│   ├── FlashcardModel.swift
│   ├── DeckModel.swift
│   └── UserModel.swift
│
├── Views/
│   ├── HomeView.swift
│   ├── DeckView.swift
│   ├── KanbanView.swift
│   ├── PomodoroView.swift
│   ├── ProfileView.swift
│   └── Authentication/
│       ├── LoginView.swift
│       ├── RegisterView.swift
│       ├── ResetPasswordView.swift
│
├── Components/
│   ├── AddCardView.swift
│   ├── StudyView.swift
│   ├── DeckCardView.swift
│   └── KanbanColumn.swift
│
├── Resources/
│   └── Assets.xcassets
│
└── PokadexApp.swift

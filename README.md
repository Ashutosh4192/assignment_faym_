# Faym – Signup Flow (Flutter Assignment)

A Flutter application implementing a complete **signup flow** with **Google signup** and **Manual signup**, built using **Clean Architecture**, **Provider state management**, and a **modern, gradient-based UI**.

---

## ✨ Features

### 🔐 Signup Methods
- **Google Signup**
  - Fetches:
    - Full Name
    - Email
  - Signup type marked as **Google**

- **Manual Signup**
  - Fields:
    - Full Name
    - Username
    - Date of Birth (13+ validation)
    - Gender
    - Instagram Username
    - YouTube Channel Username
  - Inline validation with error messages
  - Submit enabled only when form is valid

---

### 🎨 UI & UX
- Full-screen **linear gradient backgrounds**
- Modern typography using **custom font (Recoleta)**
- Clean spacing and visual hierarchy
- **Swipe to complete signup** interaction
- Disabled states & visual feedback
- User Details shown inside a content-sized Card
- Logout with confirmation dialog
- Back navigation disabled on final screen

---

## 🧱 Architecture

The project follows **Clean Architecture principles**:

---

### Layer Responsibilities
- **Domain**: Business models (`UserEntity`)
- **Data**: Google Sign-In implementation
- **Presentation**: UI, state, navigation
- **Core**: Shared utilities and validators

---

## 🧠 State Management

- **Provider** is used for app-level signup state
- `SignupProvider` holds the current user
- UI reacts safely to null / logout states

---

## 🛡 Validations

- Full Name: Required
- Username: Minimum 3 characters
- DOB: User must be **13 years or older**
- Gender: Required
- Instagram & YouTube usernames: Required
- Submit disabled until all validations pass

---

## 📦 Dependencies

```yaml
provider
google_sign_in
intl
flutter_swipe_button

# Dynamic Form JSON — Flutter

> A configuration-driven Flutter form prototype that dynamically renders profile and nested child-section fields from a JSON definition.

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/JSON-Driven-000000?style=for-the-badge&logo=json&logoColor=white" alt="JSON">
  <img src="https://img.shields.io/badge/Architecture-Layered-6C63FF?style=for-the-badge" alt="Architecture">
</p>

## 📌 Overview

**Dynamic Form JSON** is a Flutter prototype for building forms from external configuration rather than hardcoding every field directly in the UI.

The application reads a profile-form definition from:

```text
assets/json/profile_form.json
```

and converts that configuration into strongly structured Dart models before rendering the form.

The project demonstrates a practical approach to **configuration-driven UI**, where changes to the form definition can change the fields and sections displayed by the application without requiring the complete screen layout to be rewritten.

---

## 🎯 What This Project Demonstrates

* JSON-driven form configuration
* Runtime form rendering
* Separation between configuration, data models, services, and UI
* Reusable field rendering
* Section-based form organization
* Nested child sections
* Required/editable field metadata
* Text and numeric input handling
* Dropdown field rendering
* Asset-based mock data loading
* Flutter asynchronous UI using `FutureBuilder`

---

# 🏗️ Architecture

The project uses a simple layered architecture designed around configuration-driven rendering.

```mermaid
flowchart TD
    A[JSON Configuration] --> B[MockApiService]
    B --> C[JSON Decode]
    C --> D[ScreenConfig]
    D --> E[FieldConfig]
    E --> F[DynamicFormScreen]

    F --> G[DynamicFieldWidget]
    F --> H[ChildSectionWidget]

    G --> I[Text / Number / Dropdown Field]
    H --> J[Nested Child Fields]
```

### Data Flow

```text
profile_form.json
        ↓
MockApiService
        ↓
jsonDecode()
        ↓
ScreenConfig.fromJson()
        ↓
FieldConfig.fromJson()
        ↓
DynamicFormScreen
        ↓
DynamicFieldWidget / ChildSectionWidget
        ↓
Flutter UI
```

---

# 🧩 Project Structure

```text
flutter_dynamic_form_json/
│
├── android/
├── ios/
│
├── assets/
│   └── json/
│       └── profile_form.json
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   ├── field_config.dart
│   │   └── screen_config.dart
│   │
│   ├── services/
│   │   └── mock_api_service.dart
│   │
│   └── ui/
│       ├── screens/
│       │   └── dynamic_form_screen.dart
│       │
│       └── widgets/
│           ├── dynamic_field_widget.dart
│           └── child_section_widget.dart
│
├── test/
│   └── widget_test.dart
│
├── analysis_options.yaml
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

---

# ⚙️ How It Works

## 1. JSON Defines the Form

The form structure is stored in a JSON configuration containing metadata such as:

* Field name
* Display label
* Control type
* Data type
* Required state
* Editable state
* Section header
* Section ordering
* Reference table/column metadata
* Child-section configuration

Example:

```json
{
  "fieldname": "FirstName",
  "yourlabel": "First Name",
  "controlname": "text",
  "isRequired": true,
  "isEditable": true,
  "type": "string",
  "sectionHeader": "BASIC DETAILS",
  "sectionOrder": 1
}
```

This allows the form definition to remain outside the widget implementation.

---

## 2. Configuration Is Loaded Through a Service

`MockApiService` acts as the data-access boundary.

Its current flow is:

```text
Future
  ↓
Load JSON asset
  ↓
Decode JSON
  ↓
Create ScreenConfig
```

The service currently introduces a small simulated delay to behave more like an asynchronous data source.

This structure makes it easier to replace the local JSON source with a real API in a future version.

---

## 3. JSON Is Converted Into Models

The project uses dedicated models instead of passing raw JSON throughout the UI.

### ScreenConfig

Represents the overall screen configuration.

```dart
class ScreenConfig {
  final String menuID;
  final List<FieldConfig> fields;
  final List<dynamic> children;
}
```

### FieldConfig

Represents an individual form field.

```dart
class FieldConfig {
  final String fieldName;
  final String label;
  final String controlName;
  final bool isRequired;
  final bool isEditable;
  final String type;
  final String sectionHeader;
  final int sectionOrder;
}
```

This creates a clearer boundary between **raw configuration data** and **UI rendering logic**.

---

# 🖥️ Dynamic Form Rendering

`DynamicFormScreen` receives the parsed configuration and organizes fields by their configured section.

Current sections in the sample configuration include:

### BASIC DETAILS

* Job
* First Name
* Email
* Contact Number
* Alternate Contact Number
* Designation
* Profile Status

### LOCATION

* Country
* State
* City
* Pincode

### REFERRED BY (OPTIONAL)

* Employee Name
* Designation

The JSON also contains nested child sections for:

### EDUCATION DETAILS

* Education
* Board / University
* Specialization
* Percentage
* Passing Year

### WORK EXPERIENCE

* Previous Company Name
* Designation
* Experience

The configuration contains additional metadata intended for broader form-generation scenarios, while the current Flutter renderer focuses on the core field and section information needed by the prototype.

---

# 🧱 Reusable UI Components

## DynamicFieldWidget

The reusable field renderer currently handles:

```text
controlname = dropdown
        ↓
DropdownButtonFormField

other supported field types
        ↓
TextFormField
```

Input type is also derived from the configuration:

```text
type = number
        ↓
TextInputType.number

type = string
        ↓
TextInputType.text
```

The widget also respects the `isEditable` flag and skips rendering fields marked as non-editable.

---

## ChildSectionWidget

Child sections are rendered separately from the primary form fields.

This provides a foundation for configuration structures such as:

```text
Profile
 ├── Basic Details
 ├── Location
 ├── Referred By
 │
 ├── Education Details
 │     ├── Education
 │     ├── Board / University
 │     ├── Specialization
 │     ├── Percentage
 │     └── Passing Year
 │
 └── Work Experience
       ├── Previous Company
       ├── Designation
       └── Experience
```

This separation is useful when a backend system exposes parent/child form configurations.

---

# 🔄 Configuration-Driven UI

The key architectural idea behind the project is:

```text
Traditional UI
────────────────────────
Code → Fields → UI


Configuration-Driven UI
────────────────────────
JSON → Parser → Models → Renderer → UI
```

Instead of creating each field manually:

```dart
TextFormField(...)
TextFormField(...)
DropdownButtonFormField(...)
TextFormField(...)
```

the application can derive the basic field structure from configuration.

That makes the pattern suitable for systems where forms are managed externally through APIs, admin panels, database configuration, or server-driven metadata.

---

# 🛠️ Tech Stack

| Category       | Technology                     |
| -------------- | ------------------------------ |
| Framework      | Flutter                        |
| Language       | Dart                           |
| UI             | Flutter Material               |
| Configuration  | JSON                           |
| Parsing        | `dart:convert`                 |
| Asset Loading  | Flutter `rootBundle`           |
| Async UI       | `FutureBuilder`                |
| Architecture   | Layered / configuration-driven |
| Platforms      | Android / iOS                  |
| SDK Constraint | Dart SDK `^3.8.1`              |

The current `pubspec.yaml` uses Flutter SDK dependencies together with `cupertino_icons` and `flutter_lints`, and registers `assets/json/profile_form.json` as a Flutter asset.

---

# 🚀 Getting Started

## Prerequisites

Install:

* Flutter SDK
* Dart SDK compatible with the project's SDK constraint
* Android Studio or VS Code
* Android Emulator / physical Android device
* Xcode for iOS development

Verify Flutter:

```bash
flutter doctor
```

---

## Clone

```bash
git clone https://github.com/BabluandroidDev/flutter_dynamic_form_json.git
```

```bash
cd flutter_dynamic_form_json
```

---

## Install Dependencies

```bash
flutter pub get
```

---

## Run

```bash
flutter run
```

The application starts at the `DynamicFormScreen`.

---

# 🧪 Testing

The repository contains a Flutter widget-test scaffold under:

```text
test/widget_test.dart
```

The current test file is still based on Flutter's default counter-example template and should be replaced with tests that validate the actual dynamic-form behavior.

A production-oriented test suite should eventually cover:

```text
JSON Parsing
     ↓
Model Mapping
     ↓
Field Rendering
     ↓
Required/Editable Rules
     ↓
Nested Child Sections
     ↓
Form Submission
```

---

# 📈 Current Scope

### Implemented

* ✅ JSON asset configuration
* ✅ JSON decoding
* ✅ Typed configuration models
* ✅ Asynchronous configuration loading
* ✅ Section grouping
* ✅ Dynamic text fields
* ✅ Numeric input handling
* ✅ Dropdown field rendering
* ✅ Editable/non-editable field handling
* ✅ Nested child-section rendering
* ✅ Reusable field widgets
* ✅ Android and iOS project structure

### Current Prototype Limitations

* ⚠️ Dropdown choices are currently sample/static values
* ⚠️ Form values are not yet collected into a submission model
* ⚠️ Submit action is currently a UI placeholder
* ⚠️ No remote API integration yet
* ⚠️ No persistent form state
* ⚠️ Validation rules are not yet fully driven by JSON
* ⚠️ Child sections currently render fields without a complete dynamic collection-management workflow
* ⚠️ Automated tests are still pending

These limitations are intentional areas for further evolution rather than hidden implementation details.

---

# 🧭 Production Roadmap

The next evolution of the project would be to turn the prototype into a reusable dynamic-form engine.

## Phase 1 — Form State

Introduce:

* `Form`
* `FormFieldState`
* Centralized field values
* Dirty-state tracking
* Reset functionality

```text
JSON
 ↓
Form Schema
 ↓
Form State
 ↓
UI
```

## Phase 2 — Dynamic Validation

Move validation rules into JSON:

```json
{
  "fieldname": "emailAddress",
  "type": "string",
  "isRequired": true,
  "validation": {
    "format": "email"
  }
}
```

Support:

* Required validation
* Regex validation
* Min/max values
* Length constraints
* Custom validation rules

## Phase 3 — Real API Integration

Replace:

```text
MockApiService
```

with a real API-backed service:

```text
Backend API
     ↓
JSON Schema
     ↓
Repository / Service
     ↓
Typed Models
     ↓
Dynamic Form Renderer
```

This would enable server-controlled form configuration.

## Phase 4 — Dynamic Data Sources

Dropdowns can eventually use configuration such as:

```text
Country
   ↓
State
   ↓
City
```

with dependency-aware API queries.

For example:

```text
Country selected
      ↓
Load states
      ↓
State selected
      ↓
Load cities
```

## Phase 5 — Nested Collections

Improve child sections to support:

* Add item
* Edit item
* Delete item
* Reorder item
* Multiple education records
* Multiple work-experience records

## Phase 6 — Production Quality

Add:

* Unit tests
* Widget tests
* Integration tests
* Error states
* Retry handling
* Dependency injection
* Repository abstraction
* Accessibility support
* CI/CD
* Static analysis
* Performance testing

---

# 💡 Engineering Value

This project explores an important pattern for enterprise applications:

> **Move UI structure into configuration when form requirements are expected to change frequently.**

Instead of shipping a new UI implementation every time a business form changes, a server-driven or configuration-driven architecture can allow the application to interpret updated metadata.

The current prototype represents the foundation of that approach:

```text
Configuration
      ↓
Parsing
      ↓
Typed Models
      ↓
Rendering Rules
      ↓
Reusable Widgets
      ↓
Dynamic UI
```

---

# 📚 Example Use Cases

A configuration-driven form renderer can be useful for applications such as:

* Employee onboarding
* Candidate registration
* Customer profiles
* CRM forms
* HR systems
* Survey applications
* Dynamic data-entry screens
* Admin-configurable mobile workflows
* Enterprise applications where form definitions change frequently

---

# 👨‍💻 Author

### Bablu Gupta

Senior Android Developer & Software Engineer

🌐 **Portfolio**
https://babluandroiddev.github.io

🐙 **GitHub**
https://github.com/BabluandroidDev

💼 **LinkedIn**
Add your LinkedIn profile here

---

# ⭐ Project

If you find this implementation useful as a reference for configuration-driven Flutter UI, consider giving the repository a ⭐.

<p align="center">
  <strong>Configuration → Models → Rendering → Dynamic UI</strong>
</p>

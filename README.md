## LBG POC

A clean, modern iOS app displaying users data from a dummy api. Built with SwiftUI, MVVM architecture, async/await and comprehensive unit tests.

## ScreenShots
<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-01-13 at 08 25 30" src="https://github.com/user-attachments/assets/a9f0f05d-6053-41eb-9148-961465d60169" />
<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-01-13 at 08 25 35" src="https://github.com/user-attachments/assets/04bac51d-fd4f-4bcc-818a-a97a1da69f66" />
<img width="1488" height="2266" alt="Simulator Screenshot - iPad mini (A17 Pro) - 2026-01-13 at 08 28 54" src="https://github.com/user-attachments/assets/b5c48ab4-d836-4370-a5c7-4a5c7d4c5c3a" />
<img width="1488" height="2266" alt="Simulator Screenshot - iPad mini (A17 Pro) - 2026-01-13 at 08 29 04" src="https://github.com/user-attachments/assets/c7522c25-d542-4bb6-8250-582dd4d8a3cb" />

 ## Feature
* Fetch Users data and display it as list
* Display Users details
* Error Handling: Loading/Empty/Error states 
* MVVM Architecture: ViewModel → Service
* Testing 90%+ coverage: Unit tests

 ## Key Patterns
 * Dependency Injection: Mockable services for tests.
 * LoadingState Enum:  .idle | .loading | .loaded | .error.
 * Async/Await: Modern concurrency throughout

 ## Project Structure 
```
KLMAssignmentApp/
├── Models/
│   ├── UserModel.swift      
├── Services/
│   ├── UserService.swift       
│   └── UserServiceProtocol.swift
├── ViewModels/
│   └── UserViewModel.swift     
├── Views/
│   ├── UserRowView.swift          
│   ├── UsersListView.swift      
│   └── UserDetailsView.swift        
├── NetworkManager/
│   └── ApiClientProtocol.swift
│   └── APIClient.swift          
└── Tests/
    ├── UnitTests/                 
    └── UITests/
```
 ## Prerequisites
 * Xcode 17.0+
 * iOS 17.0+
	
 ## Tech Stack
  * SwiftUI: Declarative UI with  @StateObject, .task.
  * Async/Await: Modern networking.
  * XCTest: Comprehensive unit.

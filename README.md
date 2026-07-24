cat << 'EOF' > README.md
# 🌤 WeatherApp — Native iOS Application

A native iOS weather application built with **UIKit** and **Swift**, demonstrating state-driven UI navigation, asynchronous networking, and device location permissions.

---

## 🚀 Key Features

- **State-Driven Architecture:** Dynamically transitions between states (Loading, Weather Display, and Error View) via a custom UINavigationController.
- **Location Services:** Fetches the user's current GPS coordinates using CoreLocation with proper permission flow handling.
- **Asynchronous Networking:** Performs REST API requests using modern Swift async/await concurrency.
- **Defensive UI Lifecycle Handling:** Built-in safeguards (isViewLoaded checks and safe optional unwrapping) to prevent crash scenarios during rapid state updates and property changes.

---

## 🛠 Tech Stack & Architecture

- **Language:** Swift 5
- **UI Framework:** UIKit, Storyboards, Auto Layout
- **Location & Async:** CoreLocation, Swift Concurrency (async/await)
- **Networking:** Alamofire / SwiftLocation
- **Dependency Management:** Swift Package Manager (SPM) / CocoaPods
- **Pattern:** MVC with State Manager Controller

---

## 🛡 Architectural Highlights & Quality Controls

During development, special attention was given to **UIKit Lifecycle safety**:
- Handled property observer edge cases where UI outlets (@IBOutlet) might be nil before viewDidLoad().
- Implemented isViewLoaded guards inside didSet observers for properties like message and actionButtonTitle to ensure thread and memory safety.

---

## 💻 How to Run

1. Clone this repository: `git clone [https://github.com/aleksandermazai/WeatherApp-iOS.git](https://github.com/aleksandermazai/WeatherApp-iOS.git)`
2. Open `WeatherApp.xcodeproj` in Xcode.
3. Select an iOS Simulator or a physical connected device.
4. Press `Cmd + R` to build and run.

---

## 👨‍💻 Author

**Alexander Mazai**  
- **Telegram:** [@wnghmu](https://t.me/wnghmu)  
- **GitHub:** [aleksandermazai](https://github.com/aleksandermazai)  
- **Email:** mazday747@gmail.com
EOF

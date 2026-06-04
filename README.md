# SOLID LifeTrack CLI 

**SOLID LifeTrack** is a flexible, extensible command-line utility built in Ruby for logging daily activities (Work, Study, Exercise, Meals). The system is architected from the ground up using **SOLID Design Principles** and combines the **Observer** and **Strategy** design patterns to create a completely decoupled event pipeline.

# Demo & Application Preview

Here is how the application looks in action, handling menu loops, runtime dispatches, and multi-stream output logging:

![Application Run Screen](run.png) 

## 🛠️ Architecture & Design Patterns

The core strength of this project lies in its strict compliance with **SOLID** principles:

* **Observer Pattern:** The `EventRouter` acts as the Subject, notifying all registered pluggable outputs (Observers) simultaneously whenever an event occurs without blocking the main pipeline.
* **Strategy Pattern:** Each output stream (`ConsoleHandler`, `FileHandler`, `HtmlHandler`) implements its own version of the processing algorithm via a unified abstract contract (`Handler`).

### SOLID Compliance Checklist
-   **S (Single Responsibility):** Every class has exactly one job. `Event` handles data, `EventRouter` handles routing, and handlers handle individual target I/O streams.
-   **O (Open/Closed):** You can add new outputs (e.g., Slack notifications, Database logging) by just creating a single new file. You **never** modify the existing router code.
-   **L (Liskov Substitution):** All handlers strictly inherit from `Handler` and are completely interchangeable within the router pipeline.
-   **I (Interface Segregation):** The `Handler` interface forces exactly one simple method (`call`), ensuring no class is burdened with unused contracts.
-   **D (Dependency Inversion):** `EventRouter` depends strictly on the abstract `Handler` interface, completely unaware of the concrete handler classes.

---

## 🏗️ System Components

The project consists of the following modular files:
1.  `handler.rb`: The abstract interface enforcing runtime method definitions (`NotImplementedError`).
2.  `event.rb`: Pure data model representing a singular user logged activity.
3.  `event_router.rb`: The core engine executing parallel event dispatches.
4.  `console_handler.rb`: Renders cleanly formatted real-time outputs onto the shell.
5.  `file_handler.rb`: Append-only stream manager piping entries directly into `lifetrack.log`.
6.  `html_handler.rb`: Dynamically regenerates a full responsive `dashboard.html` view upon every dispatched event.
7.  `lifetrack.rb`: Interactive CLI user interface handling loop inputs.

---

## 🚀 Getting Started & Running the App

### Prerequisites
Make sure you have Ruby installed on your local machine (Preferred version: `>= 3.0.0`, managed via `asdf`).

### Run the App
Clone the repository, navigate into the directory, and boot up the main application script:

```bash
ruby lifetrack.rb

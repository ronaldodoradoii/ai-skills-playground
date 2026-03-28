# Skill: Generate MVVM Template

## Purpose
Create boilerplate files and structures for the Model–View–ViewModel (MVVM) pattern in a SwiftUI app. The skill scaffolds a View, its ViewModel, and a Model (optional) with sensible defaults, wiring bindings and state according to SwiftUI best practices and Swift Concurrency.

## Inputs
- featureName (String, required): A concise, PascalCase name for the feature (e.g., `TodoList`, `Profile`, `Settings`). Used to name files and types.
- includeModel (Bool, optional, default: true): Whether to generate a simple Model type.
- modelShape (String, optional): A short description of the model’s properties (e.g., "id: UUID, title: String, isDone: Bool").
- asyncData (Bool, optional, default: false): If true, the ViewModel includes an async loading method and loading/error states.
- storage (String, optional, default: "memory"): Storage hint, e.g. `memory`, `swift-data`, or `file`.
- ViewModel delegate actions: An action name to be used when calling the delegate ( e.g. exitView)

## Output
- Source Files created:
  - <featureName>View.swift
  - <featureName>ViewModel.swift
  - <featureName>Model.swift (optional)
  - Mock<featureName>ViewModelDelegate.swift
  - <featureName>Coordinator.swift(optional)
- Source Files created:
  - <featureName>View.swift
  - <featureName>ViewModel.swift
  - <featureName>Model.swift (optional)
  - Mock<featureName>ViewModelDelegate.swift (optional)
  - <featureName>Coordinator.swift (optional)
  - Mock<featureName>CoordinatorDelegate.swift
- Test files created
  - <featureName>ViewModelTesting.swift
  - <featureName>CoordinatorTesting.swift
  
- Each file compiles independently and follows MVVM responsibilities:
  - View: declares UI and binds to `@StateObject` ViewModel
    - Ensure SwiftUI preview is included
  - ViewModel: `ObservableObject` holding `@Published` state and async actions
    - <featureName>ViewModelDelegate is only created when there is ViewModel delegate actions present
  - Model: value type or reference type depending on need
  - add necessary imports to avoid compile error
  - necessary SwifTesting unit tests by testing input and output for <featureName>ViewModelTesting and <featureName>CoordinatorTesting
- All non test files needs to be on a folder named <featureName>
- All unit test files should be added in the test target directory with folder name <featureName>Testing.   
- Create scaffolding only with less dummy codes unless specified with expected actions and behavoiur.

## Preconditions
- The target project uses SwiftUI and supports Swift Concurrency (iOS 15+ recommended).
- `featureName` must be a valid Swift identifier (no spaces or symbols).

## Error Cases
- invalidFeatureName: Provided name is empty or contains invalid characters.
- conflictingFiles: Files with the same names already exist.

## Examples
Input:
"""
featureName: TodoList
includeModel: true
modelShape: "id: UUID, title: String, isDone: Bool"
asyncData: true
storage: "memory"
"""

Output (high level):
- HappyView.swift
- HappyViewModel.swift
- HappyModel.swift
- HappyCoordinator.swift

### Example Implementation Sketches

#### Example <featureName>View.swift
```swift
struct HappyView: View {
    @StateObject private var viewModel: HappyViewModel
    
    init(viewModel: HappyViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Mood: \(viewModel.mood)")
                    .font(.largeTitle)
                    .bold()

                Text(viewModel.message)
                    .font(.title3)
                    .foregroundStyle(.secondary)

                Button(action: { viewModel.toggleMood() }) {
                    Label("Toggle Mood", systemImage: viewModel.isHappy ? "smiley" : "face.smiling")
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Happy")
        }
    }
}
```swift

#### Example <featureName>ViewModel.swift
```swift
import Combine

protocol HappyViewViewModelDelegate: AnyObject {
    func action()
}

@MainActor
final class HappyViewModel: ObservableObject {
    @Published private(set) var isHappy: Bool = true
    @Published private(set) var mood: String = "😊"
    @Published private(set) var message: String = "Feeling great!"

    func toggleMood() {
        isHappy.toggle()
        if isHappy {
            mood = "😊"
            message = "Feeling great!"
        } else {
            mood = "😐"
            message = "Could be better."
        }
    }
}
```swift

#### Example <featureName>Model.swift
import Foundation

```swift
struct HappyModel: Identifiable, Hashable {
    var id: UUID = UUID()
    var isHappy: Bool
    var note: String
}
```swift


```swift
import UIKit

protocol HappyCoordinatorDelegate: AnyObject {
}

class HappyCoordinator: ViewCoordinating {
    private weak var delegate: HappyCoordinatorDelegate?
    private var childCoordinators: [ViewCoordinating] = []
    private let navigationController: UINavigationController
    init(
        navigationController: UINavigationController,
        delegate: HappyCoordinatorDelegate? = nil,
        childCoordinators: [ViewCoordinating]
    ) {
        self.navigationController = navigationController
        self.delegate = delegate
    }
```swift

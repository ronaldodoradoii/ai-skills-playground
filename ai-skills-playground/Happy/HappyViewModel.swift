import Combine

protocol HappyViewModelDelegate: AnyObject {
    func action()
}

@MainActor
final class HappyViewModel: ObservableObject {
    @Published private(set) var isHappy: Bool = true
    @Published private(set) var mood: String = "😊"
    @Published private(set) var message: String = "Feeling great!"

    private weak var delegate: HappyViewModelDelegate?
    
    init(delegate: HappyViewModelDelegate? = nil) {
        self.delegate = delegate
    }
    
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

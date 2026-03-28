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
    
}


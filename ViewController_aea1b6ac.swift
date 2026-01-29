import UIKit

/// A view controller for the iOS app that manages a simple UI
/// with a label and a button for user interaction.
class ViewController: UIViewController {

    // MARK: - UI Elements
    
    private let titleLabel = UILabel()
    private let actionButton = UIButton(type: .system)
    
    // MARK: - Lifecycle Methods
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViewController()
        setupUI()
        layoutUI()
    }
    
    // MARK: - Private Methods
    
    private func setupViewController() {
        view.backgroundColor = .systemBackground
        title = "Sample View Controller"
    }
    
    private func setupUI() {
        // Title Label
        titleLabel.text = "Hello, iOS!"
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        titleLabel.textColor = .systemBlue
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Action Button
        actionButton.setTitle("Tap Me", for: .normal)
        actionButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        actionButton.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        
        // Add subviews
        view.addSubview(titleLabel)
        view.addSubview(actionButton)
    }
    
    private func layoutUI() {
        NSLayoutConstraint.activate([
            // Title label centered in the view
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50),
            
            // Button below the label
            actionButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            actionButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20)
        ])
    }
    
    // MARK: - Actions
    
    @objc private func buttonTapped() {
        print("Button was tapped!")
        
        // Simple feedback animation
        UIView.animate(
            withDuration: 0.3,
            animations: {
                self.titleLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
            },
            completion: { _ in
                UIView.animate(withDuration: 0.3) {
                    self.titleLabel.transform = .identity
                }
            }
        )
    }
}

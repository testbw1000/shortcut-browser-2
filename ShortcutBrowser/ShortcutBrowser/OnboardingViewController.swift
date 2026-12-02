import UIKit

final class OnboardingViewController: UIViewController, UITextFieldDelegate {

    var initialURL: URL?

    private let scrollView = UIScrollView()
    private let stack = UIStackView()
    private let urlField = UITextField()
    private let errorLabel = UILabel()

    override var prefersStatusBarHidden: Bool { return true }

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(red: 0.06, green: 0.07, blue: 0.10, alpha: 1)
        buildUI()

        if let initialURL = initialURL {
            urlField.text = initialURL.absoluteString
        }

        NotificationCenter.default.addObserver(self,
                                               selector: #selector(keyboardWillShow(_:)),
                                               name: UIResponder.keyboardWillShowNotification,
                                               object: nil)
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(keyboardWillHide(_:)),
                                               name: UIResponder.keyboardWillHideNotification,
                                               object: nil)
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    private func buildUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        NSLayoutConstraint.activate([
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 14
        stack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            stack.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 36),
            stack.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -24)
        ])

        let logo = UIView()
        logo.translatesAutoresizingMaskIntoConstraints = false
        logo.backgroundColor = UIColor(red: 0.10, green: 0.45, blue: 0.95, alpha: 1)
        logo.layer.cornerRadius = 13
        let logoLabel = UILabel()
        logoLabel.translatesAutoresizingMaskIntoConstraints = false
        logoLabel.text = "S"
        logoLabel.textColor = .white
        logoLabel.font = .boldSystemFont(ofSize: 30)
        logoLabel.textAlignment = .center
        logo.addSubview(logoLabel)
        NSLayoutConstraint.activate([
            logo.widthAnchor.constraint(equalToConstant: 62),
            logo.heightAnchor.constraint(equalToConstant: 62),
            logoLabel.centerXAnchor.constraint(equalTo: logo.centerXAnchor),
            logoLabel.centerYAnchor.constraint(equalTo: logo.centerYAnchor)
        ])
        stack.addArrangedSubview(logo)

        let title = UILabel()
        title.text = "Shortcut Browser"
        title.textColor = .white
        title.font = .boldSystemFont(ofSize: 28)
        title.textAlignment = .center
        stack.addArrangedSubview(title)

        let subtitle = UILabel()
        subtitle.text = "Turn any website into an app."
        subtitle.textColor = UIColor.white.withAlphaComponent(0.60)
        subtitle.font = .systemFont(ofSize: 15)
        subtitle.textAlignment = .center
        stack.addArrangedSubview(subtitle)

        urlField.placeholder = "youtube.com/shorts"
        urlField.autocapitalizationType = .none
        urlField.autocorrectionType = .no
        urlField.spellCheckingType = .no
        urlField.keyboardType = .URL
        urlField.returnKeyType = .go
        urlField.borderStyle = .roundedRect
        urlField.backgroundColor = UIColor.white.withAlphaComponent(0.08)
        urlField.textColor = .white
        urlField.font = .systemFont(ofSize: 16)
        urlField.delegate = self
        urlField.translatesAutoresizingMaskIntoConstraints = false
        stack.addArrangedSubview(urlField)
        NSLayoutConstraint.activate([
            urlField.widthAnchor.constraint(equalTo: stack.widthAnchor, constant: -8),
            urlField.heightAnchor.constraint(equalToConstant: 44)
        ])

        errorLabel.textColor = UIColor(red: 1.0, green: 0.45, blue: 0.40, alpha: 1)
        errorLabel.font = .systemFont(ofSize: 13)
        errorLabel.textAlignment = .center
        errorLabel.numberOfLines = 0
        errorLabel.isHidden = true
        stack.addArrangedSubview(errorLabel)

        let button = UIButton(type: .system)
        button.setTitle("Create Shortcut", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 17)
        button.backgroundColor = UIColor(red: 0.10, green: 0.45, blue: 0.95, alpha: 1)
        button.tintColor = .white
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(createShortcut), for: .touchUpInside)
        stack.addArrangedSubview(button)
        NSLayoutConstraint.activate([
            button.widthAnchor.constraint(equalTo: stack.widthAnchor, constant: -8),
            button.heightAnchor.constraint(equalToConstant: 46)
        ])

        let hint = UILabel()
        hint.text = "Shake your device anytime to change the website."
        hint.textColor = UIColor.white.withAlphaComponent(0.45)
        hint.font = .systemFont(ofSize: 13)
        hint.textAlignment = .center
        hint.numberOfLines = 0
        stack.addArrangedSubview(hint)

        let footer = UILabel()
        footer.text = "iPhone SE / 5s layout  •  iOS 15+"
        footer.textColor = UIColor.white.withAlphaComponent(0.28)
        footer.font = .systemFont(ofSize: 11)
        footer.textAlignment = .center
        stack.addArrangedSubview(footer)
    }

    @objc private func createShortcut() {
        var text = urlField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        if text.isEmpty {
            showError("Enter a website address first.")
            return
        }
        if !text.contains("://") {
            text = "https://" + text
        }
        guard let url = URL(string: text), url.host != nil else {
            showError("That address doesn't look right.")
            return
        }

        Storage.homeURL = url
        Storage.lastURL = url

        let web = WebViewController(homeURL: url)
        guard let window = view.window else { return }
        UIView.transition(with: window,
                          duration: 0.35,
                          options: .transitionCrossDissolve,
                          animations: { window.rootViewController = web })
    }

    private func showError(_ message: String) {
        errorLabel.text = message
        errorLabel.isHidden = false
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        createShortcut()
        return true
    }

    @objc private func keyboardWillShow(_ note: Notification) {
        guard let frame = note.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        scrollView.contentInset.bottom = frame.height
        scrollView.verticalScrollIndicatorInsets.bottom = frame.height
    }

    @objc private func keyboardWillHide(_ note: Notification) {
        scrollView.contentInset.bottom = 0
        scrollView.verticalScrollIndicatorInsets.bottom = 0
    }
}

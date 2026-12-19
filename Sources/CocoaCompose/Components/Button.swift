import Cocoa

public class Button: NSButton {
    public enum Style {
        case rounded
        case glass
    }

    public var onClick: (() -> Void)?
    
    public init(title: String? = nil, attributedTitle: NSAttributedString? = nil, image: NSImage? = nil, symbolConfiguration: NSImage.SymbolConfiguration? = nil, controlSize: NSControl.ControlSize = .regular, style: Style = .rounded, keyEquivalent: String = "", onClick: (() -> Void)? = nil) {
        self.onClick = onClick

        super.init(frame: .zero)

        if let attributedTitle {
            self.attributedTitle = attributedTitle
        } else {
            self.title = title ?? ""
        }

        switch style {
        case .rounded:
            self.bezelStyle = .rounded
        case .glass:
            if #available(macOS 26.0, *) {
                self.bezelStyle = .glass
                self.borderShape = .capsule
            } else {
                self.bezelStyle = .rounded
            }
        }
        self.font = .systemFont(ofSize: NSFont.systemFontSize(for: controlSize))
        self.controlSize = controlSize
        self.image = image
        self.symbolConfiguration = symbolConfiguration
        self.imagePosition = .imageLeading
        self.keyEquivalent = keyEquivalent
        self.target = self
        self.action = #selector(buttonAction)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Actions
    
    @objc func buttonAction() {
        onClick?()
    }
}

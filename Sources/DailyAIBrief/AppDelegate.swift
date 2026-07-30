import AppKit
import Combine
import SwiftUI

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    private let model = BriefModel()
    private let popover = NSPopover()
    private var statusItem: NSStatusItem?
    private var modelChange: AnyCancellable?

    func applicationDidFinishLaunching(_ notification: Notification) {
        let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        item.isVisible = true
        statusItem = item

        if let button = item.button {
            button.target = self
            button.action = #selector(togglePopover)
            button.imagePosition = .imageOnly
            button.image = NSImage(
                systemSymbolName: "newspaper.fill",
                accessibilityDescription: "Daily AI Brief"
            )
        }

        popover.behavior = .transient
        popover.animates = true
        popover.contentSize = NSSize(width: 390, height: 560)
        popover.contentViewController = NSHostingController(rootView: BriefView(model: model))

        modelChange = model.objectWillChange.sink { [weak self] _ in
            DispatchQueue.main.async { self?.updateStatusItem() }
        }
        updateStatusItem()
        model.start()
    }

    @objc private func togglePopover() {
        guard let button = statusItem?.button else { return }
        if popover.isShown {
            popover.performClose(nil)
        } else {
            popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
            popover.contentViewController?.view.window?.makeKey()
        }
    }

    private func updateStatusItem() {
        guard let button = statusItem?.button else { return }
        button.toolTip = model.brief.map {
            "Daily AI Brief · \($0.topPick.title)"
        } ?? (model.errorMessage ?? "Loading Daily AI Brief")
        button.setAccessibilityLabel(button.toolTip ?? "Daily AI Brief")
    }
}

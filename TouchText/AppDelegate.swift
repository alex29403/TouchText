//
//  AppDelegate.swift
//  TouchText
//
//  Created by Alex on 28.03.26.
//

import Cocoa
import SwiftUI
import Combine

class AppDelegate: NSObject, NSApplicationDelegate {
    var windowController: MyWindowController?
    var model = TouchBarTextModel()

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApplication.shared.isAutomaticCustomizeTouchBarMenuItemEnabled = true

        windowController = MyWindowController(model: model)
        windowController?.showWindow(self)
    }
    
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}

class MyWindowController: NSWindowController, NSTouchBarDelegate {
    
    var textItem: NSCustomTouchBarItem?
    var model: TouchBarTextModel
    private var cancellable: AnyCancellable?
    private var colorCancellable: AnyCancellable?
    private var fontCancellable: AnyCancellable?

    init(model: TouchBarTextModel) {
        self.model = model
        let contentView = ContentView(model: model)
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 600, height: 400),
            styleMask: [.titled, .closable],
            backing: .buffered,
            defer: false
        )
        
        window.titlebarAppearsTransparent = true
        window.center()
        window.title = "TouchText"
        window.contentView = NSHostingView(rootView: contentView)
        
        super.init(window: window)
        
        self.touchBar = makeTouchBar()
        
        cancellable = model.$text.sink { [weak self] newText in
            if let label = self?.textItem?.view as? NSTextField {
                label.stringValue = newText
            }
        }
        colorCancellable = model.$color.sink { [weak self] newColor in
            if let label = self?.textItem?.view as? NSTextField {
                label.textColor = NSColor(newColor)
            }
        }
        fontCancellable = model.$bold.sink { [weak self] newBold in
            if let label = self?.textItem?.view as? NSTextField {
                label.font = NSFont.systemFont(ofSize: 16, weight: model.bold ? NSFont.Weight.regular : NSFont.Weight.bold)
            }
        }

    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func makeTouchBar() -> NSTouchBar? {
        let touchBar = NSTouchBar()
        touchBar.delegate = self
        touchBar.customizationIdentifier = .init("de.alexin.TouchTextBar")
        touchBar.defaultItemIdentifiers = [.init("TextLabelItem")]
        touchBar.customizationAllowedItemIdentifiers = [.init("TextLabelItem")]
        return touchBar
    }

    func touchBar(_ touchBar: NSTouchBar, makeItemForIdentifier identifier: NSTouchBarItem.Identifier) -> NSTouchBarItem? {
        if identifier.rawValue == "TextLabelItem" {
            let item = NSCustomTouchBarItem(identifier: identifier)
            item.customizationLabel = "Your text"

            let label = NSTextField(labelWithString: model.text)
            label.textColor = NSColor.white
            label.font = NSFont.systemFont(ofSize: 16, weight: .regular)
            label.alignment = .center
            item.view = label

            textItem = item
            return item
        }
        return nil
    }
}

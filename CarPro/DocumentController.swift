//
//  DocumentController.swift
//  Cartools
//
//  Created by Xudong Xu on 1/13/21.
//

import Cocoa
import UniformTypeIdentifiers

class DocumentController: NSDocumentController {
    private static let supportedContentTypes = ["car", "app", "framework", "bundle", "plugin"].compactMap {
        UTType(filenameExtension: $0)
    }
    
    override func newDocument(_ sender: Any?) {
        // the app doesn't support creating new documents
    }
    
    override func saveAllDocuments(_ sender: Any?) {
        // the app doesn't support saving documents
    }
    
    override func openDocument(_ sender: Any?) {
        super.openDocument(sender)
    }
        
    private func makeAccessoryView() -> NSView? {
        nil
    }

    override func runModalOpenPanel(_ openPanel: NSOpenPanel, forTypes types: [String]?) -> Int {
        openPanel.allowedContentTypes = Self.supportedContentTypes
        openPanel.treatsFilePackagesAsDirectories = true
        openPanel.accessoryView = makeAccessoryView()
        return openPanel.runModal().rawValue
    }
}

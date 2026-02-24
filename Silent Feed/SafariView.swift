//
//  SafariView.swift
//
//  Silent Feed
//
//  Created by AI Assistant on 2026/02/24.
//

import SwiftUI
import SafariServices

struct SafariView: UIViewControllerRepresentable {
    let url: URL
    var entersReaderIfAvailable: Bool = false
    var barTintColor: UIColor? = nil
    var controlTintColor: UIColor? = nil

    func makeUIViewController(context: Context) -> SFSafariViewController {
        let config = SFSafariViewController.Configuration()
        config.entersReaderIfAvailable = entersReaderIfAvailable

        let vc = SFSafariViewController(url: url, configuration: config)
        if let barTintColor { vc.preferredBarTintColor = barTintColor }
        if let controlTintColor { vc.preferredControlTintColor = controlTintColor }
        vc.dismissButtonStyle = .close
        return vc
    }

    func updateUIViewController(_ uiViewController: SFSafariViewController, context: Context) {
        // No dynamic updates needed for now.
    }
}

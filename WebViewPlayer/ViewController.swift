//
//  ViewController.swift
//  WebViewPlayer
//
//  Created by Olaf Timme on 16/10/2025.
//

import UIKit
import WebKit

class ViewController: UIViewController {

    private var webView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Configure WebView
        let webConfiguration = WKWebViewConfiguration()
        webConfiguration.allowsInlineMediaPlayback = true
        webConfiguration.mediaTypesRequiringUserActionForPlayback = []

        webView = WKWebView(frame: .zero, configuration: webConfiguration)
        webView.translatesAutoresizingMaskIntoConstraints = false

        // Add WebView to the view hierarchy
        view.addSubview(webView)

        // Setup constraints
        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.topAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        // Create HTML content that loads the Blue Billywig JavaScript
        let htmlString = """
        <!DOCTYPE html>
        <html>
        <head>
            <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
            <style>
                body {
                    margin: 0;
                    padding: 0;
                    background-color: #000;
                }
            </style>
        </head>
        <body>
            <script src="https://jumbo.bbvms.com/p/default/c/5994859.js?autoPlay=true"></script>
        </body>
        </html>
        """

        webView.loadHTMLString(htmlString, baseURL: URL(string: "https://jumbo.bbvms.com"))
    }


}


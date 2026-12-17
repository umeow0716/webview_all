// Copyright 2013 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

#if os(macOS)
  import AppKit
  import UniformTypeIdentifiers
  import WebKit

  enum MacFileUpload {
    // WKOpenPanelParameters omits accept. Keep the clicked input in a private
    // world in each frame, including hidden inputs activated via click().
    static let world = WKContentWorld.world(name: "webview_all.fileUpload")
    static let script = WKUserScript(
      source: """
        (() => {
          let last;
          window.addEventListener('click', event => {
            const input = event.composedPath()[0];
            if (input instanceof HTMLInputElement && input.type === 'file') {
              last = { input, event, time: performance.now() };
            }
          }, true);
          window.takeFileAccept = () => {
            const click = last;
            last = null;
            const input = click && !click.event.defaultPrevented && performance.now() - click.time < 2000
              ? click.input : document.activeElement;
            return input instanceof HTMLInputElement && input.type === 'file' ? input.accept : '';
          };
        })();
        """, injectionTime: .atDocumentStart, forMainFrameOnly: false, in: world)

    static func install(in controller: WKUserContentController) {
      if !controller.userScripts.contains(where: { $0.source == script.source }) {
        controller.addUserScript(script)
      }
    }

    static func contentTypes(_ accept: String) -> [UTType] {
      var types: [UTType] = []
      for token in accept.split(separator: ",") {
        let value = token.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let type: UTType?
        switch value {
        case "*/*": return []
        case "image/*": type = .image
        case "video/*": type = .movie
        case "audio/*": type = .audio
        default:
          if value.hasPrefix("."), value.count > 1, !value.contains("/") {
            type = UTType(filenameExtension: String(value.dropFirst()))
          } else if value.contains("/"), !value.contains("*") {
            type = UTType(mimeType: value)
          } else {
            continue
          }
        }
        if let type, !types.contains(type) { types.append(type) }
      }
      return types
    }
  }
#endif

import Foundation
import Network

@MainActor
class RokuDiscovery: ObservableObject {
    private var browser: NWBrowser?
    @Published var devices: [RokuDevice] = []

    func discover() {
        let browser = NWBrowser(for: .bonjour(type: "_roku._tcp", domain: "local"), using: .tcp)

        browser.browseResultsChangedHandler = { [weak self] results, _ in
            var found: [RokuDevice] = []

            for result in results {
                if case let NWEndpoint.service(name, _, _, _) = result.endpoint {
                    if let host = result.endpoint.hostname {
                        found.append(RokuDevice(name: name, host: host))
                    }
                }
            }

            Task { @MainActor in
                self?.devices = found
            }
        }
        self.browser = browser
        browser.start(queue: .main)
    }
}

extension NWEndpoint {
    var hostname: String? {
        switch self {
        case .hostPort(let host, _):
            return host.debugDescription.replacingOccurrences(of: "\"", with: "")
        default: return nil
        }
    }
}

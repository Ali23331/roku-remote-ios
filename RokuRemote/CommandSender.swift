import Foundation

class CommandSender {
    static func send(to host: String, command: String) {
        let urlString = "http://\(host):8060/keypress/\(command)"
        print("🎮 Sending command to: \(urlString)")
        
        guard let url = URL(string: urlString) else {
            print("❌ Invalid URL: \(urlString)")
            return
        }

        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.timeoutInterval = 5.0

        URLSession.shared.dataTask(with: req) { data, response, error in
            if let error = error {
                print("❌ Error sending command '\(command)': \(error.localizedDescription)")
                return
            }
            
            if let httpResponse = response as? HTTPURLResponse {
                print("✅ Command '\(command)' - Status: \(httpResponse.statusCode)")
            }
        }.resume()
    }
}

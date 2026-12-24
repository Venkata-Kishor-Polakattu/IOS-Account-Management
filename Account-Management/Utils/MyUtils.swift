import Foundation
import UIKit

class MyUtils{
    public static func makeTimeStampNumericID() -> Int64{
        let millis = Int64(Date().timeIntervalSince1970 * 100)
        let suffix  = Int64.random(in: 100...999)
        return millis * 1000 + suffix
    }
    
    public static func showAlert(message: String, type: NotificationType) -> UIAlertController {

        let alert = UIAlertController(
            title: nil,
            message: nil,
            preferredStyle: .alert
        )

        let color: UIColor

        switch type {
        case .success:
            color = .systemGreen
        case .error:
            color = .systemRed
        case .warning:
            color = .systemOrange
        case .info:
            color = .systemBlue
        }

        let attributedTitle = NSAttributedString(
            string: type == .success ? "Success" :
                   type == .error ? "Error" :
                   type == .warning ? "Warning" : "Information",
            attributes: [
                .foregroundColor: color,
                .font: UIFont.boldSystemFont(ofSize: 18)
            ]
        )

        let attributedMessage = NSAttributedString(
            string: message,
            attributes: [
                .foregroundColor: UIColor.label,
                .font: UIFont.systemFont(ofSize: 14)
            ]
        )

        alert.setValue(attributedTitle, forKey: "attributedTitle")
        alert.setValue(attributedMessage, forKey: "attributedMessage")

        alert.addAction(UIAlertAction(title: "OK", style: .default))

        //present(alert, animated: true)
        return alert
    }
}

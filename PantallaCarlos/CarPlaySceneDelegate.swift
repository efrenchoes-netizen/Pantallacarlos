import CarPlay
import UIKit
// Clean-room CarPlay scene: list template to pick a destination.
// The actual video window requires Apple-granted CarPlay Video entitlement;
// without it this scene will not be offered by iOS in the car.
final class CarPlaySceneDelegate: UIResponder, CPTemplateApplicationSceneDelegate {
    var interfaceController: CPInterfaceController?
    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
        didConnect interfaceController: CPInterfaceController) {
        self.interfaceController = interfaceController
        let items = [("YouTube","https://www.youtube.com"),
                     ("Twitch","https://www.twitch.tv"),
                     ("Web","https://www.google.com")].map { title, url in
            let item = CPListItem(text: title, detailText: url)
            item.handler = { _, completion in
                // TODO after entitlement approval: present CPVideoTemplate / video window with WKWebView content.
                completion()
            }
            return item
        }
        let template = CPListTemplate(title: "PantallaCarlos",
            sections: [CPListSection(items: items)])
        interfaceController.setRootTemplate(template, animated: true, completion: nil)
    }
    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
        didDisconnectInterfaceController interfaceController: CPInterfaceController) {
        self.interfaceController = nil
    }
}

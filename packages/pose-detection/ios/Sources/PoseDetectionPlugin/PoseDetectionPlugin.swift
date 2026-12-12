import Foundation
import Capacitor

/**
 * Please read the Capacitor iOS Plugin Development Guide
 * here: https://capacitorjs.com/docs/plugins/ios
 */
@objc(PoseDetectionPlugin)
public class PoseDetectionPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "PoseDetectionPlugin"
    public let jsName = "PoseDetection"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "processImage", returnType: CAPPluginReturnPromise)
    ]
    public let tag = "PoseDetection"

    private var implementation: PoseDetection?

    override public func load() {
        implementation = PoseDetection(plugin: self)
    }

    @objc func processImage(_ call: CAPPluginCall) {
        do {
            let options = try ProcessImageOptions(call)

            implementation?.processImage(options, completion: { result, error in
                if let error = error {
                    self.rejectCall(call, error)
                } else {
                    self.resolveCall(call, result)
                }
            })
        } catch {
            self.rejectCall(call, error)
        }
    }

    private func rejectCall(_ call: CAPPluginCall, _ error: Error) {
        CAPLog.print("[", self.tag, "] ", error)
        call.reject(error.localizedDescription)
    }

    private func resolveCall(_ call: CAPPluginCall, _ result: Result?) {
        if let result = result?.toJSObject() as? JSObject {
            call.resolve(result)
        } else {
            call.resolve()
        }
    }
}

/**
 * Copyright (c) 2023 Robin Genz
 */
import Foundation
import Capacitor
import AVFoundation
import MLKitBarcodeScanning

/**
 * Please read the Capacitor iOS Plugin Development Guide
 * here: https://capacitorjs.com/docs/plugins/ios
 */
@objc(BarcodeScannerPlugin)
public class BarcodeScannerPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "BarcodeScannerPlugin"
    public let jsName = "BarcodeScanner"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "startScan", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "stopScan", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "readBarcodesFromImage", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "scan", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isAvailable", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isSupported", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "enableTorch", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "disableTorch", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "toggleTorch", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isTorchEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isTorchAvailable", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setZoomRatio", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getZoomRatio", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMinZoomRatio", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMaxZoomRatio", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "openSettings", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isGoogleBarcodeScannerModuleAvailable", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "installGoogleBarcodeScannerModule", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "checkPermissions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "requestPermissions", returnType: CAPPluginReturnPromise)
    ]
    public let tag = "BarcodeScanner"
    public let errorPathMissing = "path must be provided."
    public let errorFileNotExist = "File does not exist."
    public let errorInvalidImage = "The file is no valid image."
    public let errorNoCaptureDeviceAvailable = "No capture device available."
    public let errorNoActiveScanSession = "There is no active scan session."
    public let errorCannotAddCaptureInput = "Cannot add input to capture session."
    public let errorCannotAddCaptureOutput = "Cannot add output to capture session."
    public let errorScanCanceled = "scan canceled."
    public let errorZoomRatioMissing = "zoomRatio must be provided."
    public let errorPermissionDenied = "User denied access to camera."
    public let errorOpenSettingsFailed = "Cannot open settings."
    public let barcodeScannedEvent = "barcodeScanned"
    public let barcodesScannedEvent = "barcodesScanned"

    private var implementation: BarcodeScanner?

    override public func load() {
        implementation = BarcodeScanner(plugin: self)
    }

    @objc func startScan(_ call: CAPPluginCall) {
        let formatsOption = call.getArray("formats") as? [String]
        let formats = BarcodeScannerHelper.convertStringsToBarcodeScannerFormats(formatsOption ?? [])
        let lensFacingOption = call.getString("lensFacing", "BACK")
        let lensFacing = lensFacingOption == "FRONT" ? AVCaptureDevice.Position.front : AVCaptureDevice.Position.back
        let resolutionOption = call.getInt("resolution", 1)
        let resolution = BarcodeScannerHelper.convertIntToCapturePreset(resolutionOption)
        let enableMultitaskingCameraAccess = call.getBool("enableMultitaskingCameraAccess") ?? false

        let settings = ScanSettings()
        settings.showUIElements = false
        settings.formats = formats
        settings.lensFacing = lensFacing
        settings.resolution = resolution
        settings.enableMultitaskingCameraAccess = enableMultitaskingCameraAccess

        guard implementation?.isCameraAvailable(lensFacing: lensFacing) == true else {
            rejectCallAsUnavailable(call)
            return
        }

        self.implementation?.requestCameraPermissionIfNotDetermined(completion: { error in
            if let error = error {
                call.reject(error.localizedDescription)
                return
            }
            self.implementation?.startScan(settings: settings, completion: { errorMessage in
                if let errorMessage = errorMessage {
                    call.reject(errorMessage)
                    return
                }
                call.resolve()
            })
        })
    }

    @objc func stopScan(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        implementation?.stopScan()
        call.resolve()
    }

    @objc func readBarcodesFromImage(_ call: CAPPluginCall) {
        let formatsOption = call.getArray("formats") as? [String]
        let formats = BarcodeScannerHelper.convertStringsToBarcodeScannerFormats(formatsOption ?? [])
        guard let path = call.getString("path") else {
            call.reject(errorPathMissing)
            return
        }
        guard let url = implementation?.getFileUrlByPath(path) else {
            call.reject(errorFileNotExist)
            return
        }

        let settings = ScanSettings()
        settings.formats = formats

        implementation?.readBarcodesFromImage(imageUrl: url, settings: settings, completion: { barcodes, errorMessage in
            if let errorMessage = errorMessage {
                call.reject(errorMessage)
                return
            }
            var barcodeResults = JSArray()
            for barcode in barcodes ?? [] {
                barcodeResults.append(BarcodeScannerHelper.createBarcodeResultForBarcode(barcode, imageSize: nil, videoOrientation: nil))
            }
            call.resolve([
                "barcodes": barcodeResults
            ])
        })
    }

    @objc func scan(_ call: CAPPluginCall) {
        let formatsOption = call.getArray("formats") as? [String]
        let formats = BarcodeScannerHelper.convertStringsToBarcodeScannerFormats(formatsOption ?? [])
        let lensFacingOption = call.getString("lensFacing", "BACK")
        let lensFacing = lensFacingOption == "FRONT" ? AVCaptureDevice.Position.front : AVCaptureDevice.Position.back
        let enableMultitaskingCameraAccess = call.getBool("enableMultitaskingCameraAccess") ?? false

        let settings = ScanSettings()
        settings.showUIElements = true
        settings.formats = formats
        settings.lensFacing = lensFacing
        settings.enableMultitaskingCameraAccess = enableMultitaskingCameraAccess

        guard implementation?.isCameraAvailable(lensFacing: lensFacing) == true else {
            rejectCallAsUnavailable(call)
            return
        }

        self.implementation?.requestCameraPermissionIfNotDetermined(completion: { error in
            if let error = error {
                call.reject(error.localizedDescription)
                return
            }
            self.implementation?.scan(settings: settings, completion: { barcodes, videoOrientation, errorMessage in
                if let errorMessage = errorMessage {
                    call.reject(errorMessage)
                    return
                }
                var barcodeResults = JSArray()
                for barcode in barcodes ?? [] {
                    barcodeResults.append(BarcodeScannerHelper.createBarcodeResultForBarcode(barcode, imageSize: nil, videoOrientation: videoOrientation))
                }
                call.resolve([
                    "barcodes": barcodeResults
                ])
            })
        })
    }

    @objc func isAvailable(_ call: CAPPluginCall) {
        call.resolve([
            "isAvailable": implementation?.isAvailable() ?? false
        ])
    }

    @objc func isSupported(_ call: CAPPluginCall) {
        call.resolve([
            "supported": implementation?.isSupported() ?? false
        ])
    }

    @objc func enableTorch(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        guard implementation?.isCameraActive() == true else {
            call.reject(errorNoActiveScanSession)
            return
        }
        guard implementation?.isTorchAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        implementation?.enableTorch()
        call.resolve()
    }

    @objc func disableTorch(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        if implementation?.isCameraActive() == true && implementation?.isTorchAvailable() != true {
            rejectCallAsUnavailable(call)
            return
        }
        implementation?.disableTorch()
        call.resolve()
    }

    @objc func toggleTorch(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        guard implementation?.isCameraActive() == true else {
            call.reject(errorNoActiveScanSession)
            return
        }
        guard implementation?.isTorchAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        implementation?.toggleTorch()
        call.resolve()
    }

    @objc func isTorchEnabled(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        if implementation?.isCameraActive() == true && implementation?.isTorchAvailable() != true {
            rejectCallAsUnavailable(call)
            return
        }
        call.resolve([
            "enabled": implementation?.isTorchEnabled() ?? false
        ])
    }

    @objc func isTorchAvailable(_ call: CAPPluginCall) {
        call.resolve([
            "available": implementation?.isTorchAvailable() ?? false
        ])
    }

    @objc func setZoomRatio(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        guard let zoomRatio = call.getFloat("zoomRatio") else {
            call.reject(errorZoomRatioMissing)
            return
        }
        guard implementation?.isCameraActive() == true else {
            call.reject(errorNoActiveScanSession)
            return
        }

        let options = SetZoomRatioOptions(zoomRatio: zoomRatio)

        do {
            try implementation?.setZoomRatio(options)
            call.resolve()
        } catch {
            CAPLog.print("[", self.tag, "] ", error)
            call.reject(error.localizedDescription)
        }
    }

    @objc func getZoomRatio(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        guard let result = implementation?.getZoomRatio() else {
            call.reject(errorNoActiveScanSession)
            return
        }
        if let result = result.toJSObject() as? JSObject {
            call.resolve(result)
        }
    }

    @objc func getMinZoomRatio(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        guard let result = implementation?.getMinZoomRatio() else {
            call.reject(errorNoActiveScanSession)
            return
        }
        if let result = result.toJSObject() as? JSObject {
            call.resolve(result)
        }
    }

    @objc func getMaxZoomRatio(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        guard let result = implementation?.getMaxZoomRatio() else {
            call.reject(errorNoActiveScanSession)
            return
        }
        if let result = result.toJSObject() as? JSObject {
            call.resolve(result)
        }
    }

    @objc func openSettings(_ call: CAPPluginCall) {
        implementation?.openSettings(completion: { error in
            if let error = error {
                call.reject(error.localizedDescription)
                return
            }
            call.resolve()
        })
    }

    @objc func isGoogleBarcodeScannerModuleAvailable(_ call: CAPPluginCall) {
        rejectCallAsUnimplemented(call)
    }

    @objc func installGoogleBarcodeScannerModule(_ call: CAPPluginCall) {
        rejectCallAsUnimplemented(call)
    }

    @objc override public func checkPermissions(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        call.resolve([
            "camera": AVCaptureDevice.authorizationStatus(for: .video).authorizationState
        ])
    }

    @objc override public func requestPermissions(_ call: CAPPluginCall) {
        guard implementation?.isCameraAvailable() == true else {
            rejectCallAsUnavailable(call)
            return
        }
        AVCaptureDevice.requestAccess(for: .video) { _ in
            self.checkPermissions(call)
        }
    }

    private func rejectCallAsUnavailable(_ call: CAPPluginCall) {
        call.unavailable("This method is not available on this device.")
    }

    private func rejectCallAsUnimplemented(_ call: CAPPluginCall) {
        call.unimplemented("This method is not implemented on this platform.")
    }

    func notifyBarcodeScannedListener(barcode: Barcode, imageSize: CGSize, videoOrientation: AVCaptureVideoOrientation?) {
        var result = JSObject()
        result["barcode"] = BarcodeScannerHelper.createBarcodeResultForBarcode(barcode, imageSize: imageSize, videoOrientation: videoOrientation)
        notifyListeners(barcodeScannedEvent, data: result)
    }

    func notifyBarcodesScannedListener(barcodes: [Barcode], imageSize: CGSize, videoOrientation: AVCaptureVideoOrientation?) {
        var barcodesResult = JSArray()
        for barcode in barcodes {
            barcodesResult.append(BarcodeScannerHelper.createBarcodeResultForBarcode(barcode, imageSize: imageSize, videoOrientation: videoOrientation))
        }
        var result = JSObject()
        result["barcodes"] = barcodesResult
        notifyListeners(barcodesScannedEvent, data: result)
    }
}

extension AVAuthorizationStatus {
    var authorizationState: String {
        switch self {
        case .denied, .restricted:
            return "denied"
        case .authorized:
            return "granted"
        case .notDetermined:
            fallthrough
        @unknown default:
            return "prompt"
        }
    }
}

struct RuntimeError: Error, LocalizedError {
    let errorDescription: String?

    init(_ description: String) {
        errorDescription = description
    }
}

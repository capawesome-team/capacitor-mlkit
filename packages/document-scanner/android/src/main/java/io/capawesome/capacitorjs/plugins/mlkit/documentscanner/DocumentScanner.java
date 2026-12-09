package io.capawesome.capacitorjs.plugins.mlkit.documentscanner;

import android.content.Intent;
import androidx.activity.result.IntentSenderRequest;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import com.getcapacitor.PluginCall;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.ApiException;
import com.google.android.gms.common.api.UnsupportedApiCallException;
import com.google.android.gms.common.moduleinstall.InstallStatusListener;
import com.google.android.gms.common.moduleinstall.ModuleInstall;
import com.google.android.gms.common.moduleinstall.ModuleInstallClient;
import com.google.android.gms.common.moduleinstall.ModuleInstallRequest;
import com.google.android.gms.common.moduleinstall.ModuleInstallStatusUpdate;
import com.google.mlkit.common.MlKitException;
import com.google.mlkit.vision.documentscanner.GmsDocumentScanner;
import com.google.mlkit.vision.documentscanner.GmsDocumentScannerOptions;
import com.google.mlkit.vision.documentscanner.GmsDocumentScanning;
import io.capawesome.capacitorjs.plugins.mlkit.documentscanner.classes.CustomExceptions;

public class DocumentScanner {

    private DocumentScannerPlugin plugin;
    private InstallStatusListener moduleInstallProgressListener;

    public DocumentScanner(DocumentScannerPlugin plugin) {
        this.plugin = plugin;
    }

    public void startScan(PluginCall call, StartScanResultCallback callback) {
        boolean galleryImportAllowed = call.getBoolean("galleryImportAllowed", false);
        int pageLimit = call.getInt("pageLimit", 10);
        String resultFormatsOption = call.getString("resultFormats", "JPEG_PDF");
        String scannerModeOption = call.getString("scannerMode", "FULL");

        int gmsScannerMode;
        switch (scannerModeOption.toUpperCase()) {
            case "BASE":
                gmsScannerMode = GmsDocumentScannerOptions.SCANNER_MODE_BASE;
                break;
            case "BASE_WITH_FILTER":
                gmsScannerMode = GmsDocumentScannerOptions.SCANNER_MODE_BASE_WITH_FILTER;
                break;
            case "FULL":
            default:
                gmsScannerMode = GmsDocumentScannerOptions.SCANNER_MODE_FULL;
                break;
        }

        GmsDocumentScannerOptions.Builder optionsBuilder = new GmsDocumentScannerOptions.Builder()
            .setGalleryImportAllowed(galleryImportAllowed)
            .setPageLimit(pageLimit)
            .setScannerMode(gmsScannerMode);

        switch (resultFormatsOption.toUpperCase()) {
            case "JPEG":
                optionsBuilder.setResultFormats(GmsDocumentScannerOptions.RESULT_FORMAT_JPEG);
                break;
            case "PDF":
                optionsBuilder.setResultFormats(GmsDocumentScannerOptions.RESULT_FORMAT_PDF);
                break;
            case "JPEG_PDF":
            default:
                optionsBuilder.setResultFormats(GmsDocumentScannerOptions.RESULT_FORMAT_JPEG, GmsDocumentScannerOptions.RESULT_FORMAT_PDF);
                break;
        }

        GmsDocumentScanner scanner = GmsDocumentScanning.getClient(optionsBuilder.build());

        scanner
            .getStartScanIntent(plugin.getActivity())
            .addOnSuccessListener(intentSender -> {
                // Capacitor only launches Intents, but the activity result registry starts an Intent
                // with this action via startIntentSenderForResult. Going through startActivityForResult
                // lets Capacitor restore the call if the app is destroyed while the scanner is open.
                Intent intent = new ActivityResultContracts.StartIntentSenderForResult().createIntent(
                    plugin.getContext(),
                    new IntentSenderRequest.Builder(intentSender).build()
                );
                plugin.startActivityForResult(call, intent, "scanDocumentResult");
            })
            .addOnFailureListener(exception -> {
                // ML Kit uses UNSUPPORTED for a device with less than 1.7 GB of RAM.
                if (exception instanceof MlKitException && ((MlKitException) exception).getErrorCode() == MlKitException.UNSUPPORTED) {
                    callback.error(CustomExceptions.UNAVAILABLE);
                    return;
                }
                callback.error(new Exception("Failed to start scan intent: " + exception.getMessage()));
            });
    }

    public void isGoogleDocumentScannerModuleAvailable(IsGoogleDocumentScannerModuleAvailableResultCallback callback) {
        GmsDocumentScanner scanner = GmsDocumentScanning.getClient(new GmsDocumentScannerOptions.Builder().build());
        ModuleInstallClient moduleInstallClient = ModuleInstall.getClient(plugin.getContext());
        moduleInstallClient
            .areModulesAvailable(scanner)
            .addOnSuccessListener(response -> {
                boolean isAvailable = response.areModulesAvailable();
                callback.success(isAvailable);
            })
            .addOnFailureListener(exception -> {
                if (isGooglePlayServicesUnavailable(exception)) {
                    callback.success(false);
                    return;
                }
                callback.error(exception);
            });
    }

    public void installGoogleDocumentScannerModule(InstallDocumentScannerModuleResultCallback callback) {
        GmsDocumentScanner scanner = GmsDocumentScanning.getClient(new GmsDocumentScannerOptions.Builder().build());
        moduleInstallProgressListener = new ModuleInstallProgressListener(this);
        ModuleInstallRequest moduleInstallRequest = ModuleInstallRequest.newBuilder()
            .addApi(scanner)
            .setListener(moduleInstallProgressListener)
            .build();
        ModuleInstallClient moduleInstallClient = ModuleInstall.getClient(plugin.getContext());
        moduleInstallClient
            .installModules(moduleInstallRequest)
            .addOnSuccessListener(moduleInstallResponse -> {
                if (moduleInstallResponse.areModulesAlreadyInstalled()) {
                    callback.error(new Exception(DocumentScannerPlugin.ERROR_GOOGLE_DOCUMENT_SCANNER_MODULE_ALREADY_INSTALLED));
                } else {
                    callback.success();
                }
            })
            .addOnFailureListener(exception -> {
                if (isGooglePlayServicesUnavailable(exception)) {
                    callback.error(CustomExceptions.UNAVAILABLE);
                    return;
                }
                callback.error(exception);
            });
    }

    public void handleGoogleDocumentScannerModuleInstallProgress(
        @ModuleInstallStatusUpdate.InstallState int state,
        @Nullable Integer progress
    ) {
        plugin.notifyGoogleDocumentScannerModuleInstallProgressListener(state, progress);
        boolean isTerminateState = ModuleInstallProgressListener.isTerminateState(state);
        if (isTerminateState && moduleInstallProgressListener != null) {
            ModuleInstallClient moduleInstallClient = ModuleInstall.getClient(plugin.getContext());
            moduleInstallClient.unregisterListener(moduleInstallProgressListener);
            moduleInstallProgressListener = null;
        }
    }

    private static boolean isGooglePlayServicesUnavailable(@NonNull Exception exception) {
        if (exception instanceof UnsupportedApiCallException) {
            return true;
        }
        if (!(exception instanceof ApiException)) {
            return false;
        }
        ConnectionResult connectionResult = ((ApiException) exception).getStatus().getConnectionResult();
        if (connectionResult == null) {
            return false;
        }
        switch (connectionResult.getErrorCode()) {
            case ConnectionResult.SERVICE_MISSING:
            case ConnectionResult.SERVICE_VERSION_UPDATE_REQUIRED:
            case ConnectionResult.SERVICE_DISABLED:
            case ConnectionResult.SERVICE_INVALID:
                return true;
            default:
                return false;
        }
    }
}

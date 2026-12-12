import {
  DocumentScanner,
  GoogleDocumentScannerModuleInstallState,
} from '@capacitor-mlkit/document-scanner';

const setResult = value => {
  console.log(value);
  document.querySelector('#result').textContent = `Result: ${value}`;
};

const runWithResult = async callback => {
  try {
    await callback();
  } catch (error) {
    setResult(error.message || error);
  }
};

const getOptionalNumber = selector => {
  const value = document.querySelector(selector).value;
  return value === '' ? undefined : Number(value);
};

const getScanOptions = () => ({
  galleryImportAllowed: document.querySelector('#gallery-import-allowed')
    .checked,
  pageLimit: getOptionalNumber('#page-limit'),
  resultFormats: document.querySelector('#result-formats').value,
  scannerMode: document.querySelector('#scanner-mode').value,
});

const handleModuleInstallProgress = event => {
  const state = GoogleDocumentScannerModuleInstallState[event.state];
  setResult(`Module installation: ${state} (${event.progress ?? 0}%)`);
};

document.addEventListener('DOMContentLoaded', () => {
  document.querySelector('#scan-document').addEventListener('click', () =>
    runWithResult(async () => {
      const result = await DocumentScanner.scanDocument(getScanOptions());
      setResult(JSON.stringify(result, null, 2));
    }),
  );
  document
    .querySelector('#is-google-document-scanner-module-available')
    .addEventListener('click', () =>
      runWithResult(async () => {
        const { available } =
          await DocumentScanner.isGoogleDocumentScannerModuleAvailable();
        setResult(`Module available: ${available}`);
      }),
    );
  document
    .querySelector('#install-google-document-scanner-module')
    .addEventListener('click', () =>
      runWithResult(async () => {
        await DocumentScanner.installGoogleDocumentScannerModule();
        setResult('Module installation started.');
      }),
    );
  document.querySelector('#add-listener').addEventListener('click', () =>
    runWithResult(async () => {
      await DocumentScanner.addListener(
        'googleDocumentScannerModuleInstallProgress',
        handleModuleInstallProgress,
      );
      setResult('Listener added.');
    }),
  );
  document
    .querySelector('#remove-all-listeners')
    .addEventListener('click', () =>
      runWithResult(async () => {
        await DocumentScanner.removeAllListeners();
        setResult('All listeners removed.');
      }),
    );
});

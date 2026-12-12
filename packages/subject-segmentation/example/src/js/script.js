import {
  GoogleSubjectSegmentationModuleInstallState,
  SubjectSegmentation,
} from '@capacitor-mlkit/subject-segmentation';
import { FilePicker } from '@capawesome/capacitor-file-picker';

let pickedPath;

const setResult = value => {
  console.log(value);
  document.querySelector('#result').textContent = `Result: ${value}`;
};

const setFile = value => {
  document.querySelector('#file').textContent = `File: ${value}`;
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

const handleModuleInstallProgress = event => {
  const state = GoogleSubjectSegmentationModuleInstallState[event.state];
  setResult(`Module installation: ${state} (${event.progress ?? 0}%)`);
};

document.addEventListener('DOMContentLoaded', () => {
  document.querySelector('#pick-image').addEventListener('click', () =>
    runWithResult(async () => {
      const { files } = await FilePicker.pickImages({ limit: 1 });
      pickedPath = files[0].path;
      setFile(files[0].name || pickedPath);
    }),
  );
  document.querySelector('#process-image').addEventListener('click', () =>
    runWithResult(async () => {
      if (!pickedPath) {
        setResult('Please pick an image first.');
        return;
      }
      const { path, width, height } = await SubjectSegmentation.processImage({
        path: pickedPath,
        width: getOptionalNumber('#width'),
        height: getOptionalNumber('#height'),
        confidence: getOptionalNumber('#confidence'),
      });
      setResult(`${width}x${height} image at ${path}`);
    }),
  );
  document
    .querySelector('#is-google-subject-segmentation-module-available')
    .addEventListener('click', () =>
      runWithResult(async () => {
        const { available } =
          await SubjectSegmentation.isGoogleSubjectSegmentationModuleAvailable();
        setResult(`Module available: ${available}`);
      }),
    );
  document
    .querySelector('#install-google-subject-segmentation-module')
    .addEventListener('click', () =>
      runWithResult(async () => {
        await SubjectSegmentation.installGoogleSubjectSegmentationModule();
        setResult('Module installation started.');
      }),
    );
  document.querySelector('#add-listener').addEventListener('click', () =>
    runWithResult(async () => {
      await SubjectSegmentation.addListener(
        'googleSubjectSegmentationModuleInstallProgress',
        handleModuleInstallProgress,
      );
      setResult('Listener added.');
    }),
  );
  document
    .querySelector('#remove-all-listeners')
    .addEventListener('click', () =>
      runWithResult(async () => {
        await SubjectSegmentation.removeAllListeners();
        setResult('All listeners removed.');
      }),
    );
});

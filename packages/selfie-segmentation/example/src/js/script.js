import { SelfieSegmentation } from '@capacitor-mlkit/selfie-segmentation';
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
      const { path, width, height } = await SelfieSegmentation.processImage({
        path: pickedPath,
        width: getOptionalNumber('#width'),
        height: getOptionalNumber('#height'),
        confidence: getOptionalNumber('#confidence'),
      });
      setResult(`${width}x${height} image at ${path}`);
    }),
  );
});

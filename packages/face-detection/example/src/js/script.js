import {
  ClassificationMode,
  ContourMode,
  FaceDetection,
  LandmarkMode,
} from '@capacitor-mlkit/face-detection';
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

const isChecked = selector => document.querySelector(selector).checked;

const getOptionalNumber = selector => {
  const value = document.querySelector(selector).value;
  return value === '' ? undefined : Number(value);
};

const getDetectionOptions = () => ({
  performanceMode: Number(document.querySelector('#performance-mode').value),
  landmarkMode: isChecked('#detect-landmarks')
    ? LandmarkMode.All
    : LandmarkMode.None,
  contourMode: isChecked('#detect-contours')
    ? ContourMode.All
    : ContourMode.None,
  classificationMode: isChecked('#classify-faces')
    ? ClassificationMode.All
    : ClassificationMode.None,
  minFaceSize: getOptionalNumber('#min-face-size'),
  enableTracking: isChecked('#enable-tracking'),
});

const formatFace = face => {
  const { left, top, right, bottom } = face.bounds;
  const details = [
    `${face.landmarks?.length ?? 0} landmarks`,
    `${face.contours?.length ?? 0} contours`,
  ];
  if (face.smilingProbability !== undefined) {
    details.push(`smiling ${face.smilingProbability.toFixed(2)}`);
  }
  if (face.trackingId !== undefined) {
    details.push(`tracking ID ${face.trackingId}`);
  }
  return `[${left}, ${top}, ${right}, ${bottom}]: ${details.join(', ')}`;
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
      const { faces } = await FaceDetection.processImage({
        path: pickedPath,
        ...getDetectionOptions(),
      });
      if (faces.length === 0) {
        setResult('No faces detected.');
        return;
      }
      const text = faces.map(formatFace).join(' | ');
      setResult(`${faces.length} face(s): ${text}`);
    }),
  );
});

import { FaceMeshDetection } from '@capacitor-mlkit/face-mesh-detection';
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

const formatFaceMesh = faceMesh => {
  const { left, top, right, bottom } = faceMesh.bounds;
  const pointCount = faceMesh.faceMeshPoints?.length ?? 0;
  const triangleCount = faceMesh.triangles?.length ?? 0;
  return `[${left}, ${top}, ${right}, ${bottom}]: ${pointCount} points, ${triangleCount} triangles`;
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
      const useCase = Number(document.querySelector('#use-case').value);
      const { faceMeshs } = await FaceMeshDetection.processImage({
        path: pickedPath,
        useCase,
      });
      if (faceMeshs.length === 0) {
        setResult('No face meshes detected.');
        return;
      }
      const text = faceMeshs.map(formatFaceMesh).join(' | ');
      setResult(`${faceMeshs.length} face mesh(es): ${text}`);
    }),
  );
});

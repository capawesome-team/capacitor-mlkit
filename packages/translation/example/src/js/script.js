import { Language, Translation } from '@capacitor-mlkit/translation';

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

const getValue = selector => document.querySelector(selector).value;

const populateLanguages = select => {
  for (const [name, code] of Object.entries(Language)) {
    const option = document.createElement('ion-select-option');
    option.value = code;
    option.textContent = name;
    select.appendChild(option);
  }
};

document.addEventListener('DOMContentLoaded', () => {
  document.querySelectorAll('ion-select').forEach(populateLanguages);

  document.querySelector('#translate').addEventListener('click', () =>
    runWithResult(async () => {
      const { text } = await Translation.translate({
        text: getValue('#text'),
        sourceLanguage: getValue('#sourceLanguage'),
        targetLanguage: getValue('#targetLanguage'),
      });
      setResult(text);
    }),
  );
  document.querySelector('#downloadModel').addEventListener('click', () =>
    runWithResult(async () => {
      await Translation.downloadModel({ language: getValue('#language') });
      setResult('Model downloaded');
    }),
  );
  document
    .querySelector('#deleteDownloadedModel')
    .addEventListener('click', () =>
      runWithResult(async () => {
        await Translation.deleteDownloadedModel({
          language: getValue('#language'),
        });
        setResult('Model deleted');
      }),
    );
  document.querySelector('#getDownloadedModels').addEventListener('click', () =>
    runWithResult(async () => {
      const { languages } = await Translation.getDownloadedModels();
      setResult(JSON.stringify({ languages }, null, 2));
    }),
  );
});

import subprocess
import sys
import tempfile
import time
import wave
from pathlib import Path

import numpy
import sherpa_onnx

TEXT = "Hello, this is how your text will sound."
VOICES = {
    "meera": 0,
    "clara": 1,
    "ava": 2,
    "nora": 3,
    "asha": 4,
    "kabir": 5,
    "arjun": 6,
    "david": 7,
    "rohan": 8,
    "tom": 9,
}


def load(folder):
    model = sherpa_onnx.OfflineTtsSupertonicModelConfig(
        duration_predictor=f"{folder}/duration_predictor.int8.onnx",
        text_encoder=f"{folder}/text_encoder.int8.onnx",
        vector_estimator=f"{folder}/vector_estimator.int8.onnx",
        vocoder=f"{folder}/vocoder.int8.onnx",
        tts_json=f"{folder}/tts.json",
        unicode_indexer=f"{folder}/unicode_indexer.bin",
        voice_style=f"{folder}/voice.bin",
    )
    config = sherpa_onnx.OfflineTtsModelConfig(supertonic=model, num_threads=4)
    return sherpa_onnx.OfflineTts(sherpa_onnx.OfflineTtsConfig(model=config))


def save(audio, target):
    samples = numpy.clip(numpy.array(audio.samples), -1, 1) * 32767
    with tempfile.NamedTemporaryFile(suffix=".wav") as sound:
        with wave.open(sound.name, "wb") as file:
            file.setnchannels(1)
            file.setsampwidth(2)
            file.setframerate(audio.sample_rate)
            file.writeframes(samples.astype("<i2").tobytes())
        command = ["ffmpeg", "-y", "-loglevel", "error", "-i", sound.name]
        command += ["-c:a", "aac", "-b:a", "64k", "-movflags", "+faststart"]
        command += ["-metadata", "comment=Voice made by a machine"]
        subprocess.run([*command, str(target)], check=True)


def main():
    start = time.time()
    model = load(sys.argv[1])
    print(f"model {time.time() - start:.1f}s")
    folder = Path(__file__).parent.parent / "assets" / "hello"
    for name, speaker in VOICES.items():
        start = time.time()
        config = sherpa_onnx.GenerationConfig()
        config.sid = speaker
        config.num_steps = 8
        config.extra = {"lang": "en"}
        save(model.generate(TEXT, config), folder / f"{name}.m4a")
        print(f"{name} {time.time() - start:.1f}s")


main()

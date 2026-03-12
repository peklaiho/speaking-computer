# Speaking Computer

This script runs [Pocket TTS](https://github.com/kyutai-labs/pocket-tts) in a Docker container to generate a WAV file, and then uses VLC media player to play it.

## Requirements

* Docker
* VLC

## Usage

First build the Docker image using `build` script.

Then add `speak` to your $PATH and run:

```
$ speak [voice] <text-to-speak>
```

The `voice` argument is optional. Possible voices:

* alba
* azelma (default)
* cosette
* eponine
* fantine
* javert
* jean
* marius

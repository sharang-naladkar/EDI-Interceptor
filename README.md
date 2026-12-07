<a id="readme-top"></a>

<p align="center">
  <a href="https://swarm124.com">
    <img src="https://raw.githubusercontent.com/swarm-subnet/swarm/main/swarm/assets/Swarm_2.png" alt="Swarm" width="50%" />
  </a>
</p>

<h1 align="center">Swarm Interceptor V1</h1>

<p align="center">
  <b>An open-source autonomous drone interceptor tested in the real world.</b><br/>
  Live RGB detection, target tracking, visual pursuit, reacquisition, and autonomous landing on a Tello drone.
</p>

<p align="center">
  <a href="https://www.youtube.com/watch?v=8vr6OenYD3g">
    <img alt="Watch the demo" src="https://img.shields.io/badge/Watch%20the%20demo-YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white" />
  </a>
  &nbsp;
  <a href="LICENSE">
    <img alt="MIT License" src="https://img.shields.io/badge/License-MIT-F5D400?style=for-the-badge&labelColor=111111" />
  </a>
  &nbsp;
  <a href="https://github.com/swarm-subnet/swarm-interceptorV1/stargazers">
    <img alt="GitHub stars" src="https://img.shields.io/github/stars/swarm-subnet/swarm-interceptorV1?style=for-the-badge&logo=github&label=Star" />
  </a>
</p>

> This project controls physical propellers and autonomous flight. Start in
> `--dashboard-only` mode, use propeller guards, keep a clear test area, and keep
> the hover and land controls available.

## See It in Action

<p align="center">
  <a href="https://www.youtube.com/watch?v=8vr6OenYD3g" target="_blank" rel="noopener noreferrer">
    <img src="https://img.youtube.com/vi/8vr6OenYD3g/maxresdefault.jpg" alt="Swarm Interceptor real-world demonstration - click to watch" width="720" loading="lazy" />
  </a>
</p>

<p align="center">
  <a href="https://www.youtube.com/watch?v=8vr6OenYD3g" target="_blank" rel="noopener noreferrer">
    <img src="https://img.shields.io/badge/Watch%20on-YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white" alt="Watch on YouTube" />
  </a>
</p>

## Runtime Layers

1. Tello discovery, telemetry, and H.264 video transport.
2. YOLO drone detection on the latest decoded frame.
3. Kalman tracking and multi-frame target confirmation.
4. Search, intercept, lost-target, success, and landing state machine.
5. Fixed-rate Tello RC control with stale-command hover safeguards.
6. OpenCV dashboard, structured JSONL logs, and asynchronous video recording.

The repository intentionally excludes datasets, captures, training runs, logs,
recordings, and additional model checkpoints.

## Requirements

- Python 3.11 or 3.12
- Windows or Linux with access to the Tello network
- NVIDIA CUDA is recommended for live inference

Install a normal environment:

```bash
python -m venv .venv
./.venv/bin/python -m pip install --upgrade pip
./.venv/bin/python -m pip install -r requirements.txt
```

For the tested Windows CUDA 12.9 environment:

```powershell
py -3.12 -m venv venv-win
.\venv-win\Scripts\python.exe -m pip install --upgrade pip
.\venv-win\Scripts\python.exe -m pip install -r requirements-windows-cuda.txt
```

## Model Setup

The tested one-class drone detector is included at:

```text
models/best.pt
```

It is loaded automatically by the interceptor and stored through Git LFS. Its
SHA-256 checksum is:

```text
4cd43d45fa056a86d85018bca3c3e83d9f335da8770f16a49b4c21b087b30a48
```

A different one-class checkpoint can be selected with `--model PATH`; the
drone class must use class ID `0`.

## Run Safely First

From the repository root, confirm video and detections without permitting flight:

```powershell
.\venv-win\Scripts\python.exe scripts\single_tello_interceptor.py `
    --dashboard-only `
    --discovery-subnet 192.168.0.0/24
```

`--dashboard-only` is strict no-fly mode. Pressing `O` is intentionally blocked.

After confirming the correct drone, video, model, and detections, run flight mode:

```powershell
.\venv-win\Scripts\python.exe scripts\single_tello_interceptor.py `
    --discovery-subnet 192.168.0.0/24
```

To bypass discovery, supply an explicit drone IP as the first positional
argument before the options.

## Controls

| Key | Action |
| --- | --- |
| `O` | Take off |
| `G` | Toggle complete autonomy; pressing again hovers |
| `H` or `Space` | Hover and disarm autonomy |
| `L` | Land |
| `W/S` | Forward/backward manual control |
| `A/D` | Left/right manual control |
| `Q/E` | Yaw left/right |
| `Z/X` | Down/up |
| `1/2/3` | Slow/normal/fast manual speed |
| `R` | Start/stop silent dashboard recording |
| `V` | Restart video while landed |
| `B` | Refresh status while landed |
| `P`, `P` | Confirm quit |
| `K`, `K` | Confirm emergency motor cut |

Logs are written to `output/logs/` and dashboard recordings to
`output/recordings/`. Both locations are ignored by Git.

## Tests

```bash
python -m unittest discover -s tests -p "test_*.py"
```

The tests exercise the autonomy state machine, target-loss behavior, RC safety,
thermal separation, discovery, dashboard controls, and background recorder.

## License

The project source code is distributed under the permissive
[MIT License](LICENSE). Third-party dependencies retain their own licenses. The
included checkpoint was produced with Ultralytics YOLO and remains subject to
the applicable [Ultralytics licensing terms](https://www.ultralytics.com/license).

## Contact

For questions and further inquiries, contact
[admin@swarm124.com](mailto:admin@swarm124.com).

## ESP-FC ground station

Double-click `launch.cmd` for simulated video. For an analog receiver or webcam on Windows, run `launch.cmd --profile esp-fc --value 0`. Use `--discover` to list capture indices. Add `--radio-index 0` for read-only joystick diagnostics. Recorded footage uses `--source file --value "C:\video\flight.avi"`. The hardware profile blocks virtual flight. Pilot control uses the independent transmitter and receiver. RF continuity during USB disconnect or laptop failure requires verification with the actual radio.

See the [ground-station guide](docs/GROUNDSTATION.md), [hardware notes](docs/HARDWARE.md), and [ESP-FC release](https://github.com/rtlopez/esp-fc/releases/tag/v0.3.0-RC1).

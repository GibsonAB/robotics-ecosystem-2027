# Third-party notices

Robotics Ecosystem 2027 © 2026 Gibson Antony Binoy. The workbench is proprietary. The third-party components below have their own licenses.

## Components included in this package

- Three.js r160 © Three.js authors. MIT license. Includes the selected loaders, controls, shaders, and postprocessing modules. See `static/vendor/three/LICENSE` and https://github.com/mrdoob/three.js/tree/r160.
- Monaco Editor 0.45.0 © Microsoft Corporation. MIT license. See `static/vendor/monaco-editor/LICENSE` and `static/vendor/monaco-editor/ThirdPartyNotices.txt` for the editor and its bundled dependencies. Source at https://github.com/microsoft/monaco-editor/tree/v0.45.0.
- Codicon font © Microsoft Corporation and contributors. The font supplied with Monaco is included unchanged under Creative Commons Attribution 4.0 International. See `static/vendor/monaco-editor/CODICON-LICENSE`, https://github.com/microsoft/vscode-codicons, and https://creativecommons.org/licenses/by/4.0/.
- URDF Loaders v0.12.1 © California Institute of Technology. Apache License 2.0. See `static/vendor/urdf-loader/LICENSE`, `static/vendor/urdf-loader/NOTICE`, and https://github.com/gkjohnson/urdf-loaders/tree/v0.12.1.

Paths are relative to `/opt/ros2-ecosystem-2027-desktop-r4`. The license texts and notices are also collected in `/usr/share/doc/ros2-ecosystem-2027-r4/copyright`.

## Qt and other runtime dependencies

Robotics Ecosystem 2027 uses Qt for Python 6.11.2 through PySide6 and Shiboken6 under the GNU LGPL version 3. It uses Qt WebEngine, which includes Chromium components under additional licenses, including the GNU LGPL version 2.1. On first launch, pip obtains the runtime packages from its configured index, PyPI by default, and installs them in a user-owned virtual environment. The Debian installer contains the workbench, its assets, and the dependency manifest.

- PySide6 and Shiboken6 6.11.2 source at https://download.qt.io/official_releases/QtForPython/pyside6/PySide6-6.11.2-src/.
- Qt 6.11.2 source, including Qt WebEngine and Chromium, at https://download.qt.io/archive/qt/6.11/6.11.2/submodules/.
- Qt for Python license notices at https://doc.qt.io/qtforpython-6.11/licenses.html.
- Qt WebEngine and Chromium license notices at https://doc.qt.io/qtforpython-6.11/overviews/qtwebengine-licensing.html.

The GNU GPL version 3 and GNU LGPL versions 3 and 2.1 license texts are in `licenses/`. The LGPL rights apply to their covered libraries, including your right to modify and replace those libraries and to reverse-engineer the workbench to debug such modifications as permitted by the LGPL.

After closing the workbench, you can install compatible replacement Qt for Python wheels in its virtual environment with that environment's `bin/python -m pip install --no-deps --force-reinstall` followed by the local wheel paths. Use matching PySide6, PySide6-Essentials, PySide6-Addons, and Shiboken6 versions. The environment is in `${XDG_DATA_HOME:-$HOME/.local/share}/ros2-ecosystem-2027/venv-r4-pyside-310`. The Qt libraries installed by PySide6 are under `lib/python3.10/site-packages/PySide6/Qt/` in that environment. Keep the Qt libraries and WebEngine helper from compatible builds together. Reopen the workbench using its desktop entry.

The Python package metadata in the environment records the other runtime dependency licenses. ROS 2 and simulators are installed separately.

## Additional Python dependencies

First-launch dependencies include FastAPI (MIT), Uvicorn (BSD 3-Clause), PyYAML (MIT) and psutil (BSD 3-Clause). Consult each installed distribution's metadata and license files for its specific version and contributors.

## Names and trademarks

ROS, ROS 2, Gazebo, MoveIt, Nav2, MuJoCo, NVIDIA Isaac Sim, Webots, Qt, Python, Ubuntu, Microsoft and GitHub are names or marks of their respective owners. References identify compatible tools and examples. No affiliation, endorsement or sponsorship is implied.

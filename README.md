# Robotics Ecosystem 2027

[![Total release downloads](https://img.shields.io/github/downloads/GibsonAB/robotics-ecosystem-2027/total?style=for-the-badge&color=00b4d8)](https://github.com/GibsonAB/robotics-ecosystem-2027/releases)

**Downloads** · [Ubuntu 22.04 + Humble](https://github.com/GibsonAB/robotics-ecosystem-2027/releases/tag/v1.0.0) · [Ubuntu 24.04 + Jazzy QA](https://github.com/GibsonAB/robotics-ecosystem-2027/releases/tag/v1.1.0-jazzy-qa3)

Robotics Ecosystem 2027 is a local desktop workbench for ROS 2. Open a workspace, build and launch a robot or simulation, inspect the running system, and record or analyze ROS bags.

![OpenArm in Halo with live actuator feedback](docs/images/halo-live.webp)

## Download and install

On Ubuntu 22.04 or 24.04 (amd64), run the following with Git and curl installed.

```bash
git clone https://github.com/GibsonAB/robotics-ecosystem-2027.git &&
cd robotics-ecosystem-2027 &&
bash install.sh
```

The script selects Humble stable on Ubuntu 22.04 or Jazzy QA on Ubuntu 24.04, downloads the matching release package, checks its SHA-256, and runs `sudo apt install`. Install ROS 2 separately.

### Manual installation

Both installers target amd64. Download the installer and its checksum from the release for your Ubuntu and ROS 2 versions. Run the commands in the folder containing both files.

#### Ubuntu 22.04 + ROS 2 Humble

[Download v1.0.0 (stable)](https://github.com/GibsonAB/robotics-ecosystem-2027/releases/tag/v1.0.0)

```bash
sha256sum -c SHA256SUMS.txt &&
sudo apt install ./robotics-ecosystem-2027-1.0-amd64.deb
```

Start with [Installation](docs/installation.md), then follow [First run and ROS example](docs/first-run.md).

#### Ubuntu 24.04 + ROS 2 Jazzy

[Download v1.1.0 Jazzy QA 3](https://github.com/GibsonAB/robotics-ecosystem-2027/releases/tag/v1.1.0-jazzy-qa3)

Install ROS 2 Jazzy separately. This prerelease is for testing. Full feature parity and first-run verification on a standard Ubuntu desktop are pending.

```bash
sha256sum -c SHA256SUMS-jazzy-qa3.txt &&
sudo apt install ./robotics-ecosystem-2027-1.1.0-jazzy-qa3-ubuntu24.04-amd64.deb
```

Open **Robotics Ecosystem 2027** from the applications menu after installation. If Holo reports that it needs WebGL2 on WSL, close the app and reopen it in software-rendering mode.

```bash
bash /opt/ros2-ecosystem-2027-desktop-r4/launch.sh --software-rendering
```

## Features

| Feature | What you can do |
| --- | --- |
| [Holographic View](docs/holographic-view.md) | Inspect the robot model, locate sensors and actuators, and [inspect recent motion](docs/holographic-view.md#inspect-recent-motion). |
| [Split View & Docking](docs/split-view-and-docking.md) | Arrange workbench panels side by side and dock a compatible external window such as Gazebo. |
| [Live Inspector](docs/live-inspector.md) | Monitor live messages, plot numeric fields, and inspect odometry or laser scans. |
| [ROS Bags](docs/ros-bags.md) | Record and replay ROS topics, then inspect saved messages and compare signals on a timeline with [Offline Bag Analysis](docs/offline-bag-analysis.md). |
| [Build & Launch](docs/build-and-launch.md) | Select a workspace, build it, run a launch file, and check output. |
| [Code & Packages](docs/code-and-packages.md) | Browse and edit project files, create packages and starter nodes, check dependencies, build and test. |
| [Tools & Supported Apps](docs/tools.md) | Choose an external tool and understand its prerequisites and launch workflow. |
| [Nodes, Topics & Services](docs/nodes-topics-services.md) | Discover nodes, echo and publish topics, and inspect service interfaces. |
| [System Vitals](docs/vitals.md) | Check topic activity, message rates, and node resources. |
| [TF Frames](docs/tf-frames.md) | Inspect the frame tree and look up transforms. |
| [ROS Controls](docs/ros-controls.md) | Inspect controller state, parameters, lifecycle nodes, actions, and components. |
| [Connections & Settings](docs/connections.md) | Set up ROS domain profiles, discovery, and the ROS CLI daemon. |

For help with build, launch, discovery, visualization, or bag issues, see [Troubleshooting](docs/troubleshooting.md).

See the release notes for supported platforms and external-tool requirements.

## Contact us

Report an issue by emailing [roboticsecosystem@gmail.com](mailto:roboticsecosystem@gmail.com). Include the steps to reproduce it, what you expected, what happened, and your app, Ubuntu and ROS 2 versions. Please attach screenshots showing the problem. Hide credentials, verification codes and private details before sending.

## License and privacy

Robotics Ecosystem 2027 is proprietary software. Individuals and organizations may use it free of charge for personal, educational, research and commercial work. You retain your rights in the projects you create. The license applies to the workbench, including downloads from this repository.

[Software license](LICENSE.md) · [Third-party notices and credits](THIRD_PARTY_NOTICES.md) · [Privacy notice](PRIVACY.md)

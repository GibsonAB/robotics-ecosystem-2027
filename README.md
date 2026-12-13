# Robotics Ecosystem 2027

[![Total release downloads](https://img.shields.io/github/downloads/GibsonAB/robotics-ecosystem-2027/total?style=for-the-badge&color=00b4d8)](https://github.com/GibsonAB/robotics-ecosystem-2027/releases)

**Planned release · December 13, 2026**

Robotics Ecosystem 2027 is a local desktop workbench for ROS 2. Open a workspace, build and launch a robot or simulation, inspect the running system, and record or analyze ROS bags.

![OpenArm in Halo with live actuator feedback](docs/images/halo-live.webp)

## Download and install

The Ubuntu installer is planned for **Ubuntu 22.04 on amd64 with ROS 2 Humble**. Check [GitHub Releases](https://github.com/GibsonAB/robotics-ecosystem-2027/releases) for the installer, compatibility details, and the SHA-256 checksum when the release is published.

Start with [Installation](docs/installation.md), then follow [First run and ROS example](docs/first-run.md).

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

These guides describe the pre-release workflow. The release notes will identify supported platform and external-tool combinations for the published installer.

## Contact us

Report an issue by emailing [roboticsecosystem@gmail.com](mailto:roboticsecosystem@gmail.com). Include the steps to reproduce it, what you expected, what happened, and your app, Ubuntu and ROS 2 versions. Please attach screenshots showing the problem. Hide credentials, verification codes and private details before sending.

## License and privacy

Robotics Ecosystem 2027 is proprietary software. Individuals and organizations may use it free of charge for personal, educational, research and commercial work. You retain your rights in the projects you create. The license applies to the workbench, including downloads from this repository.

[Software license](LICENSE.md) · [Third-party notices and credits](THIRD_PARTY_NOTICES.md) · [Privacy notice](PRIVACY.md)

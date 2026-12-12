# Tools & Supported Apps

Open **Tools → Refresh discovery** with your workspace and [ROS connection](connections.md) selected. The list shows what the workbench can find on this computer. Install external applications separately.

## Choose a tool

Here are some starting points. Open the **Tool** menu for the full selection.

| Tool | When to use it |
| --- | --- |
| RViz2 | Display a robot, TF frames and sensor data. Choose a fixed frame from the [TF tree](tf-frames.md). |
| rqt Graph | Trace the publishers and subscribers connected to a topic. |
| rqt Console | Filter ROS log messages while a project runs. |
| Gazebo | Open a simulation world. Match the Gazebo version and bridge to your project. |
| MuJoCo | Run a physics model. Use **Set up MuJoCo** if the runtime needs configuration. |
| NVIDIA Isaac Sim | Start a local Isaac Sim installation. Enable the ROS 2 bridge in your scene to inspect its topics. |
| Webots | Open a simulation using your configured Webots installation. |
| Nav2 project launch | Start a navigation project with its own map and launch arguments. |
| MoveIt project launch | Run a robot’s motion planning launch file. |
| MoveIt Setup Assistant | Create or adjust a MoveIt configuration for a robot model. |

## Check local availability

**Available** means the workbench detected the tool. **Configuration required** means you need to supply settings such as a path. For **Missing dependency**, install the required component and refresh discovery.

![The Tools menu grouped by workflow](images/tools-list.webp)

## Run and reuse a setup

Choose a tool, review its options and launch it. Expand **Session logs** if the window closes unexpectedly. For repeated runs, enter a configuration name and choose **Save current configuration**.

Try [Split View & Docking](split-view-and-docking.md) to compare a simulator with [Halo’s recent motion view](holographic-view.md#inspect-recent-motion). For a workspace launch file that starts multiple nodes, see [Build & Launch](build-and-launch.md).

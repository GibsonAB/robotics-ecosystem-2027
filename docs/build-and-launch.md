# Build & Launch

Build your ROS 2 workspace from **Code**, run a launch file, and monitor both operations in **Launch**. The screenshots use a configured OpenArm conveyor workspace as an example. Use the launch file and arguments documented for your project.

## Select and build a workspace

1. Open **Code**. Choose a workspace from the selector or use **Open Folder…**. For a typical colcon workspace, select the root that contains `src/`.
2. Save your changes and install the dependencies listed by the project. Confirm the active workspace, then select **Build Workspace**.

![Code with openarm_ws selected and Build Workspace visible](images/build-workspace.webp)

3. In the **Build Workspace** review, confirm the target workspace and build command. Select **Start** to build the saved files.

![Build Workspace review showing the colcon command and Start button](images/build-review.webp)

4. Open **Launch** and expand **Session logs**. A successful build shows **Completed** with exit code 0 and a colcon summary. **Open Saved Log** opens the saved output.

## Run a launch file

1. In the **Code** tree, right-click your project's launch file and select **Launch file**. For this configured OpenArm example, the file is `demo_conveyor.launch.py`.

![Code context menu showing Launch file on the OpenArm conveyor launch file](images/launch-file-menu.webp)

2. Select **Inspect Launch Arguments** to see which arguments the file accepts. Enter any overrides as a JSON object and select **Review and Launch**. The screenshot shows `arm_type` set to `"v10"` and `use_fake_hardware` set to `"true"` for this OpenArm setup.

![Launch File dialog showing the OpenArm launch arguments as a JSON object](images/launch-arguments.webp)

3. In **Launch connection**, select the intended [ROS connection](connections.md). **Use current connection** keeps the active connection. Select **Review launch**.

![Launch connection dialog showing Use current connection](images/launch-connection.webp)

4. Confirm the launch target, workspace overlay, and arguments in the final review. Select **Start**.

![Final Launch File review showing the ROS 2 launch command and Start button](images/launch-review.webp)

## Verify and stop the launch

1. Open **Launch**. The example below shows a **Running** launch with MoveIt output and a **Completed** workspace build below it.
2. Check [Nodes and Topics](nodes-topics-services.md) on the same connection to confirm expected nodes and data are present.
3. Select **Stop** on the launch session when finished. Check the session output for shutdown.

![Launch sessions showing the running OpenArm launch with Stop and a successful build with six packages finished](images/launch-session-logs.webp)

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| The build fails | Confirm the selected workspace contains the intended `src/` directory, save your changes, and use **Session logs** or **Open Saved Log** to find the first compiler or dependency error. |
| The launch file is missing | Check the active workspace and expand the package's launch folder. The OpenArm screenshots show a workspace configured with the conveyor example. |
| The launch arguments are rejected | Use **Inspect Launch Arguments** and check the names, values, and JSON syntax against the chosen launch file. |
| The session starts but no simulator opens | Check the launch output and confirm the file starts a simulator. Some project launches open RViz for visualization and require the simulator to be started separately. |
| The session is running but nodes or topics are missing | Check the selected ROS connection and the session logs for processes that exited. Verify discovery in [Nodes and Topics](nodes-topics-services.md). |

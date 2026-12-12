# Holographic View

Use **Halo** to inspect a URDF model and follow the pose reported by a running ROS 2 robot or simulator. These screenshots use OpenArm in MuJoCo.

## Model Inspection

1. Launch the simulation and use its ROS connection in the workbench.
2. Open **Halo** and choose **Model Inspection** under **View mode**.
3. Under **Load from ROS 2**, leave **Robot description** on **Automatic** and select **Load live model**. For remapped topics, expand **Topic overrides** and verify the sources.
4. Check **Telemetry** for the model status and link, joint, and mesh counts. Use **Fit view** to reframe the model, drag to orbit, and scroll to zoom.

![Halo Model Inspection with the loaded OpenArm model, robot description source, joint controls, and telemetry](images/halo-model-inspection.webp)

*The OpenArm model is visible. The description source and publisher are shown below **Load live model**.*

To inspect a local model, pick a URDF or load it with its mesh folder. **Load demo arm** lets you check the viewer with a built-in model.

## Live Kinematics

1. Select **Live Kinematics** and keep the simulator running on the same connection.
2. Move a joint in simulation and look for the matching change in Halo. Use **Sensors** and **Actuators** to show the available markers.
3. To verify feedback, open [Live Inspector below Halo](split-view-and-docking.md#arrange-workbench-panels) and [plot a field from `/joint_states`](live-inspector.md#plot-an-openarm-joint).

![Halo and a Live Inspector joint position plot beside the running OpenArm simulator](images/openarm-joint-feedback.webp)

*The message rate and position plot show that joint data is arriving.*

| Indicator | Meaning |
| --- | --- |
| Sensor marker | Identifies a sensor position. |
| Blue actuator marker | Normal actuator display. |
| Pulsing red actuator marker and **Feedback lost** | Joint feedback previously received for the actuator has gone stale. The marker returns to blue when feedback resumes. |

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| Model loaded, but the pane is blank or off-center | Select **Fit view**. Try **Load demo arm** to check if the viewer renders a known model. |
| Robot description is missing | Check the ROS connection and description publisher. Review **Topic overrides** for namespaced or remapped topics. |
| Parts of the model are missing | Check the URDF mesh references. For a local model, include its mesh folder. |
| Model stays fixed during simulation motion | Select **Live Kinematics** and echo the joint feedback topic. Check for matching joint names and changing positions when the arm moves. |
| Pose disagrees with other views | Inspect the published frames in [TF Frames](tf-frames.md). |

## Live components

Open **Live components** to check feedback. Solid red indicates inactivity or missing feedback. Blinking red indicates a reported fault or interrupted expected feedback. Check the location note when Halo infers a position or cannot verify it. A mesh alone may contain parts without individual sensor frames or motor joints.

![OpenArm with motor labels and 20 live components](images/halo-live.webp)

## Inspect recent motion

![Halo showing OpenArm joint feedback and timing alongside the docked MuJoCo simulation](images/inspect-recent-motion.webp)

The capture shows `openarm_left_joint7`. The cyan trace follows the displayed position and the yellow points show the latest received position. Use **Jump to a timing gap** to examine an interval marked by Halo.

In **Live Kinematics**, click **Inspect recent motion** just after a hesitation. Choose a joint and compare the received and displayed positions. Use the rows below to check message arrival, applied feedback and drawing times. A difference at one instant alone does not establish a timing fault.

Choose **Save incident** to review the capture later with **Open incident**. Select **Go live** to resume following the robot.

# ROS Bags

Use ROS Bags to capture ROS messages during a live session and replay them later. Check the [connection profile](connections.md) before starting either operation.

## Record a ten-second sample

1. With the rover simulator running, open **Bags** and select its connection.
2. Select `/scan` or the mapped scan topic. To compare motion with sensor data, also select `/odom` if available.
3. Set the recording destination and start recording. Wait about ten seconds, then stop and allow the recorder to finalize the bag.
4. Check its path, topic list, and message counts. Open [Offline Bag Analysis](offline-bag-analysis.md) to review the data.

## Replay to ROS

1. Open the saved bag and check its topics before playback.
2. Select the intended playback connection. For a first test, use a local test domain or stop the simulator so live messages do not overlap with replay.
3. Start **Replay to ROS**. Echo a recorded topic on that connection and confirm that messages arrive.
4. Stop playback and check the session status when done.

A bag can contain command topics as well as sensor data. Review the recorded topics and playback destination before replaying on a robot network.

## Check what was saved

With simulation time enabled, the recorder needs messages on `/clock`. After **Stop and finalize**, check the session card for **Saved** and open **Analyze recording**. Compare the recorded topics with your selection. For individually selected topics, the session reports any with zero recorded messages.

For example, joint feedback may arrive continuously while a trajectory command topic stays silent. Check the exact topic in **Topics** during the relevant operation. Check publisher availability and QoS if expected messages are absent.

![Offline view showing 3,006 messages on one recorded topic](images/bags-inspect.webp)

## Compare velocity and effort

In this 9.88-second OpenArm recording, both plots follow `openarm_left_joint4` on `/joint_states`. Around 7.4 seconds, velocity (green) returns to zero while effort (orange) stays above zero.

![OpenArm joint velocity and effort plotted against elapsed time in the Bags view](images/bags-joint-plots.webp)

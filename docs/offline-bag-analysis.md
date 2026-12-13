# Offline Bag Analysis

Offline Bag Analysis lets you examine recorded messages on a shared timeline. Start with a bag containing `/cmd_vel`, `/odom`, and `/scan` if your project publishes all three. Use any available subset to follow the corresponding steps.

1. Open an existing bag in the bag analysis view. Check its duration and topic list.
2. Add a numeric plot for commanded forward velocity from `/cmd_vel`. Add odometry velocity from `/odom` and use the shared time cursor to compare them.
3. Open the XY odometry view and the LiDAR snapshot if those topics are present. Move the playhead and check how the views update.
4. Inspect a raw message to see the decoded fields and timestamp. Use the step controls to walk through consecutive messages, including messages that share a timestamp.
5. When a plotted sample precedes the selected playhead, check its sample age before interpreting the values as simultaneous.

See the release notes for the verified bag formats and compression support. The development audit exercised split SQLite bag decoding and plots. For playback that publishes messages to ROS 2, use [Replay to ROS](ros-bags.md#replay-to-ros).

## Plot a joint

Select `/joint_states` and pause at the time of interest. Choose a joint by name and select **Plot position**, **Plot velocity** or **Plot effort**. A disabled control can indicate a missing value, an existing plot or the eight-plot limit. Plots follow the displayed array index, so check that joint order stays constant across samples.

The example below has 3,006 messages over 30.050 seconds. Its 16 positions are fields of one topic. **Play** moves the local cursor. **Replay to ROS** publishes messages to the chosen ROS connection.

![JointState message fields in the offline inspector](images/bags-inspect.webp)

## Compare velocity and effort

In this 9.88-second OpenArm recording, both plots follow `openarm_left_joint4` on `/joint_states`. Around 7.4 seconds, velocity (green) returns to zero while effort (orange) stays above zero.

![OpenArm joint velocity and effort plotted against elapsed time in the Bags view](images/bags-joint-plots.webp)

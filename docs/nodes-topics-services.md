# Nodes, Topics & Services

Select the connection running your robot or simulation before using these panels.

- **Nodes** shows discovered ROS processes by their node names. Look for the names and namespaces expected by your project.
- **Topics** lists named message streams and their types. Echo subscribes and displays messages. Publish sends a message to the chosen topic.
- **Services** lists request/response endpoints. Use **Definition** to inspect the request and response types, and **Call** to send a request.

## Inspect an OpenArm node

1. Start the [OpenArm example session](build-and-launch.md) and open **Nodes**. Select **Refresh** if the list has not updated.
2. Find `/move_group` to confirm that MoveIt is visible. Select `/right_gripper_controller` to inspect its endpoints.

![OpenArm active nodes including move_group and right_gripper_controller](images/openarm-nodes.webp)

3. In the node details, use **Subscribers** to see inputs and **Publishers** to see outputs. In this example the gripper controller subscribes to `/right_gripper_controller/joint_trajectory` and publishes `/right_gripper_controller/controller_state`. The detail view also lists services and actions.

![Right gripper controller with subscribers, publishers, service servers, and action servers](images/openarm-node-details.webp)

## Inspect joint feedback

1. Open **Topics** and filter for `/joint_states`. Use the type column to identify `sensor_msgs/msg/JointState`. The rate is a snapshot from this session and can vary.
2. Select the topic and choose **Echo Once** for one sample or **Live Echo** to follow incoming samples. Match each entry in `position` to the corresponding entry in `name`.
3. To plot a joint over time, follow [Plot an OpenArm joint](live-inspector.md#plot-an-openarm-joint).

![OpenArm Topics view showing joint states, topic types, and live rates](images/openarm-topics.webp)

![Joint states details with the message type, activity, publishers, QoS, and echoed OpenArm joint names](images/openarm-joint-states-echo.webp)

*The output below the Echo buttons shows joint names from an incoming sample.*

## Query the controller manager

1. Open **Services** and find `/controller_manager/list_controllers`. The name may include a namespace in another workspace.
2. Select **Definition** to inspect `controller_manager_msgs/srv/ListControllers`.
3. Select **Call** to open the dialog, then select **Call Service**. This service uses an empty request (`{}`). Look for **Service responded** and check the returned controller names and states.

![OpenArm Services view with Definition and Call beside the controller manager services](images/openarm-services.webp)

![ListControllers response with an empty request, an active left gripper controller, and its claimed position interface](images/openarm-list-controllers-response.webp)

*The OpenArm response shows `left_gripper_controller` in the `active` state with `openarm_left_finger_joint1/position` listed under `claimed_interfaces`.*

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| The node or service is missing | Refresh the list, confirm the expected process started in **Launch**, and check the ROS connection and namespace. |
| A topic is listed but Echo is empty | Check the publisher and activity in **Topics**, the simulator pause state, and the subscriber's QoS compatibility. |
| The service call fails or times out | Verify that its server is still running on the selected connection and that the request matches **Definition**. |

## Check a simulated LiDAR

1. Start the rover simulation and open **Topics**.
2. Find `/scan`, or the mapped scan topic for your project. Confirm its type is `sensor_msgs/msg/LaserScan`.
3. Start **Echo** and look for repeating messages. If the topic is listed with no samples, check whether the simulator is paused, the bridge is running, or the echo QoS is incompatible.

## Publish a test message

Use a local simulation or isolated test connection. For example, with a test subscriber on `/ecosystem_demo/chatter` that expects `std_msgs/msg/String`, select that topic and type and set the `data` field to `hello`. Confirm receipt in the subscriber. Inspect the topic name, type, and connection before sending. See [Live Inspector](live-inspector.md) when you need charts or recent history.

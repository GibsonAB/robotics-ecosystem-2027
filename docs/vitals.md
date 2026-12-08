# System Vitals

Open **Vitals** while the robot or simulation is running. Use the same [ROS connection](connections.md) as the launch. The table shows what the workbench observes on that connection.

![System Vitals for OpenArm, showing topic rates, estimated stamp age, status, and node resources](images/openarm-vitals.webp)

In this OpenArm capture, `/joint_states` is live at about 92 Hz. The camera topics have lower receipt rates. Compare each stream with its own expected behavior.

| Column | What it shows |
| --- | --- |
| **Receipt Hz** | How often messages arrive, measured using steady receipt time. |
| **Serialized B/s** | Serialized message bytes per second. |
| **Stamp age s (est.)** | Estimated age from the message timestamp when the clocks are comparable. A dash means no estimate is shown. |
| **Status** | **live** means samples are arriving. **waiting for data** means Vitals has yet to observe samples. **no-pub** means no publisher was discovered for that topic. |
| **Node Resources** | CPU usage and resident memory (RSS) for the nodes listed below the table. |

## Troubleshooting

- If an expected continuous stream says **waiting for data**, check whether its publisher is running and whether the simulator is paused. Open [Topics](nodes-topics-services.md) to check discovery and try Echo.
- If an event-driven topic is waiting, trigger the event in simulation and check again. For example, a planned-path topic may wait until a plan is displayed.
- If an expected stream says **no-pub**, confirm the publisher started and check the ROS connection, namespace, and topic name.
- If stamp age looks implausible, check whether the publisher and workbench share the expected clock. Use [Live Inspector](live-inspector.md) to examine individual messages.

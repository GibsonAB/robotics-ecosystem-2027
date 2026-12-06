# Split View and docking

Split View places multiple workbench panels in the same window. Docking brings a compatible external application window into a pane.

## Arrange workbench panels

1. Open a panel such as **Halo**.
2. Open **Split View**, select **Live Inspector** under **Panel**, then choose **Open Below** or **Open to the Right**. These options are also available from the sidebar context menu.
3. Drag the divider to resize the panes. Use a pane's close button to remove it from the layout.

## Dock an external window

1. Start MuJoCo or another compatible external app.
2. Open **Split View** and select **Dock Window or Link…**.

![Split View menu with the Dock Window or Link action highlighted](images/halo-split-menu.webp)

3. In **External pane**, select the running window and click **Dock selected**, or drag it to the drop area.

![External pane with the OpenArm MuJoCo window selected in the X11 and XWayland window list](images/openarm-window-picker.webp)

4. Resize the pane to check that the external window redraws inside it. Use **Undock** to return it to its own window.

![Halo beside the running OpenArm scene in docked MuJoCo with the Undock button visible](images/openarm-docked-mujoco.webp)

*OpenArm is running in docked MuJoCo. You can also add [Live Inspector](live-inspector.md#plot-an-openarm-joint) under Halo.*

## Troubleshooting

- If the window is missing from the picker, make sure it is open and select **Refresh**. The screenshot shows the X11/XWayland window picker. Check the release notes for supported display sessions.
- If the docked window does not take input, select **Focus**. If it does not redraw correctly, try resizing or undocking it and using it in a separate window.

Split View can also open a web link in an external pane.

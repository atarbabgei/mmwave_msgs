# mmwave_msgs

ROS 2 messages for the raw samples of FMCW radars.

| Message | Topic | What |
|---|---|---|
| [`RawFrame`](msg/RawFrame.msg) | `/radar_0/raw` | one frame of samples, real or complex (I/Q) |
| [`RadarInfo`](msg/RadarInfo.msg) | `/radar_0/info` | the chirp, and the virtual array: channel, time, position and calibration of each element |

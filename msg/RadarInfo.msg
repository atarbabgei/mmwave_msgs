# Chirp and virtual array of a radar. Latched, and repeated every second. SI units.
#
# Sample s of loop l and element e, for a target at range R, speed v (positive: moving away)
# and unit direction u, is A * exp(j * phase), or A * cos(phase) for real samples:
#   phase = 2 pi * f * path / c + element_phase_shift_rad[e] * l + constant
#   f     = start_frequency_hz + sweep_slope_hz_per_s * s / sample_rate_hz
#   path  = 2 * (R + v * t) - dot(element_position[e], u)
#   t     = l * loop_period_s + element_time_s[e] + s / sample_rate_hz

std_msgs/Header header       # frame_id: x forward, y left, z up

string device
string config                # firmware and settings, for people

# Chirp
float64 start_frequency_hz   # at the first sample
float64 sweep_slope_hz_per_s # negative: falling chirp
float64 sample_rate_hz
float64 loop_period_s
float64 frame_period_s

# Virtual array, one entry per element
uint16[] element_channel                  # index into RawFrame's channels
float32[] element_time_s                  # loop start to first sample
geometry_msgs/Point32[] element_position  # transmitter + receiver position
float32[] element_calibration             # complex factors as real, imaginary; empty: none
float32[] element_phase_shift_rad         # added per loop; empty: none
float32 range_bias_m                      # subtract from every range

float32 azimuth_fov_rad      # edge to edge; 0: unknown
float32 elevation_fov_rad

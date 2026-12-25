# One frame of raw ADC samples. RadarInfo describes them.

std_msgs/Header header    # stamp: start of the frame
uint32 frame_number       # lost frames count too

uint16 num_loops
uint16 num_channels       # receivers x chirps per loop
uint16 samples_per_chirp

# Which part of the range FFT holds targets. The image band is the side of negative
# frequencies: only noise and interference, no targets.
uint8 sample_format
uint8 REAL=0              # real samples: targets in the first half
uint8 COMPLEX_1X=1        # I/Q, image band filtered out: targets in all of it
uint8 COMPLEX_2X=2        # I/Q, image band kept: targets in the first half

int16[] data              # [loop][channel][sample], I/Q samples as real, imaginary

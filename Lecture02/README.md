### Nyquist Analysis

According to the Nyquist Sampling Theorem:

**Sampling frequency ≥ 2 × Maximum signal frequency**

Substituting the signal frequency:

**Sampling frequency ≥ 2 × 10 Hz**

**Minimum theoretical sampling frequency = 20 Hz**

Therefore, the minimum theoretical sampling frequency is **20 Hz**.

1. Which sampling frequencies satisfy the Nyquist criterion?

The sampling frequencies 20 Hz, 25 Hz, 50 Hz, and 100 Hz satisfy the theoretical Nyquist criterion. The 15 Hz sampling frequency does not satisfy it.

2. Is sampling exactly at the Nyquist rate recommended in practice?

No. Although sampling at exactly the Nyquist rate satisfies the theoretical requirement, it is not generally recommended in practical engineering systems. Real measurements may contain noise and unexpected higher-frequency components. Therefore, a higher sampling frequency and an appropriate anti-aliasing filter provide a more reliable measurement system.

### Aliasing Discussion

Aliasing occurs at a sampling frequency of 15 Hz because it is below the theoretical Nyquist minimum of 20 Hz for the original 10 Hz signal. At this sampling frequency, the original signal can appear to have a different frequency.

Aliasing occurs when the sampling frequency is insufficient to represent the highest frequency component of a signal correctly. In this experiment, the 20 Hz sampling frequency meets the theoretical Nyquist limit, but it produces only two samples per cycle. For the selected sine wave, all sampled points fall at zero crossings.

I recommend 100 Hz for this experiment. It provides ten samples per cycle and a more detailed representation of the original signal. Although it requires more data storage and processing than lower sampling frequencies, it offers better measurement detail and robustness for this particular experiment.

## AI Usage and Verification

**AI Tool Used:**

ChatGPT

**Prompt(s):**

1. Explain sampling frequency and sampling period using simple examples.
2. Explain the Nyquist Sampling Theorem for a 10 Hz sine wave.
3. Explain aliasing when sampling a 10 Hz signal at 15 Hz.
4. Help me understand MATLAB code for sampling a sine wave at different frequencies.

**Summary of AI Response:**

ChatGPT explained the relationship between sampling frequency and sampling period, the Nyquist criterion, and aliasing. It also provided MATLAB code examples for generating sampled signals and comparing them with the original signal.

**What I Modified:**

I followed the explanations step by step, used the MATLAB examples in my assignment script, and examined the plots to understand the differences between sampling frequencies.

**How I Verified the Results:**

I checked the minimum theoretical sampling frequency using the Nyquist calculation (2 × 10 Hz = 20 Hz). I also ran the MATLAB script and compared the sampled points with the original signal at all five sampling frequencies. The plots helped me identify the behavior at 15 Hz and 20 Hz and observe the improved waveform representation at higher sampling frequencies.

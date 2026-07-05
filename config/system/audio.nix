# Audio stack.
#
# PipeWire is the modern Linux audio server. It replaces PulseAudio and JACK
# while providing compatibility layers for both.
{ ... }:

{
  # Realtime scheduling for low-latency audio processing.
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;           # ALSA compatibility for native applications.
    alsa.support32Bit = true;     # ALSA compatibility for 32-bit apps (e.g. games).
    pulse.enable = true;          # PulseAudio compatibility layer.
    jack.enable = true;           # JACK compatibility for pro-audio apps.
  };
}

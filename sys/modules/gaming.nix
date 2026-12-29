{
  # Performance mode.
  # Games can request faster settings only while they run.
  programs.gamemode = {
    # Idle helper.
    # Nothing changes during ordinary desktop use.
    enable = true; # NOTE: GameMode switches the CPU governor to `performance` during gameplay.

    # Daemon preferences.
    # Changes from stock values, saved into gamemode.ini.
    settings.general = {
      # Scheduling priority.
      # Gives running games more CPU time.
      renice = 10;

      # Screen blanking.
      # No locker exists to hold back.
      inhibit_screensaver = 0; # NOTE: No screen saver is used, so `inhibit_screensaver` remains disabled.

      # Lock penalty.
      # One program cannot stall others this way.
      disable_splitlock = 0; # NOTE: The `kernel.split_lock_mitigate` mitigation remains active during gameplay.
    };
  };
}

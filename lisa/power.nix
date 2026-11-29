


{ config, pkgs, ... } : {

    # powerManagement.cpuFreqGovernor = "performance";   
    
    services.auto-cpufreq = {
        enable = true;
        settings = {
            battery = {
                governor = "powersave";
                turbo = "never";
            };
            charger = {
                governor = "performance";
                turbo = "auto";
            };
        };
    };
    # to check cpu frequency governor per core
    # cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor

}

new_project \
         -name {Top} \
         -location {C:\PF_SoC_Discovery_kit_lab_2023.2\PF_SoC\designer\Top\Top_fp} \
         -mode {chain} \
         -connect_programmers {FALSE}
add_actel_device \
         -device {MPFS095T} \
         -name {MPFS095T}
enable_device \
         -name {MPFS095T} \
         -enable {TRUE}
save_project
close_project

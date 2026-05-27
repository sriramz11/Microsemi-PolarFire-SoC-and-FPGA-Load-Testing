set_device \
    -family  PolarFireSoC \
    -die     PA5SOC095T \
    -package fcsg325 \
    -speed   -1 \
    -tempr   {EXT} \
    -voltr   {EXT}
set_def {VOLTAGE} {1.0}
set_def {VCCI_1.2_VOLTR} {EXT}
set_def {VCCI_1.5_VOLTR} {EXT}
set_def {VCCI_1.8_VOLTR} {EXT}
set_def {VCCI_2.5_VOLTR} {EXT}
set_def {VCCI_3.3_VOLTR} {EXT}
set_def {GUI_PROJECT_PATH} {C:\Microschip_Prj\2025\prj1\Shift32\Shift32.prjx}
set_def {GUI_PROJECT_DIR} {C:\Microschip_Prj\2025\prj1\Shift32}
set_def USE_CONSTRAINTS_FLOW 1
set_name shift_reg32
set_workdir {C:\Microschip_Prj\2025\prj1\Shift32\designer\shift_reg32}
set_design_state post_layout
set_operating_conditions -name slow_lv_lt
set_operating_conditions -name fast_hv_lt
set_operating_conditions -name slow_lv_ht

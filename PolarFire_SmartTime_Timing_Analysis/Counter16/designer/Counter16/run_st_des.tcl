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
set_def {GUI_PROJECT_PATH} {C:\Microchip_Prj\Counter16\Counter16\Counter16.prjx}
set_def {GUI_PROJECT_DIR} {C:\Microchip_Prj\Counter16\Counter16}
set_def USE_CONSTRAINTS_FLOW 1
set_name Counter16
set_workdir {C:\Microchip_Prj\Counter16\Counter16\designer\Counter16}
set_design_state post_layout
set_operating_conditions -name slow_lv_lt
set_operating_conditions -name fast_hv_lt
set_operating_conditions -name slow_lv_ht

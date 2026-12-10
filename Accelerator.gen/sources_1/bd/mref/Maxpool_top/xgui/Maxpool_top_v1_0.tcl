# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "Max_M" -parent ${Page_0}
  ipgui::add_param $IPINST -name "Max_N" -parent ${Page_0}
  ipgui::add_param $IPINST -name "Max_S" -parent ${Page_0}


}

proc update_PARAM_VALUE.Max_M { PARAM_VALUE.Max_M } {
	# Procedure called to update Max_M when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.Max_M { PARAM_VALUE.Max_M } {
	# Procedure called to validate Max_M
	return true
}

proc update_PARAM_VALUE.Max_N { PARAM_VALUE.Max_N } {
	# Procedure called to update Max_N when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.Max_N { PARAM_VALUE.Max_N } {
	# Procedure called to validate Max_N
	return true
}

proc update_PARAM_VALUE.Max_S { PARAM_VALUE.Max_S } {
	# Procedure called to update Max_S when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.Max_S { PARAM_VALUE.Max_S } {
	# Procedure called to validate Max_S
	return true
}


proc update_MODELPARAM_VALUE.Max_M { MODELPARAM_VALUE.Max_M PARAM_VALUE.Max_M } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.Max_M}] ${MODELPARAM_VALUE.Max_M}
}

proc update_MODELPARAM_VALUE.Max_N { MODELPARAM_VALUE.Max_N PARAM_VALUE.Max_N } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.Max_N}] ${MODELPARAM_VALUE.Max_N}
}

proc update_MODELPARAM_VALUE.Max_S { MODELPARAM_VALUE.Max_S PARAM_VALUE.Max_S } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.Max_S}] ${MODELPARAM_VALUE.Max_S}
}


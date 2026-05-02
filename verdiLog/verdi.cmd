verdiSetActWin -dock widgetDock_<Message>
simSetSimulator "-vcssv" -exec "/home/st27/HW4/simv" -args
debImport "-dbdir" "/home/st27/HW4/simv.daidir"
debLoadSimResult /home/st27/HW4/waves.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcHBSelect "top.t1" -win $_nTrace1
srcSetScope "top.t1" -delim "." -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top.t1" -win $_nTrace1
srcSignalViewExpand "top.t1.expected_assoc\[8:0\]"
verdiSetActWin -dock widgetDock_<Signal_List>
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top.dut.intf" -win $_nTrace1
srcHBSelect "top.dut.intf" -win $_nTrace1
srcSetScope "top.dut.intf" -delim "." -win $_nTrace1
srcHBSelect "top.dut.intf" -win $_nTrace1
srcHBSelect "top.intf.DUT" -win $_nTrace1
srcSetScope "top.intf.DUT" -delim "." -win $_nTrace1
srcHBSelect "top.intf.DUT" -win $_nTrace1
srcHBSelect "top.dut.intf" -win $_nTrace1
srcSetScope "top.dut.intf" -delim "." -win $_nTrace1
srcHBSelect "top.dut.intf" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "top.dut.intf.address\[15:0\]"
srcSignalViewSelect "top.dut.intf.data_out\[8:0\]"
srcSignalViewSelect "top.dut.intf.clk" "top.dut.intf.write" "top.dut.intf.read" \
           "top.dut.intf.data_in\[7:0\]" "top.dut.intf.address\[15:0\]" \
           "top.dut.intf.data_out\[8:0\]"
srcSignalViewSelect "top.dut.intf.clk" "top.dut.intf.write" "top.dut.intf.read" \
           "top.dut.intf.data_in\[7:0\]" "top.dut.intf.address\[15:0\]" \
           "top.dut.intf.data_out\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvZoomOut -win $_nWave2
verdiSetActWin -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2

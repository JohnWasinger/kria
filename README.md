
## KR260 Target Notes

**Vivado project:**
- `fpga/build_scripts/build_kr260_proj.tcl` creates a Vivado project for the Kria K26 SOM used on KR260.
- It attempts to set the KRIA K26 board part (`xilinx.com:kria_k26:part0:1.2`) if installed; otherwise it uses a fallback device part and continues.
- Add or modify IP and address map as needed, then export the hardware (XSA).

**Constraints:**
- `fpga/constraints/kr260_pins.xdc` provides a template. Internal PL clock (`clk`) can be driven from PS FCLK. If you wire external sensor pins, replace `TODO_*` PACKAGE_PIN entries to match your carrier header.

**Device-tree overlay (Linux on KR260):**
- `docs/kr260_device_tree_overlay.dts` adds:
  - A `generic-uio` node for the ISP register block at `0xA0000000` (64 KiB).
  - An example `axi-dma` node at `0xA0010000` with placeholder interrupts.
- After generating the bitstream and XSA, adjust base addresses/IRQs to match your Vivado address map, then build the overlay with `dtc` and load it (e.g., `/boot/overlays`).

**Build steps (summary):**
```bash
# In Vivado tcl shell
cd fpga/build_scripts
vivado -mode batch -source build_kr260_proj.tcl

# On Linux rootfs for KR260 (after deploying bitstream & XSA-based platform):
dtc -@ -I dts -O dtb -o /lib/firmware/kr260_isp.dtbo docs/kr260_device_tree_overlay.dts
echo kr260_isp.dtbo > /sys/kernel/config/device-tree/overlays/isp/path
```

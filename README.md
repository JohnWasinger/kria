# Kria Vision Demo Project

This project demonstrates a simplified FPGA image signal processing (ISP) pipeline implemented in VHDL for a Xilinx Kria SOM, with a Django-based web dashboard for control and monitoring.

## Features

- **FPGA VHDL Components:**
  - `top.vhd`: Top-level module connecting all pipeline components.
  - `sensor_if.vhd`: Interface for CMOS sensor data (parallel or simulated).
  - `isp_pipeline.vhd`: Simple image processing pipeline (demosaic, color correction, gain).
  - `axi_stream_bridge.vhd`: AXI4-Stream FIFO bridge.
  - `streamer.vhd`: Packetizes processed frames for Ethernet/USB streaming.
  - `tb_top.vhd`: Testbench generating synthetic input data.

- **Python/Django Components:**
  - `fpga_registers.py`: Access FPGA register map from Python.
  - `udp_receiver.py`: Listens to FPGA stream and converts to MJPEG for web view.
  - Django app with:
    - `views.py`: Dashboard page and control endpoints.
    - `models.py`: Example database model for sensor configurations.
    - `urls.py`: Routes for Django web app.

## Running the Demo

1. **FPGA Simulation:**
   - Use Vivado or GHDL to simulate `tb_top.vhd` and generate output frames (`.ppm`).
   - This simulates the ISP pipeline output.

2. **Web Dashboard (Simulation Mode):**
   ```bash
   cd sw/django_dashboard
   python3 manage.py runserver 0.0.0.0:8000
   ```
   - Visit `http://localhost:8000` to view the dashboard.

3. **UDP Streamer (Simulation Mode):**
   ```bash
   python3 sw/streamer/udp_receiver.py
   ```

## Directory Structure

```
kria_vision_demo/
├─ fpga/src/                # VHDL source files
├─ sw/django_dashboard/     # Django web app
├─ sw/streamer/              # UDP receiver / MJPEG streamer
├─ sw/fpga_registers.py     # FPGA register access
└─ README.md                # This documentation
```

## Notes

- This is a demonstration project for showcasing embedded vision skills on FPGA + Django stack.
- The ISP stages are simplified for simulation and can be extended for real image processing.
- For actual Kria SOM hardware, replace simulation sources with MIPI-CSI2 or real sensor interface IPs.


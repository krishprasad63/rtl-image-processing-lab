# Line Buffer

## Overview

A line buffer is a fundamental building block in FPGA and ASIC image-processing pipelines. It stores one complete image row and outputs pixels delayed by exactly one row width.

This module is commonly used before:

- 3×3 Sliding Window Generators
- Convolution Filters
- Averaging Filters
- Gaussian Blur
- Sobel Edge Detection
- Sharpening Filters

---

## Objective

Store one complete image row and provide access to pixels from the previous row while new pixels from the current row are being received.

For an image width of 5 pixels:

### Input Stream

```text
10 20 30 40 50
60 70 80 90 100
```

### Output Stream

```text
10 20 30 40 50
```

### Mapping

```text
Input   Output

60  ->   10
70  ->   20
80  ->   30
90  ->   40
100 ->   50
```

The output pixel corresponds to the pixel received exactly one image row earlier.

---

## Architecture

```text
Pixel Stream
      |
      v
+--------------+
| Line Buffer  |
+--------------+
      |
      v
Delayed Pixel Stream
```

Internally, the module uses:

- Memory array (`buffer`)
- Circular write pointer (`wr_ptr`)
- Row-filled flag (`row_filled`)

---

## Parameters

| Parameter | Description |
|------------|------------|
| DATA_WIDTH | Pixel width in bits |
| IMAGE_WIDTH | Number of pixels in one image row |

Default configuration:

```verilog
DATA_WIDTH = 8
IMAGE_WIDTH = 5
```

---

## Interface

### Inputs

| Signal | Description |
|----------|-------------|
| clk | System clock |
| rst_n | Active-low reset |
| pixel_in | Incoming pixel |
| pixel_valid | Indicates valid input pixel |

### Outputs

| Signal | Description |
|----------|-------------|
| pixel_out | Pixel delayed by one row |
| pixel_out_valid | Indicates valid delayed pixel |

---

## Simulation Result

Expected output:

```text
ROW_DELAY_OUTPUT=10
ROW_DELAY_OUTPUT=20
ROW_DELAY_OUTPUT=30
ROW_DELAY_OUTPUT=40
ROW_DELAY_OUTPUT=50
```

This confirms that the line buffer correctly stores one complete image row and outputs pixels delayed by exactly `IMAGE_WIDTH` clock cycles.

---

## Role in Image Processing Pipeline

```text
Dual-Port RAM
      |
      v
Pixel Streamer
      |
      v
Line Buffer
      |
      v
3x3 Sliding Window Generator
      |
      v
Image Filter
```

The line buffer enables simultaneous access to pixels from different image rows, making neighborhood-based image processing possible.

---

## Files

```text
0111_line_buffer/
├── line_buffer.v
├── tb_line_buffer.v
├── simulation_waveform.png
└── README.md
```

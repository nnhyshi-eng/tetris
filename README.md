# Tetris

A full hardware implementation of **Tetris** written in SystemVerilog for the **Intel DE1-SoC (Cyclone V)** FPGA, driving a **640x480 VGA** display. The game runs on a 10x20 block grid (16x16 pixels per block) backed by a 200x3 two-port RAM, featuring all 7 colored tetrominoes, clockwise pivot rotation, real-time collision detection, automatic line clearing with gravity shifting, and 7-segment score tracking.

## Key Features
* **Hierarchical Controller/Datapath Architecture (`game_control`):** Coordinates piece spawning, 0.5 s gravity ticks (25M cycles at 50 MHz), user movement/rotation, piece locking, line-clear handshaking, and game-over detection.
* **Multi-Cycle Collision Engine (`collision`):** Iterates through all 4 squares of the active tetromino using a combinational `shape_lookup` ROM table, checking board boundaries and querying the 200x3 RAM (with a 1-cycle read wait state) before committing any move or rotation.
* **Line-Clearing & Gravity Engine (`clear_line`):** Scans the board bottom-up (row 19 to row 0) to detect filled rows, shifts upper rows downward in RAM, clears the top row, and pulses `score_tick`.
* **Two-Port 200x3 Board RAM (`RAM 200x3`):** Stores the 10x20 board state (3-bit color encoding for 7 shapes + empty) using Port A for game logic read/write and Port B for continuous VGA rendering—saving massive memory compared to a full-frame pixel buffer.
* **Real-Time VGA Renderer (`Draw` & `Video_driver`):** Scales 640x480 VGA scan coordinates down by 16x16 to the 10x20 grid, rendering 8-bit color with priority logic for win (green) and game-over (red) screens, the active falling piece, locked RAM blocks, and the white game border.
* **Input Conditioning (`meta_stability` & `pulse`):** 2-FF metastability synchronizers and single-cycle rising-edge pulse generators on `KEY[3:0]` ensure crisp single-step movement per button press.

## System Architecture

**DE1-SoC Top-Level Block Diagram**
![DE1-SoC Top-Level Block Diagram](docs/top_level_diagram.png)

**`game_control` Subsystem Architecture**
![Game Control Block Diagram](docs/game_control_diagram.png)

**`game_control` ASMD Chart**
![Game Control ASMD Chart](docs/game_control_asmd.png)

### Hardware I/O Mapping (`DE1-SoC`)
| Signal | Pin / Resource | Direction | Description |
| :--- | :--- | :--- | :--- |
| `clk` | `CLOCK_50` | Input | 50 MHz system clock |
| `reset` | `SW[9]` | Input | Clears RAM board and starts a new game |
| `btn_left` / `btn_right` | `KEY[3]` / `KEY[2]` | Input | Synchronized, single-pulse horizontal movement |
| `btn_rotate` | `KEY[1]` | Input | Clockwise rotation around piece pivot |
| `btn_down` | `KEY[0]` | Input | Soft drop / speed up falling |
| `HEX1`–`HEX0` | On-board 7-Seg | Output | Displays score (`00`–`10` cleared lines; 10 lines wins) |
| `VGA_*` | VGA Driver | Output | 640x480 8-bit color display output |

## Verification (ModelSim)

Each controller, datapath, and peripheral module (`game_control`, `collision`, `clear_line`, `Draw`, and `score_counter`) was independently verified in ModelSim:

* **Game Control FSM (`game_control_controller`):** Verified board-clear and spawn sequence, safe move acceptance, wall-collision rejection, floor placement (4-block RAM write), line-clear handshaking, and `s_game_over` transition.
  ![Game Control Controller Waveform](docs/game_control_waveform.png)

* **VGA Renderer (`Draw`):** Verified 640x480-to-10x20 coordinate scaling, white border rendering, locked RAM block color lookup, active falling-piece priority over empty RAM, game-over (red) and win (green) screen overrides, and `video_on` blanking.
  ![Draw Module Waveform](docs/draw_waveform.png)

## Synthesis Results (Quartus Prime)
| Resource | Usage |
| :--- | :--- |
| **Target Device** | Cyclone V (`5CSEMA5F31C6`) |
| **Logic Utilization (ALMs)** | 317 / 32,070 (< 1 %) |
| **Total Registers** | 259 |
| **Total Block Memory Bits** | 600 / 4,065,280 (< 1 %) |
| **Total PLLs** | 1 / 6 (17 %) |
| **Total Pins** | 96 / 457 (21 %) |

## Repository Structure
```text
├── rtl/    # Synthesizable SystemVerilog modules (DE1_SoC, game_control*, collision*, clear_line*, Draw, shape_lookup, score_counter, meta_stability, pulse, RAM)
├── tb/     # ModelSim testbenches and .do simulation scripts
└── docs/   # Block diagrams, ASMD chart, and ModelSim waveforms

# FPGA 经典工程：LED 旋转灯 + Blink 示例

这是一个小型、可运行的 FPGA 经典工程示例，包含：

- 一个基于计数器的 `blink` 模块（可调速）
- `top` 顶层模块：使用 `blink` 产生节拍并驱动 8 个 LED 的循环移位（旋转灯/跑马灯）
- 仿真测试台（Icarus Verilog）用于快速验证行为
- 示例约束文件（针对 iCE40 系列的 `.pcf`）以及一个通用 `Makefile`（包含 synthesis / place-and-route 的示例命令，需在本机安装 open-source 工具链）

目标：帮助你快速在本地仿真并理解经典的 LED Blink / Runner 工程，随后可在真实板子上合成。

目录结构
```
fpga-classic/
  src/
    blink.v        # 计数器/翻转输出模块
    top.v          # 顶层模块：驱动 8 个 LED 的旋转灯
  tb/
    blink_tb.v     # 仿真测试台
  constraints/
    icebreaker.pcf # 示例引脚约束 (iCE40-基板)
  Makefile
  README.md
```

快速开始 — 仿真（推荐）

你可以在 Linux 下用 Icarus Verilog 运行仿真：

```bash
cd fpga-classic
make sim
```

或者手动：

```bash
iverilog -g2012 -o tb.vvp tb/blink_tb.v src/blink.v src/top.v
vvp tb.vvp
```

仿真会生成 VCD 波形文件 `waves.vcd`（可用 `gtkwave` 查看）并在终端打印 LED 状态快照。

合成 / 布局（使用 open-source iCE40 工具链）

如果你使用 Lattice iCE40 板（例如 IceBreaker / UPduino 等），并已安装 `yosys`, `nextpnr-ice40`, `icepack`/`icetime`：

```bash
make build-ice40
```

（Makefile 中包含具体的 yosys/nextpnr/icepack 命令示例；请根据你的板子更改 `constraints/*.pcf`）

注意：合成与打包命令需要本机安装相应工具链，本示例只是提供参考脚本。

接下来

- 想要我为特定开发板（例如 TinyFPGA BX、IceBreaker、OrangeCrab）调整 `pcf` 约束并生成可烧录的 bitstream 吗？
- 或者我可以把这个工程扩展成带串口控制的 LED 控制器 / VGA 测试图样等。请选择下一步。
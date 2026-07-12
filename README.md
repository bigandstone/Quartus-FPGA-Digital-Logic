# Quartus FPGA 数字逻辑课程设计

Altera Cyclone IV FPGA 学习项目，从基本组合逻辑到复杂时序系统的完整学习路线。

## 学习路线

```
加法器 → 译码器 → 乘累加器 → 七段译码器
→ LED 驱动 → 数码管扫描 → RAM 读取 → 流水线乘法器
→ 综合设计：计时器记录仪
```

## 项目详情

### 1. Lesson_adder — 全加器

- **语言**：Verilog
- **功能**：1 位全加器 `{cout,sum} = a + b + cin`
- **验证**：穷举 8 种输入组合
- **器件**：Cyclone IV

### 2. Lesson_decoder2x4 — 2-4 译码器

- **语言**：Verilog
- **功能**：2 位输入 → 4 位 one-hot 输出，低有效使能
- **器件**：Cyclone IV

### 3. Lesson_mul — 乘累加器 (MAC)

- **语言**：Verilog（Synopsys DesignWare DW02_mac）
- **功能**：`MAC = A × B + C`，8 位 × 8 位 → 16 位结果
- **支持**：有符号/无符号模式（TC 参数）

### 4. Lesson_seg_decoder — BCD→7 段译码器

- **语言**：Verilog
- **功能**：4 位 BCD → 8 位共阳极段码（低有效）
- **器件**：Cyclone IV GX (EP4CGX15BF14A7)

### 5. lesson4 — 译码器 + LED 驱动

- **语言**：Verilog
- **功能**：显示 "8" 在 6 位数码管 + LED 输出二进制模式
- **器件**：Cyclone IV E (EP4CE6E22C8)

### 6. Lesson5 — 6 位数码管动态扫描

- **语言**：Verilog
- **模块**：`debounce`（3 级 FF 同步） + `seg_scan`（50Hz 扫描） + `seg_decoder`
- **功能**：显示 "902017"，含按键消抖
- **器件**：Cyclone IV E

### 7. Lesson_6 — RAM 读取显示

- **语言**：Verilog
- **模块**：`PLL`（50MHz→100kHz） + `RAM2`（双口 RAM） + `ram_read` + `key_filter` + 数码管
- **功能**：按键触发读取 RAM 中预存数据并显示
- **器件**：Cyclone IV E

### 8. Chapter9homework — 流水线乘法器 + RAM

- **语言**：原理图 (BDF) + LPM 宏功能
- **模块**：`lpm_mult`（8×8 流水线）、`altsyncram`（双口 16×32）
- **功能**：相乘结果存入 RAM，支持读写寻址
- **器件**：Cyclone IV E (EP4CE115F29C7)

### 9. timer_with_record — 计时器记录仪（综合设计）

#### 功能

4 按键 + 6 位数码管：

| 按键 | 功能 |
|------|------|
| KEY1 | 计时复位 → 00:00.0 |
| KEY2 | 暂停/继续 |
| KEY3 | 记录当前时间到 RAM（最多 5 组） |
| KEY4 | 回放存储记录 |

#### 模块架构

```
PLL (50MHz→100kHz)
  → cnt (10Hz BCD 计时器，MM:SS:ms)
  → key_filter (20ms 消抖 × 4)
  → ram_write / ram_read (双口 RAM 32×8)
  → addr_mux / data_mux (读写地址和数据显示选择)
  → seg_scan (500Hz 6 位扫描)
  → seg_decoder (BCD→7 段)
```

#### 引脚分配

| 信号 | 引脚 | 功能 |
|------|------|------|
| sys_clk | PIN_23 | 50MHz 晶振 |
| key_1~4 | PIN_32/34/39/43 | 按键输入 |
| seg_sel[5:0] | PIN_1/2/3/129/132/133 | 数码管位选（低有效） |
| seg_data[7:0] | PIN_135~142 | 段码 (a~g, dp) |

#### 存储结构

RAM 5 组记录，每组 6 字节：十_分 + 个_分 + 十_秒 + 个_秒 + 百分秒 + 记录索引

## 开发环境

| 工具 | 版本 |
|------|------|
| Quartus II | 13.1 SP1 |
| 仿真 | ModelSim-Altera |
| 语言 | Verilog HDL + BDF 原理图 |
| 目标器件 | Cyclone IV E / GX |

## 使用

用 Quartus II 13.1 打开 `.qpf` 文件，编译后下载 `.sof` 到目标板。

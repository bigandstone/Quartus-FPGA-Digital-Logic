# Quartus FPGA 数字逻辑设计

Altera Cyclone IV FPGA 学习项目，从加法器到综合计时器。

## 项目列表

| 项目 | 内容 |
|------|------|
| `Lesson_adder` | 1位全加器 |
| `Lesson_decoder2x4` | 2-4 译码器 |
| `Lesson_mul` | 乘累加器 MAC (Synopsys DW) |
| `Lesson_seg_decoder` | BCD→7段译码器 |
| `lesson4` | 译码器 + LED 驱动 |
| `Lesson5` | 6位数码管动态扫描 + 按键消抖 |
| `Lesson_6` | PLL + RAM 读取 + 数码管显示 |
| `Chapter9homework` | 流水线乘法器 + 双口 RAM |
| `timer_with_record` | **综合设计**：计时器带记录功能 |

## 综合设计：计时器记录仪

4 按键 + 6 位数码管，功能：
- **KEY1** 复位计时
- **KEY2** 暂停/继续
- **KEY3** 存储当前时间到 RAM（最多 5 组）
- **KEY4** 回放存储记录

硬件：Cyclone IV E (EP4CE6E22C8)，50MHz 晶振，用 Quartus II 13.1 开发。

## 使用

用 Quartus II 13.1 打开任意 `.qpf` 文件，编译下载 `.sof` 即可。

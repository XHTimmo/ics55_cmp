# ICS55 CMP · 可选迟滞比较器 · 0.1.0

`ics55_cmp` 为 3.0–3.6 V 模拟域提供连续时间比较器。可单独实例化，或通过 [comparator.py](comparator.py) 将核心展开到另一个 AnalogLib 电路中。[八档 PVD](https://github.com/XHTimmo/ics55_ecos_pvd) 使用了后一种方式，并单独调整了正反馈强度。

[SPICE](views/ics55_cmp.sp) · [Xschem 原理图](views/xschem/ics55_cmp.sch) · [符号](views/xschem/ics55_cmp.sym) · [综合黑盒](rtl/ics55_cmp.v) · [毫伏行为模型](rtl/ics55_cmp_mv.sv)

## 接口

```spice
.include views/ics55_cmp.sp
* Enable comparison and internal hysteresis. Load = 100 fF.
Xcmp avdd 0 vp vn avdd avdd decision ics55_cmp
Cout decision 0 100f
```

端口顺序为 `vdd g inp inn en hys out`。`en` 高有效，关闭后 `out` 拉低。输入差值 `inp − inn` 上升越过门限时输出高，下降越过另一门限后输出低。`hys=1` 打开正反馈。`hys=0` 时仍有有限传输延时导致的动态回差。建议只在禁用期间更改迟滞设置。输入、输出及控制均在模拟电源域，连接低压数字逻辑需电平转换和同步。

设计使用 PMOS 输入差分对、NMOS 镜像负载和三级反相缓冲。源端开关选择弱反馈支路，减小翻转对高阻节点的电荷注入。输入对与镜像负载采用 ABBA 顺序放置。`ics55_cmp_mv` 只表达使能、极性和理想 ±5 mV 迟滞；未模拟门限失配、过驱动相关延时或噪声。

## 验证与边界

| 记录 | 结果 |
|---|---|
| [工艺、电压、温度](reports/pvt.csv) | 180 组通过。关闭反馈时测得动态回差 0.669–1.002 mV，打开后 7.309–12.462 mV。最大延时 710.2 ns，采样静态电流最高 13.16 µA，禁用电流最高约 0.95 nA |
| [局部失配](reports/mc.csv) | 128 组 TT、3.3 V、27 °C、1.0 V 共模、反馈开启。动态门限中点 −2.514 至 +2.403 mV |
| [后仿](reports/post.csv) | 五个互连角、两档反馈共 10 组。TT、3.3 V、27 °C、1.0 V 共模，最慢约 461 ns |
| [版图](reports/physical.json) | 198 × 179 µm，36 个器件、24 个网络、7 个 MET4 引脚。社区块级 DRC 629 条、天线 28 条、ERC 均无标记，LVS 匹配 |

扫描覆盖 TT/FF/SS/FNSP/SNFP，3.0/3.6 V，−40/27/125 °C，参考输入 0.6/1.0/1.4 V。负载 100 fF，斜坡 ±20 mV、0.1 mV/µs，取输出半电源交点。延时使用 ±40 mV 之间的 10 ns 阶跃。电流在稳定窗口采样。每条轨迹还检查禁用和恢复，拒绝多余或缺失的边沿。项目筛选限值为门限中点绝对值 ≤10 mV，关闭反馈时动态回差绝对值 ≤2 mV，开启时 2–20 mV，延时 <1 µs，静态电流 <25 µA，禁用电流 <100 nA。

前仿使用 ngspice 44.2 社区适配模型。存在忽略 `aigs` 等参数、KVSAT 限幅、Eta0 和 Moin 告警。局部随机失配只覆盖 MOS 和电阻，未模拟空间相关性。KPEX 完整及 1 ps 降阶网表通过器件与连接图检查，瞬态后仿使用降阶网表。未验证轨到轨输入、任意负载、宽带噪声、芯片级可靠性和硅片良率。仅供工程评估。

## 使用

从 [A-IP](https://github.com/XHTimmo/A-IP) 递归克隆。在本目录运行 `make test` 可用 Python 3.10+、GNU Make、Icarus Verilog、Yosys 和同级 AnalogLib 完成离线校验。参考 `local.mk.example` 设置社区 ICS55 环境，Python 物理依赖见 AnalogLib 的 `requirements-physical.txt`。`make -j3 JOBS=8 verify` 重建原理图、前仿、版图、物理验证、寄生提取、后仿和本地交付包。单项入口包括 `schematic`、`pvt`、`mc`、`pv`、`pex`、`post`。`monitor.mk` 和 `monitor*.py` 同时为 PVD 提供验证和打包工具。

原创公开内容采用 [Apache-2.0](LICENSE)，见 [NOTICE.md](NOTICE.md)。

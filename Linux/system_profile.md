# System Profile

| Component | Specification |
| --- | --- |
| CPU Model Name and Cores | 12 CPUs (`0-11` on NUMA node0); run `lscpu \| grep "Model name"` to confirm exact model string |
| Total RAM and Available RAM | Total: `7.6Gi`, Available: `7.0Gi` (`free -h`) |
| Primary Storage Size and Type | Virtual disk (`1T` on `sdd` mounted at `/` and `/mnt/wslg/distro`, `2G` swap on `sdc`, `disk` type in WSL2) |
| Operating System and Kernel Version | `Linux DHRUV-RATHEE 6.18.58.1-microsoft-standard-WSL2 #1 SMP PREEMPT_DYNAMIC Tue Oct 27 00:24:11 UTC 2026 x86_64 GNU/Linux` |

## Binary Number Representation

### Decimal 75 to Binary (Repeated Division by 2)

- 75 ÷ 2 = 37 remainder 1
- 37 ÷ 2 = 18 remainder 1
- 18 ÷ 2 = 9 remainder 0
- 9 ÷ 2 = 4 remainder 1
- 4 ÷ 2 = 2 remainder 0
- 2 ÷ 2 = 1 remainder 0
- 1 ÷ 2 = 0 remainder 1

Reading the remainders from bottom to top gives **`1001011`**.

### Binary `110101` to Decimal (Positional Weight Method)

- (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)
- = 32 + 16 + 0 + 4 + 0 + 1
- = 53

### Why Computers Use Binary Internally

Digital circuits reliably distinguish two stable voltage states (on/off), making base-2 binary representation simpler, faster, and more resistant to electrical noise than multi-level states.

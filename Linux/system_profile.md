# System Profile

System information collected from Ubuntu running under WSL2.

| Component | Specification |
|---|---|
| CPU model | 13th Gen Intel(R) Core(TM) i5-13450HX |
| CPU cores | 8 physical cores; 16 logical CPUs |
| Total RAM available to WSL | 7.6 GiB |
| Available RAM at time of check | 7.0 GiB |
| Storage | 1 TB WSL virtual disk; physical SSD/HDD type not reported by WSL |
| Operating system | Ubuntu 26.04.1 LTS |
| Kernel version | 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to binary

Divide by 2 and record each remainder:

```text
75 ÷ 2 = 37 remainder 1
37 ÷ 2 = 18 remainder 1
18 ÷ 2 = 9  remainder 0
9 ÷ 2  = 4  remainder 1
4 ÷ 2  = 2  remainder 0
2 ÷ 2  = 1  remainder 0
1 ÷ 2  = 0  remainder 1

```bash
{
  echo '$ ls -la ~'
  ls -la ~
  echo '$ ps aux | head -10'
  ps aux | head -10
  echo '$ df -h'
  df -h
  echo '$ free -h'
  free -h
} > Linux/commands_output.txt

git add Linux/
git commit -m "docs: add Linux system profile and command outputs"
git push
cat > Linux/system_profile.md <<'EOF'
# System Profile

System information collected from Ubuntu running under WSL2.

| Component | Specification |
|---|---|
| CPU model | 13th Gen Intel(R) Core(TM) i5-13450HX |
| CPU cores | 8 physical cores; 16 logical CPUs |
| Total RAM available to WSL | 7.6 GiB |
| Available RAM at time of check | 7.0 GiB |
| Storage | 1 TB WSL virtual disk; physical SSD/HDD type not reported by WSL |
| Operating system | Ubuntu 26.04.1 LTS |
| Kernel version | 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to binary

Divide by 2 and record each remainder:

```text
75 ÷ 2 = 37 remainder 1
37 ÷ 2 = 18 remainder 1
18 ÷ 2 = 9  remainder 0
9 ÷ 2  = 4  remainder 1
4 ÷ 2  = 2  remainder 0
2 ÷ 2  = 1  remainder 0
1 ÷ 2  = 0  remainder 1
Read the remainders from bottom to top: **75₁₀ = 1001011₂**.

### Binary 110101 to decimal

110101₂ = (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)
= 32 + 16 + 0 + 4 + 0 + 1
= 53₁₀

Computers use binary internally because their electronic circuits can represent two reliable states, often described as on and off.

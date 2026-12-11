# Kali Linux Live USB Optimization

## Hardware
- Lenovo ThinkPad 20L8S0AS00
- Intel Core i5-8350U
- 8 logical CPUs
- 15 GiB RAM
- Kali Linux Rolling
- XFCE desktop
- Non-persistent Live USB

## System Health Monitor

Script: scripts/kali-health.sh

Run:

    ./scripts/kali-health.sh

Checks:
- Available RAM
- CPU load per logical CPU
- Root filesystem usage
- Swap configuration
- Top memory-consuming processes

## Warning thresholds

RAM:
- Normal: 20% or more available
- Caution: below 20%
- Critical: below 10%

CPU load per logical CPU:
- Normal: below 1
- Caution: 1 or higher
- Critical: 2 or higher

Root filesystem:
- Normal: below 80% used
- Caution: 80% or higher
- Critical: 90% or higher

These are advisory thresholds, not guaranteed freeze predictions.

## Safety
- The monitor does not terminate processes.
- It does not change system settings.
- Hardware, drivers, graphics, and USB issues can also cause freezes.
- Save work to GitHub frequently.
- Keep independent documentation backups.

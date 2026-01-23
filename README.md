*This project has been created as part of the 42 curriculum by tsimao-g.*

# born2beroot

## Description

Born2beroot is a system administration project that introduces the fundamentals of virtualization and server configuration. The goal is to create a virtual machine under strict rules, implementing security policies, user management, and system monitoring.

### What was done

**Virtual Machine Setup:**
- Created a Debian virtual machine using VirtualBox
- Configured encrypted LVM partitions for secure disk management
- Set up a minimal installation without graphical interface

**User and Group Management:**
- Created a user with login `tsimao-g`
- Added the user to `sudo` and `user42` groups
- Configured strict sudo policies (limited retries, custom error messages, TTY required, secure path, logging)

**Password Policy:**
- Password expires every 30 days
- Minimum 2 days before password modification
- Warning 7 days before expiration
- Minimum 10 characters with uppercase, lowercase, and digits
- No more than 3 consecutive identical characters
- Password cannot contain username
- At least 7 characters different from old password

**Security Configuration:**
- Enabled and configured UFW firewall (only port 4242 open)
- Configured SSH on port 4242 (root login disabled)
- Enabled AppArmor for mandatory access control

**Monitoring Script:**
- Created `monitoring.sh` to display system information
- Configured cron job to broadcast info every 10 minutes via `wall`
- The script displays:
  - Architecture and kernel version
  - Physical and virtual CPU count
  - Memory usage (used/total with percentage)
  - Disk usage (used/total with percentage)
  - CPU load percentage
  - Last boot date and time
  - LVM status (active or not)
  - Number of established TCP connections
  - Number of logged-in users
  - Network info (IP address and MAC address)
  - Total sudo commands executed

## Project Choices

### Operating System: Debian

**Why Debian was chosen:**
- Beginner-friendly with extensive documentation
- Stable and widely used in production environments
- Large community support
- Easier package management with APT

| Debian | Rocky Linux |
|--------|-------------|
| APT package manager | DNF package manager |
| Larger software repositories | Enterprise-focused, RHEL compatible |
| More beginner-friendly | Steeper learning curve |
| Community-driven | Enterprise-oriented |
| Uses AppArmor by default | Uses SELinux by default |

### Security: AppArmor vs SELinux

| AppArmor | SELinux |
|----------|---------|
| Path-based access control | Label-based access control |
| Easier to configure and understand | More complex but more granular |
| Default on Debian/Ubuntu | Default on RHEL/Rocky/Fedora |
| Profile-based security | Policy-based security |

**Choice:** AppArmor (default with Debian, simpler configuration)

### Firewall: UFW vs firewalld

| UFW | firewalld |
|-----|-----------|
| Simplified iptables frontend | Dynamic firewall management |
| Easy syntax for basic rules | Zone-based configuration |
| Default on Debian/Ubuntu | Default on RHEL/Rocky |
| Static rule management | Runtime and permanent rules |

**Choice:** UFW (simpler syntax, well-integrated with Debian)

### Virtualization: VirtualBox vs UTM

| VirtualBox | UTM |
|------------|-----|
| Cross-platform (Windows, Linux, macOS) | macOS only (optimized for Apple Silicon) |
| More mature, feature-rich | Native ARM support on M1/M2 Macs |
| Larger community | Simpler interface |
| x86/x64 virtualization | Uses QEMU backend |

**Choice:** VirtualBox (already installed on the machine, cross-platform compatibility, widely documented)

### Main Design Choices

- **Partitioning:** LVM encrypted partitions for flexible disk management
- **Security Policies:** Strong password policy, sudo restrictions, SSH on port 4242
- **User Management:** Strict sudo group policies, user42 and sudo groups
- **Services Installed:** SSH, UFW, sudo, cron

## Instructions

### Prerequisites

- VirtualBox installed on your machine
- Debian ISO image

### Installation

1. Create a new virtual machine in VirtualBox
2. Allocate at least 1GB RAM and 8GB disk space
3. Install Debian with encrypted LVM partitions
4. Configure according to project requirements

## Resources

### Documentation
- [Debian Official Documentation](https://www.debian.org/doc/)
- [VirtualBox Manual](https://www.virtualbox.org/manual/)
- [UFW Documentation](https://help.ubuntu.com/community/UFW)
- [AppArmor Wiki](https://gitlab.com/apparmor/apparmor/-/wikis/home)
- [LVM Guide](https://wiki.debian.org/LVM)

### Tutorials
- [42 Born2beroot Guide](https://github.com/Vikingu-del/Born2beRoot/blob/main/README.md)
- [Another 42 Born2beroot Guide](https://github.com/chlimous/42-born2beroot_guide/blob/main/README.md)

### AI Usage

AI tools were used for:
- **Documentation:** Assistance in structuring and writing this README
- **Debugging:** Troubleshooting shell script syntax issues
- **Research:** Clarifying differences between technologies (Debian vs Rocky, AppArmor vs SELinux)

All code and configurations were manually implemented and tested.
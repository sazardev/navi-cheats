# navi-cheats

Personal [navi](https://github.com/denisidoro/navi) cheatsheet collection — 50+ cheatsheets, 38,000+ lines of interactive commands.

## What's Inside

### System & Package Management
| Cheatsheet | Description |
|---|---|
| `cachyos-packages.cheat` | paru, pacman, AUR, tar, gzip, zstd, xz, bzip2, zip, 7z, rsync, file management — complete CachyOS/Arch package management |
| `cachyos-system.cheat` | Systemd, Hyprland, power, processes, logs, screenshots, kitty, scheduling |
| `linux.cheat` | General Linux commands |
| `bluetooth.cheat` | Bluetooth management |
| `nmcli.cheat` | NetworkManager CLI |
| `wayland-tools.cheat` | Wayland utilities |
| `dns.cheat` | DNS tools |

### Security & Hacking
| Cheatsheet | Description |
|---|---|
| `security-hacking.cheat` | nmap, masscan, rustscan, gobuster, ffuf, nikto, sqlmap, hydra, john, hashcat, wireshark, tcpdump, metasploit, msfvenom, netcat, reverse shells, privilege escalation, forensics, steganography, crypto/encoding, SMB enumeration, DNS/OSINT, WiFi (aircrack-ng), tunneling/pivoting, firewalls, system auditing |

### Go (Golang) — Complete Backend Toolkit
| Cheatsheet | Description |
|---|---|
| `go.cheat` | Modules, build, test, format, lint, vet, debug, profile, cross-compile, embed, hot-reload |
| `go-architecture.cheat` | DDD, Clean Architecture, Hexagonal, CQRS, TDD/BDD, gRPC, REST middleware, config, errors, Docker, Makefile, migrations, sqlc, Wire DI, golangci-lint |
| `go-scaffold.cheat` | **Full project generators** — one command creates entire projects: Clean Arch Monolith, Hexagonal, DDD with Bounded Contexts, CQRS+Event Sourcing, Monorepo Multi-Service, BFF API Gateway, gRPC Microservice. Includes GUIDE.md per directory, tests, CI/CD, Dockerfile, docker-compose |

### DevOps & Infrastructure
| Cheatsheet | Description |
|---|---|
| `docker.cheat` | Docker commands |
| `k3s.cheat` | Lightweight Kubernetes |
| `terraform.cheat` | Infrastructure as code |
| `nginx.cheat` | Web server config |
| `caddy.cheat` | Caddy web server |
| `ssh-remote.cheat` | SSH & remote management |
| `gh.cheat` | GitHub CLI |
| `gh-actions.cheat` | GitHub Actions |
| `git.cheat` | Git commands |
| `lazygit.cheat` | Lazygit TUI |
| `lazydocker.cheat` | Lazydocker TUI |

### Languages & Frameworks
| Cheatsheet | Description |
|---|---|
| `dart.cheat` | Dart language |
| `flutter.cheat` | Flutter framework |
| `node.cheat` | Node.js |
| `python.cheat` | Python |
| `sql.cheat` | SQL queries |
| `css.cheat` | CSS |
| `astro.cheat` | Astro framework |
| `markdown.cheat` | Markdown syntax |

### APIs & Protocols
| Cheatsheet | Description |
|---|---|
| `grpc.cheat` | gRPC / protobuf |
| `buf.cheat` | Buf (protobuf tooling) |
| `protoc.cheat` | Protocol buffer compiler |
| `httpie.cheat` | HTTPie client |
| `http-status.cheat` | HTTP status code reference |
| `firebase.cheat` | Firebase |

### Mobile
| Cheatsheet | Description |
|---|---|
| `adb.cheat` | Android Debug Bridge |
| `fastlane.cheat` | Mobile CI/CD |
| `gradle.cheat` | Gradle build |

### Other
| Cheatsheet | Description |
|---|---|
| `nvim.cheat` | Neovim |
| `tmux.cheat` | Terminal multiplexer |
| `pass.cheat` | Password store |
| `qutebrowser.cheat` | Qutebrowser |
| `nb.cheat` | Note-taking |
| `dict.cheat` | Dictionary |
| `ascii-art.cheat` | ASCII art |
| `viewers.cheat` | File viewers |
| `ytm.cheat` | YouTube Music |
| `az.cheat` | Azure CLI |
| `azure-databases.cheat` | Azure databases |

## Installation

### Quick Install (one command)

```bash
# Clone directly into navi's cheats directory
git clone https://github.com/sazardev/navi-cheats.git ~/.local/share/navi/cheats
```

### If you already have cheats (merge)

```bash
cd ~/.local/share/navi/cheats
git init
git remote add origin https://github.com/sazardev/navi-cheats.git
git pull origin main
```

### Using navi's built-in repo support

```bash
navi repo add https://github.com/sazardev/navi-cheats.git
```

### Install Script (automated)

```bash
curl -sL https://raw.githubusercontent.com/sazardev/navi-cheats/main/install.sh | bash
```

## Requirements

- [navi](https://github.com/denisidoro/navi) — `paru -S navi` or `cargo install navi`
- Tools referenced in cheats are optional — install as needed

## Usage

```bash
# Launch navi interactive selector
navi

# Search for specific topic
navi --query "scaffold"
navi --query "nmap"
navi --query "docker"

# Use as tldr replacement
navi --query "tar"
```

## Updating

```bash
cd ~/.local/share/navi/cheats
git pull
```

## Stats

- **50+** cheatsheets
- **38,000+** lines of commands
- **7** full Go project scaffold generators
- **10+** architecture patterns with GUIDE.md documentation
- Covers: System admin, security, Go backend, DevOps, mobile, web

## License

MIT

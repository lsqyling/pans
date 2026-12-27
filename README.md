# 磐石（Pans）

> 坚如磐石：稳定、可靠、高性能。

磐石（Pans）是一个使用 C++20 构建的高并发网络框架，面向百万级在线游戏场景。
项目以多 Reactor、多线程和多协程为核心，在充分利用多核 CPU 的同时降低并发开销，
追求简单、可扩展、易维护的工程设计。

> **项目状态**：初始骨架阶段。目前仓库仅包含构建配置、开发规范与占位入口，
> 核心模块尚未实现。

## 技术选型

| 方向 | 选型 | 说明 |
| --- | --- | --- |
| 语言 | C++20 | 现代特性 + 极致性能 |
| 网络模型 | 多 Reactor | 高并发网络模型 |
| 并发模型 | 多线程 | 充分利用多核 CPU |
| 协程模型 | 多协程 | 轻量级并发，减少线程切换开销 |

## 设计理念

- **坚如磐石**：稳定、可靠、高性能。
- **简单**：保持核心抽象清晰，避免不必要的复杂度。
- **可扩展**：模块边界明确，便于按需演进和替换。
- **易维护**：统一的代码风格、清晰的目录结构和可验证的构建流程。

**目标**：支撑百万级在线游戏。

## 开发工具链

| 工具 | 用途 |
| --- | --- |
| tmux | 终端复用与会话管理 |
| Neovim | 源码编辑 |
| CMake + Ninja | 配置与构建 |
| Clang | C++20 编译器 |
| clangd | 代码补全、跳转与诊断 |

`.clangd` 指向 `build/` 下的编译数据库，因此日常开发优先使用 `debug` 预设。
当前在 Clang 21.1.8、CMake 4.2.3、Ninja 1.13.2 下验证。

环境要求：Clang（支持 C++20）、CMake >= 3.25、Ninja；clangd 为可选增强。

## 快速开始

```bash
# Debug：生成 build/compile_commands.json，供 clangd 使用
cmake --preset debug
cmake --build --preset debug
./build/pans

# Release
cmake --preset release
cmake --build --preset release
./build-release/pans
```

CMake 预设固定使用 `clang++` 和 Ninja 生成器。

## 目录结构

```text
pans/
├── benchmarks/             # 性能基准（待补充）
├── cmake/                  # CMake 辅助模块
│   └── CompilerOptions.cmake
├── docs/                   # 架构与设计文档（待补充）
├── examples/               # 示例程序（待补充）
├── include/pans/           # 公共头文件
│   └── version.hpp
├── scripts/                # 开发与 CI 脚本（待补充）
├── src/                    # 源码
│   └── main.cpp            # 临时占位入口
├── tests/                  # 测试（待补充）
├── .clang-format           # 代码格式化规则
├── .clangd                 # clangd 配置
├── .gitignore
├── CMakeLists.txt
├── CMakePresets.json       # Clang + Ninja 预设
├── LICENSE
└── README.md
```

## 后续规划

- [ ] 基础组件（日志、缓冲区、时间、错误处理等）
- [ ] 多 Reactor 网络层
- [ ] 多线程执行模型
- [ ] 协程调度与网络 I/O 集成
- [ ] 示例、测试与性能基准

## 许可证

本项目采用 [MIT License](LICENSE) 开源。

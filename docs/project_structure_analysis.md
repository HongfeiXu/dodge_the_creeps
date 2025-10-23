# Dodge the Creeps - 项目代码结构精要

## 项目概述
- Godot 4.5 · Forward Plus 渲染
- 竖屏 480×720，`canvas_items` 拉伸
- 核心玩法：玩家在有限空间内躲避敌人，存活越久得分越高

## 核心场景架构
```
Main
├── Player (Area2D)
├── HUD (CanvasLayer)
├── Mob (动态实例化 RigidBody2D)
├── Timer 节点 (Mob/Score/Start/Message)
├── Music (背景音乐)
└── DeathSound (死亡音效)
```
- 信号驱动：`Player.hit`、`HUD.start_game`
- 配置驱动：关键参数通过 `@export` 暴露

## 系统速览

### 玩家 Player
- 输入映射：`move_*` 动作，支持方向键与 WASD
- 严格类型，使用 `clamp()` 限制移动范围
- 信号：`hit` — 被敌人碰撞时发射

### 敌人 Mob
- `RigidBody2D` + 随机动画 (`fly`/`swim`/`walk`)
- 离屏后自动 `queue_free()`，避免内存泄漏

### 主控 Main
- 管理得分、计时器、敌人生成
- `new_game()` 重置状态并播放背景音乐
- `game_over()` 停止计时器并触发死亡音效

### HUD
- `start_game` 信号启动新局
- `show_game_over()` 采用 `await` 控制展示节奏

### 音频
- `Music`：循环播放 `House In a Forest Loop.ogg`
- `DeathSound`：播放 `gameover.wav`

## 实现亮点
- 全脚本使用 `class_name` 与类型注解
- 信号解耦 + `call_group()` 批量清理
- 通过常量管理速度、方向等魔法数字

## 待扩展思路
- 敌人对象池、动态难度、最高分存档
- 增加碰撞/拾取音效、粒子特效、移动端控制

---

*分析日期: 2025-10-18*  
*Godot版本: 4.5*  
*项目状态: 完成基础功能，已添加音效系统*

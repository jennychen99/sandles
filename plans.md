# Sandlens Web — plans.md

> 项目开发阶段规划  
> 本文件定义 Sandlens 项目的完整开发路线图，包括核心功能、增强功能和优化阶段。

---

## 项目概述

**项目名称**：Sandlens  
**项目定位**：高端、优雅、唯美、治愈风的心理主题艺术互动网站  
**核心理念**：用户选择一幅名画作为内心底色，使用固定象征元素与画作特征元素重新摆放，系统记录沙盘行为元数据，基于 OCRA 分析生成证据卡，并输出非诊断式镜映报告。

**技术栈**：Next.js + TypeScript + Tailwind CSS + Framer Motion + Zustand + dnd-kit

**最高优先级原则**：
1. 不做心理诊断
2. 不贴人格标签
3. 不输出"你应该 / 你就是"
4. 不上传摄像头画面
5. 不暴露 API key
6. 保持高端治愈 UI 气质
7. 保证 `npm run dev` 可运行

---

## 阶段规划

### Phase 01: 项目初始化与设计系统

**目标**：建立项目基础架构和视觉设计系统

**交付物**：
- 项目初始化（Next.js + TypeScript）
- Tailwind CSS 配置
- 设计 tokens（颜色、字体、间距）
- 全局样式与主题
- 组件库基础结构
- 路由配置

**关键文件**：
- `tailwind.config.ts`
- `app/globals.css`
- `lib/types.ts`
- `lib/store.ts`

---

### Phase 02: 首页与导航

**目标**：实现情绪入口型首页，营造安静治愈氛围

**交付物**：
- 首页 Hero 区域（大标题、副标题、引导语）
- 主按钮"开始创作"
- 次按钮"我的画册"
- 边界声明（非医疗声明）
- 背景粒子效果
- 页面转场动画

**关键文件**：
- `app/page.tsx`
- `components/home/HeroSection.tsx`
- `components/layout/AppShell.tsx`

---

### Phase 03: 场景选择页

**目标**：实现艺术馆风格的名画选择界面

**交付物**：
- 六幅名画卡片展示
- 画作信息（名称、作者、年份、导语）
- 卡片 hover 动效
- 返回首页导航
- 场景选择转场效果

**关键文件**：
- `app/scenes/page.tsx`
- `components/scenes/SceneCard.tsx`
- `components/scenes/SceneGrid.tsx`
- `lib/scenes.ts`

---

### Phase 04: 创作页布局

**目标**：搭建核心创作工作台界面

**交付物**：
- 顶部导航栏（返回、画作信息、功能按钮）
- 左侧元素面板（固定元素 + 特征元素）
- 中央画布区域（名画水印背景）
- 右侧 AI 镜映区
- 元素操作按钮组

**关键文件**：
- `app/create/[sceneId]/page.tsx`
- `components/create/CreateHeader.tsx`
- `components/create/ElementPanel.tsx`
- `components/create/SandtrayCanvas.tsx`
- `components/create/AICompanionPanel.tsx`

---

### Phase 05: 元素交互系统

**目标**：实现完整的元素操作功能

**交付物**：
- 元素拖拽放入画布
- 元素缩放
- 元素旋转
- 元素删除
- 元素命名/备注
- 元素选中高亮
- 操作历史记录

**关键文件**：
- `components/create/SymbolCard.tsx`
- `components/create/ElementControls.tsx`
- `lib/store.ts`（元素状态管理）

---

### Phase 06: 元数据记录与存储

**目标**：记录创作行为数据，支持后续分析

**交付物**：
- 元素放置顺序记录
- 调整次数统计
- 时间戳记录
- 删除元素记录（非物理删除）
- LocalStorage 持久化
- 作品数据结构设计

**关键文件**：
- `lib/storage.ts`
- `lib/types.ts`（元数据类型）
- `lib/store.ts`（历史记录）

---

### Phase 07: OCRA 分析引擎

**目标**：实现原创语境重构分析算法

**交付物**：
- 元素数量统计
- 重心计算
- 离散程度分析
- 边界指数计算
- Close Pairs 检测
- 位置/尺度/旋转偏离分析
- Evidence Cards 生成

**关键文件**：
- `lib/ocra.ts`
- `lib/types.ts`（OCRA 类型）

---

### Phase 08: AI 镜映互动系统

**目标**：实现低压力、非诊断式 AI 互动

**交付物**：
- 事件触发机制（first_place、close_pair、idle_90s、remove）
- AI 响应生成规则
- 冷却时间控制
- 危机安全降级
- 互动记录存储

**关键文件**：
- `lib/ai/rules.ts`
- `lib/ai/prompts.ts`
- `lib/ai/safety.ts`
- `components/create/AICompanionPanel.tsx`

---

### Phase 09: 报告生成与展示

**目标**：生成非诊断式镜映信件报告

**交付物**：
- 报告信件页面布局
- 报告内容生成逻辑
- 九部分报告结构
- 信件视觉风格
- 导出功能

**关键文件**：
- `app/report/[workId]/page.tsx`
- `components/report/ReportLetter.tsx`
- `lib/ai/prompts.ts`（报告生成提示词）

---

### Phase 10: 我的画册

**目标**：实现私人数字画册功能

**交付物**：
- 画册页面布局
- 作品列表展示
- 翻页交互（点击/键盘）
- 作品详情查看
- 摘要与报告展示

**关键文件**：
- `app/archive/page.tsx`
- `components/archive/ArchiveBook.tsx`
- `components/archive/PageTurnControls.tsx`

---

### Phase 11: 音乐与动效增强

**目标**：提升沉浸感和艺术体验

**交付物**：
- 场景音乐控制（播放/暂停）
- 不同场景匹配不同音乐
- 页面转场动效优化
- 元素落位动效
- 粒子转场效果

**关键文件**：
- `lib/music/audio.ts`
- `components/create/CreateHeader.tsx`（音乐控制）
- `components/scenes/SceneTransition.tsx`

---

### Phase 12: 手势交互（可选）

**目标**：实现画册页挥手翻页功能

**交付物**：
- MediaPipe Hands 集成
- 挥手手势识别
- 摄像头权限管理
- 回退到点击/键盘操作
- 隐私说明弹窗

**关键文件**：
- `lib/gesture/hands.ts`
- `components/archive/ArchiveBook.tsx`

---

### Phase 13: 响应式适配

**目标**：确保多设备兼容

**交付物**：
- 桌面端优化
- 平板适配
- 移动端适配（首页、场景选择、报告、画册）
- 创作页移动端提示

**关键文件**：
- `app/globals.css`
- 各页面组件响应式调整

---

### Phase 14: 性能优化与测试

**目标**：保证项目稳定运行

**交付物**：
- 性能优化（代码分割、懒加载）
- TypeScript 类型检查
- 单元测试（OCRA、存储）
- 端到端测试（页面流程）
- 浏览器兼容性测试

---

### Phase 15: 安全与隐私加固

**目标**：强化安全措施

**交付物**：
- API Key 保护（环境变量）
- 摄像头使用规范
- 数据清理接口
- 危机处理流程完善
- HTTPS 配置

**关键文件**：
- `.env.example`
- `lib/ai/safety.ts`
- `lib/storage.ts`

---

### Phase 16: 部署与上线准备

**目标**：完成项目上线准备

**交付物**：
- Vercel 部署配置
- 域名配置
- 隐私政策页面
- 使用条款页面
- 边界声明完善
- 项目文档整理

---

## 优先级矩阵

| 优先级 | 阶段 | 状态 |
|--------|------|------|
| P0 | Phase 01-10 | 核心功能 |
| P1 | Phase 11-12 | 增强功能 |
| P2 | Phase 13-14 | 优化完善 |
| P3 | Phase 15-16 | 部署上线 |

---

## 开发规范

**每次修改前必须说明**：
- 本次修改目标
- 影响文件
- 可能风险

**每次修改后必须说明**：
- 已完成内容
- 如何运行
- 如何验证
- 若失败如何回滚

**代码组织原则**：
- 禁止所有逻辑写在一个文件
- 模块化拆分（UI、业务逻辑、工具函数）
- 职责清晰，单一职责原则

---

## 里程碑检查清单

### MVP 完成标准
- [ ] 首页可访问
- [ ] 场景选择可完成
- [ ] 创作页可操作（拖拽、缩放、旋转、删除、命名）
- [ ] OCRA 分析可运行
- [ ] 报告可生成
- [ ] 画册可保存和查看
- [ ] `npm run dev` 可运行
- [ ] 非医疗声明可见
- [ ] 无诊断性输出

### 完整版本完成标准
- [ ] MVP 所有项已完成
- [ ] AI 镜映互动可用
- [ ] 音乐控制可用
- [ ] 响应式适配完成
- [ ] 手势翻页可用（可选）
- [ ] 性能优化完成
- [ ] 安全加固完成
- [ ] 部署上线完成
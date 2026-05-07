# Sandlens Web — skills.md

> 项目技能模块说明  
> 目标：告诉 Trae 每类任务如何实现、涉及哪些文件、遵守哪些边界。

---

## 0. 技能总览

Sandlens Web 项目需要以下技能：

1. Design System Skill
2. Page Architecture Skill
3. Motion & Transition Skill
4. Scene Data Skill
5. Symbol Library Skill
6. Sandtray Canvas Skill
7. Metadata Logging Skill
8. OCRA Analysis Skill
9. AI Companion Skill
10. Report Letter Skill
11. Archive Skill
12. Music Skill
13. Gesture Skill
14. Privacy & Safety Skill
15. Responsive Skill
16. Debugging Skill

---

# 1. Design System Skill

## 1.1 目标

实现高端、优雅、唯美、治愈、艺术感强的心理主题网站视觉系统。

## 1.2 设计关键词

```text
黑底
深灰黑分层
低饱和暖金
唯美
治愈
艺术馆
数字画册
安静
低压力
允许沉默
非评判
```

## 1.3 颜色 tokens

建议在 `tailwind.config.ts` 或 `globals.css` 中定义：

```ts
colors: {
  ink: {
    950: "#000000",
    900: "#050505",
    850: "#0A0A0A",
    800: "#111111",
    700: "#161616",
    600: "#1C1C1C"
  },
  warm: {
    gold: "#B89B5E",
    mutedGold: "#9E8A5E",
    ivory: "#E8E0D2",
    clay: "#A87957",
    umber: "#6B5242",
    roseMist: "#C9B3AE"
  },
  text: {
    primary: "#FFFFFF",
    secondary: "#CFCFCF",
    muted: "#8F8F8F",
    faint: "#666666"
  }
}
```

## 1.4 字体策略

中文标题：

```text
霞鹜文楷 / 思源宋体 / 系统 serif fallback
```

中文正文：

```text
Noto Sans SC / 思源黑体 / HarmonyOS Sans / Microsoft YaHei
```

英文标题：

```text
Cormorant Garamond / EB Garamond
```

英文正文：

```text
Inter / Manrope
```

## 1.5 视觉组件原则

按钮：

1. 深色底；
2. 白色文字；
3. 细边框；
4. hover 暖金边框；
5. 不使用亮蓝按钮；
6. 主按钮可有极弱暖光。

卡片：

1. 深灰底；
2. 细边框；
3. 大留白；
4. hover 轻微上浮；
5. hover 图片微亮；
6. hover 边框暖金。

面板：

1. 半透明深色；
2. 轻边框；
3. 少量 blur；
4. 不做廉价玻璃拟态。

滚动条：

1. 细；
2. 深色；
3. 低存在感。

---

# 2. Page Architecture Skill

## 2.1 路由

必须实现：

```text
/
 /scenes
 /create/[sceneId]
 /report/[workId]
 /archive
```

## 2.2 目录建议

```text
app/
  layout.tsx
  globals.css
  page.tsx
  scenes/page.tsx
  create/[sceneId]/page.tsx
  report/[workId]/page.tsx
  archive/page.tsx
  api/ai/route.ts

components/
  layout/AppShell.tsx
  home/HeroSection.tsx
  scenes/SceneCard.tsx
  scenes/SceneGrid.tsx
  scenes/SceneTransition.tsx
  create/CreateHeader.tsx
  create/ElementPanel.tsx
  create/SymbolCard.tsx
  create/SandtrayCanvas.tsx
  create/AICompanionPanel.tsx
  create/ElementControls.tsx
  report/ReportLetter.tsx
  archive/ArchiveBook.tsx
  archive/PageTurnControls.tsx
  ui/

lib/
  scenes.ts
  fixedElements.ts
  types.ts
  store.ts
  storage.ts
  ocra.ts
  ai/
    rules.ts
    prompts.ts
    safety.ts
  gesture/
    hands.ts
  music/
    audio.ts
```

## 2.3 页面职责

首页：

```text
情绪入口，不放复杂功能。
```

场景选择：

```text
展示六幅画，点击进入创作。
```

创作页：

```text
沙盘交互、AI 镜映、音乐控制。
```

报告页：

```text
生成和展示报告信。
```

画册页：

```text
回看作品，翻页浏览。
```

---

# 3. Motion & Transition Skill

## 3.1 动效原则

动效必须：

1. 柔和；
2. 缓慢；
3. 克制；
4. 不刺眼；
5. 不干扰用户情绪；
6. 不让页面显得廉价。

## 3.2 推荐 Framer Motion 参数

```ts
const softEase = [0.22, 1, 0.36, 1];

const fadeUp = {
  hidden: { opacity: 0, y: 18, filter: "blur(8px)" },
  visible: {
    opacity: 1,
    y: 0,
    filter: "blur(0px)",
    transition: { duration: 0.8, ease: softEase }
  }
};
```

## 3.3 页面转场

首页 → 场景选择：

```text
fade + blur
```

场景选择 → 创作：

```text
粒子化 / 光尘扩散 / 画框打开
```

创作 → 报告：

```text
信件浮现 / 纸张展开
```

报告 → 画册：

```text
收进画册 / 轻翻页
```

## 3.4 禁止动效

1. 强弹跳；
2. 频闪；
3. 霓虹闪烁；
4. 快速旋转；
5. 高刺激粒子爆炸；
6. 大幅度弹窗抖动。

---

# 4. Scene Data Skill

## 4.1 目标

维护六幅画的元数据、情绪导语、视觉调色和特征元素。

## 4.2 Scene 数据结构

```ts
export type Scene = {
  id: string;
  title: string;
  artist: string;
  year: string;
  image: {
    thumbUrl: string;
    backgroundUrl: string;
  };
  moodPrompt: string;
  hiddenThemes: string[];
  quote: string;
  paletteHint: {
    bg: string;
    accent: string[];
  };
  featureElementIds: string[];
};
```

## 4.3 六幅画

必须保留：

```text
wheat-cypresses
great-wave
water-lilies-bridge
woman-parasol
rouen-cathedral
sainte-adresse
```

## 4.4 场景导语要求

导语必须文艺，但不能矫饰、不能像心理鸡汤。

正确示例：

```text
如果风可以被重新摆放，你会先移动哪一片流动？
```

错误示例：

```text
让我们一起治愈你破碎的内心。
```

---

# 5. Symbol Library Skill

## 5.1 固定元素

固定元素必须 16 个：

```text
小人
孩子
鸟
树
石头
水滴
门
窗
桥
墙
路
灯
钟
钥匙
盒子
镜子
```

## 5.2 特征元素

每幅画至少 8 个特征元素。

特征元素必须包含 originalContext。

## 5.3 Symbol 数据结构

```ts
export type SymbolDefinition = {
  id: string;
  kind: "fixed" | "feature";
  sceneId?: string;
  label: string;
  category: string;
  assetUrl: string;
  semanticTags: string[];
  defaultTransform: {
    scale: number;
    rotation: number;
  };
  originalContext?: OriginalContext;
  promptHooks: PromptHooks;
};
```

## 5.4 禁止

1. 不要把 semanticTags 直接展示成心理标签。
2. 不要显示“孤独、焦虑、创伤”等标签给用户。
3. 不要把符号解释固定化。
4. 不要说“门=逃避”“桥=关系问题”。

---

# 6. Sandtray Canvas Skill

## 6.1 目标

实现核心沙盘画布。

## 6.2 必须支持

1. 元素添加；
2. 拖拽；
3. 缩放；
4. 旋转；
5. 删除；
6. 命名；
7. 选中；
8. 多元素；
9. 响应式归一化坐标；
10. 操作历史记录。

## 6.3 推荐实现

使用：

```text
@dnd-kit
Zustand
CSS transform
```

元素 transform：

```css
transform: translate(...) scale(...) rotate(...deg)
```

## 6.4 坐标规则

存储中使用归一化坐标：

```ts
x: 0~1
y: 0~1
```

渲染时转换为像素。

## 6.5 交互细节

1. 元素拖入画布时轻微落位动效。
2. 拖动中元素有 shadow。
3. 选中框优雅、细线、暖金。
4. 删除元素必须保留 removed 记录，而不是直接彻底消失。
5. Reset 需要用户确认。

---

# 7. Metadata Logging Skill

## 7.1 目标

让每次创作可分析、可回放、可保存。

## 7.2 必须记录

元素：

```ts
placedOrder
createdAt
lastAdjustedAt
transform
adjustmentCount
removed
userMeaning
```

历史：

```ts
actions: place | move | scale | rotate | remove | meaning | reset
```

## 7.3 禁止

1. 不要只保存最终画面。
2. 不要丢失调整次数。
3. 不要删除历史。
4. 不要让 AI 报告没有证据来源。

---

# 8. OCRA Analysis Skill

## 8.1 目标

实现 Original-Context Recomposition Analysis。

## 8.2 输入

```ts
SandtraySnapshot
Scene
SymbolDefinitions
```

## 8.3 输出

```ts
OCRAResult
EvidenceCard[]
```

## 8.4 必须计算

1. 元素数量；
2. 固定元素数量；
3. 特征元素数量；
4. 第一个元素；
5. 最多调整元素；
6. 删除数量；
7. 重心；
8. 离散程度；
9. 边界指数；
10. closePairs；
11. isolatedElements；
12. 位置偏移；
13. 尺度偏离；
14. 旋转偏离；
15. relationRewiringIndex；
16. revisionEnergy。

## 8.5 禁止

1. 不要诊断。
2. 不要输出心理疾病。
3. 不要把指标病理化。
4. 不要说用户“焦虑”“孤独”“缺爱”。

---

# 9. AI Companion Skill

## 9.1 目标

实现创作过程中的轻量镜映式 AI 互动。

## 9.2 触发事件

```text
first_place
close_pair
idle_90s
remove
```

## 9.3 规则

1. 每次 1-3 句。
2. 不刷屏。
3. 有冷却。
4. 允许沉默。
5. 不阻断流程。
6. 不诊断。
7. 不贴标签。

## 9.4 输出示例

```text
我看见你先放下了“门”。它不需要立刻被解释。你愿意给它一个名字吗？
```

```text
我注意到“桥”和“窗”被放得很近。它们之间更像靠近、保护、阻隔，还是某种还说不清的关系？
```

---

# 10. Report Letter Skill

## 10.1 目标

生成温柔信件，而不是分析判词。

## 10.2 报告结构

```text
亲爱的你：
一、我看见了什么
二、画面中的空间线索
三、靠近与关系
四、原画与重构之间的变化
五、你主动带入的元素
六、你自己的命名
七、互动中留下的句子
八、可能的主题线索
九、可以尝试的小动作
最后
```

## 10.3 语言要求

1. 中性观察；
2. 可能性语言；
3. 可拒绝；
4. 不诊断；
5. 不命令；
6. 不替用户解释人生。

---

# 11. Archive Skill

## 11.1 目标

实现我的画册。

## 11.2 必须支持

1. 保存作品；
2. 查看作品；
3. 翻页；
4. 作品摘要；
5. 完整报告；
6. 键盘翻页；
7. 可选手势翻页。

## 11.3 数据存储

MVP 使用 LocalStorage：

```ts
works: Work[]
```

后续可使用 IndexedDB 或数据库。

---

# 12. Music Skill

## 12.1 目标

实现场景音乐控制。

## 12.2 规则

1. 默认不自动播放。
2. 用户点击才播放。
3. 可暂停。
4. 不同场景不同音乐。
5. 无音乐文件不报错。
6. 浏览器自动播放限制必须考虑。

---

# 13. Gesture Skill

## 13.1 目标

在画册页实现可选挥手翻页。

## 13.2 技术

Web 版使用：

```text
MediaPipe Hands
getUserMedia
```

## 13.3 规则

1. 用户主动开启。
2. 开启前弹窗说明。
3. 本地识别。
4. 不上传视频。
5. 不保存帧。
6. 不做人脸识别。
7. 无摄像头回退点击/键盘。

---

# 14. Privacy & Safety Skill

## 14.1 非医疗声明

首页、创作页、报告页必须出现轻量边界声明。

## 14.2 危机处理

如果用户输入出现自伤/他伤风险：

1. 停止象征分析；
2. 不继续解释沙盘；
3. 输出安全支持；
4. 建议联系身边可信任的人或当地紧急服务。

## 14.3 数据隐私

1. 本地优先。
2. 不上传摄像头。
3. 不保存视频。
4. 不暴露 API key。
5. 用户可清除本地数据。

---

# 15. Responsive Skill

## 15.1 桌面优先

创作页优先桌面端。

## 15.2 平板

可适配。

## 15.3 手机

首页、场景选择、报告、画册适配。  
创作页手机端可以提示：

```text
为了更好地摆放元素，建议在更大屏幕上使用创作功能。
```

---

# 16. Debugging Skill

## 16.1 常见问题

### npm run dev 失败

检查：

```text
Node 版本
依赖安装
TypeScript 报错
路径别名
Tailwind 配置
```

### 拖拽错位

检查：

```text
画布尺寸
归一化坐标
scroll offset
transform origin
```

### 报告胡说

检查：

```text
是否只输入 evidenceCards
prompt 是否强约束
是否误把 hiddenThemes 暴露为诊断标签
```

### UI 变丑

检查：

```text
是否违反颜色规范
是否用了高饱和色
是否卡片过密
是否动效太快
```

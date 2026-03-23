# Design System
# 手串定制独立站

**维护者：** AGT-02 Iris
**最后更新：** 2026-03-22
**版本：** v1.0

> 本文档是 Leo (Frontend)、Wade (Builder)、Nova (AI Fortune) 的视觉实现依据。
> 所有颜色、字体、间距均已可直接转换为 Tailwind CSS 变量与 CSS Custom Properties。

---

## 1. 设计方案说明

本文档包含三套独立的视觉设计方案，供用户对比后选择其一作为最终实现方案。
三套方案在风格、色彩、动效上完全独立，选定后由 Leo (Frontend) 按选定方案实现。

| 方案 | 代号 | 风格 |
|------|------|------|
| 方案 A | Mystic | 神秘高端，深色系，深紫+金色，星空感 |
| 方案 B | Nature | 清新自然，浅色系，米白+松石绿，天然感 |
| 方案 C | Zen    | 禅意东方，中性系，宣纸色+檀木棕，东方禅意 |

**视觉稿文件：**
- `docs/wireframes/design-A-mystic.html`
- `docs/wireframes/design-B-nature.html`
- `docs/wireframes/design-C-zen.html`

> ⏳ **等待用户选择方案** — 选定后 Leo 开始实现，未选中的两套方案归档。

---

## ⚠️ 致 AGT-04 Wade（Bracelet Builder）— 关键技术决策

**珠子渲染方式：3D 渲染（已确认）**

用户确认珠子产品图使用 **3D 渲染球体**，而非实物摄影。这对定制器的实现有直接影响：

**建议实现方案：Three.js（WebGL）**
- 使用 `THREE.SphereGeometry` 渲染每颗珠子
- 材质：`MeshStandardMaterial` + `MeshPhysicalMaterial`，模拟水晶透明度、折射、光泽
- 光照：`DirectionalLight` + `AmbientLight` + `PointLight` 组合营造珠宝级光感
- 每种石材有独立的材质参数（roughness / metalness / opacity / color）

**各石材材质参数参考：**

| 石材 | color | roughness | metalness | opacity | 特殊效果 |
|------|-------|-----------|-----------|---------|----------|
| 紫水晶 | #9B59B6 | 0.05 | 0.0 | 0.85 | 透明折射 |
| 粉水晶 | #E8899A | 0.08 | 0.0 | 0.80 | 柔和透光 |
| 翡翠 | #4CAF75 | 0.15 | 0.0 | 0.75 | 半透明绿 |
| 虎眼石 | #D4900A | 0.35 | 0.1 | 1.0 | 丝绢光泽 |
| 青金石 | #2873B8 | 0.20 | 0.05 | 1.0 | 哑光深蓝 |
| 檀木 | #C49050 | 0.80 | 0.0 | 1.0 | 木质纹理 |
| 朱砂 | #DC3020 | 0.25 | 0.0 | 1.0 | 鲜红不透明 |
| 蜜蜡 | #E8A020 | 0.10 | 0.0 | 0.90 | 琥珀透光 |

**在视觉稿 HTML 中的 CSS 占位球体** 已用 `radial-gradient + inset box-shadow` 模拟 3D 效果，供 Iris 设计参考用，Wade 实现时替换为真实 Three.js 渲染。

---

## 2. 色彩系统

### 2.1 Theme: Mystic（神秘高端）

> 深夜星空感，水晶的神秘能量，高端珠宝质感。

```css
/* ===== MYSTIC THEME ===== */
--color-bg-primary:      #0D0D1A;  /* 深夜蓝黑，主背景 */
--color-bg-secondary:    #13132B;  /* 稍浅，卡片背景 */
--color-bg-tertiary:     #1C1C3A;  /* 悬浮/选中状态 */
--color-surface:         #1E1E40;  /* 表单、输入框背景 */

--color-accent-primary:  #7B5EA7;  /* 紫水晶紫，主按钮/链接 */
--color-accent-hover:    #9B7EC7;  /* 悬浮态 */
--color-accent-gold:     #C9A84C;  /* 金色点缀，价格/徽章/高亮 */
--color-accent-gold-dim: #A07D3A;  /* 暗金，次要金色元素 */

--color-text-primary:    #F0EAF8;  /* 主文字，近白略带紫调 */
--color-text-secondary:  #A899C0;  /* 次要文字 */
--color-text-muted:      #6B5F80;  /* 禁用/占位文字 */

--color-border:          #2E2A4A;  /* 边框 */
--color-border-glow:     #7B5EA740; /* 发光边框（带透明度）*/

--color-success:         #4CAF7D;
--color-error:           #E05C5C;
--color-warning:         #D4A44C;
```

**粒子/星光效果色（用于背景动画）：**
```css
--color-star-1: #FFFFFF20;
--color-star-2: #C9A84C30;
--color-star-3: #7B5EA720;
```

---

### 2.2 Theme: Nature（清新自然）

> 天然矿石、清晨薄雾、手工制作的温度感。

```css
/* ===== NATURE THEME ===== */
--color-bg-primary:      #FAF7F2;  /* 象牙白，主背景 */
--color-bg-secondary:    #F3EDE4;  /* 米白，卡片背景 */
--color-bg-tertiary:     #EDE4D8;  /* 悬浮/选中状态 */
--color-surface:         #FFFFFF;  /* 表单、输入框背景 */

--color-accent-primary:  #6B9E7E;  /* 松石绿，主按钮/链接 */
--color-accent-hover:    #4E8065;  /* 深绿，悬浮态 */
--color-accent-rose:     #C8846E;  /* 玫瑰粉，点缀/爱心/收藏 */
--color-accent-rose-dim: #B06C58;  /* 深玫瑰，次要 */

--color-text-primary:    #2C2318;  /* 深棕，主文字 */
--color-text-secondary:  #7A6652;  /* 中棕，次要文字 */
--color-text-muted:      #B0A090;  /* 浅棕，占位文字 */

--color-border:          #DDD4C6;  /* 边框 */
--color-border-soft:     #EDE4D8;  /* 柔和边框 */

--color-success:         #5A9E6F;
--color-error:           #C0504A;
--color-warning:         #C8903A;
```

---

### 2.3 Theme: Zen（禅意东方）

> 宣纸质感、水墨留白、东方极简禅意。

```css
/* ===== ZEN THEME ===== */
--color-bg-primary:      #F5F0E8;  /* 宣纸色，主背景 */
--color-bg-secondary:    #EDE6D8;  /* 略深宣纸，卡片背景 */
--color-bg-tertiary:     #E4DCC8;  /* 悬浮/选中状态 */
--color-surface:         #FAF6EE;  /* 表单、输入框背景 */

--color-accent-primary:  #7A3B1E;  /* 檀木棕，主按钮/链接 */
--color-accent-hover:    #5C2B14;  /* 深檀，悬浮态 */
--color-accent-red:      #C23B2E;  /* 朱砂红，点缀/徽章 */
--color-accent-red-dim:  #9E2E22;  /* 深朱红，次要 */

--color-text-primary:    #1A1208;  /* 近黑，主文字 */
--color-text-secondary:  #5C4A30;  /* 深棕，次要文字 */
--color-text-muted:      #9E8A6E;  /* 中棕，占位文字 */

--color-border:          #D4C8B0;  /* 边框 */
--color-ink-wash:        #1A120810; /* 水墨晕染效果（极低透明度）*/

--color-success:         #4E7A4A;
--color-error:           #B83C30;
--color-warning:         #C07830;
```

---

## 3. 字体系统

### 3.1 字体家族

```css
/* 品牌标题字体：衬线体，优雅高端 */
--font-display: 'Cormorant Garamond', 'Playfair Display', Georgia, serif;

/* 正文字体：无衬线，清晰易读 */
--font-body: 'Inter', 'DM Sans', -apple-system, sans-serif;

/* 数字/价格字体：tabular数字，等宽对齐 */
--font-mono: 'DM Mono', 'Fira Code', monospace;
```

**加载方式（Next.js）：**
```typescript
import { Cormorant_Garamond, Inter, DM_Mono } from 'next/font/google'

export const fontDisplay = Cormorant_Garamond({
  subsets: ['latin'],
  weight: ['300', '400', '500', '600'],
  variable: '--font-display',
})

export const fontBody = Inter({
  subsets: ['latin'],
  variable: '--font-body',
})
```

### 3.2 字号比例（Type Scale）

```css
--text-xs:   0.75rem;   /* 12px — 标签、法律文字 */
--text-sm:   0.875rem;  /* 14px — 次要文字、说明 */
--text-base: 1rem;      /* 16px — 正文基础 */
--text-lg:   1.125rem;  /* 18px — 强调正文 */
--text-xl:   1.25rem;   /* 20px — 小标题 */
--text-2xl:  1.5rem;    /* 24px — 卡片标题 */
--text-3xl:  1.875rem;  /* 30px — 页面副标题 */
--text-4xl:  2.25rem;   /* 36px — 页面主标题 */
--text-5xl:  3rem;      /* 48px — Hero 大标题 */
--text-6xl:  3.75rem;   /* 60px — 超大展示标题 */
```

### 3.3 字重

```css
--font-light:    300;
--font-regular:  400;
--font-medium:   500;
--font-semibold: 600;
--font-bold:     700;
```

### 3.4 行高

```css
--leading-tight:  1.25;  /* 标题 */
--leading-snug:   1.375; /* 小标题 */
--leading-normal: 1.5;   /* 正文 */
--leading-relaxed:1.625; /* 长文阅读 */
```

---

## 4. 间距系统

基于 4px 基础单位的 8pt 网格系统：

```css
--space-1:  0.25rem;   /* 4px */
--space-2:  0.5rem;    /* 8px */
--space-3:  0.75rem;   /* 12px */
--space-4:  1rem;      /* 16px */
--space-5:  1.25rem;   /* 20px */
--space-6:  1.5rem;    /* 24px */
--space-8:  2rem;      /* 32px */
--space-10: 2.5rem;    /* 40px */
--space-12: 3rem;      /* 48px */
--space-16: 4rem;      /* 64px */
--space-20: 5rem;      /* 80px */
--space-24: 6rem;      /* 96px */
```

---

## 5. 圆角系统

```css
--radius-sm:   0.25rem;  /* 4px  — 标签、小组件 */
--radius-md:   0.5rem;   /* 8px  — 输入框、小卡片 */
--radius-lg:   0.75rem;  /* 12px — 卡片 */
--radius-xl:   1rem;     /* 16px — 大卡片、模态框 */
--radius-2xl:  1.5rem;   /* 24px — 底部抽屉 */
--radius-full: 9999px;   /* 胶囊按钮、头像 */
```

---

## 6. 阴影系统

### Mystic 主题（发光阴影）
```css
--shadow-sm:  0 1px 3px rgba(123,94,167,0.15);
--shadow-md:  0 4px 12px rgba(123,94,167,0.25);
--shadow-lg:  0 8px 24px rgba(123,94,167,0.35);
--shadow-glow: 0 0 20px rgba(201,168,76,0.3);   /* 金色光晕 */
--shadow-purple-glow: 0 0 30px rgba(123,94,167,0.4);
```

### Nature 主题（柔和投影）
```css
--shadow-sm:  0 1px 3px rgba(44,35,24,0.08);
--shadow-md:  0 4px 12px rgba(44,35,24,0.12);
--shadow-lg:  0 8px 24px rgba(44,35,24,0.16);
```

### Zen 主题（水墨扩散）
```css
--shadow-sm:  0 1px 4px rgba(26,18,8,0.08);
--shadow-md:  0 4px 16px rgba(26,18,8,0.10);
--shadow-lg:  0 8px 32px rgba(26,18,8,0.12);
--shadow-ink: 2px 2px 8px rgba(26,18,8,0.06);  /* 水墨质感 */
```

---

## 7. 动效规范

### 7.1 过渡时长

```css
--duration-fast:   150ms;  /* 按钮状态变化 */
--duration-normal: 250ms;  /* 颜色过渡、悬浮效果 */
--duration-slow:   400ms;  /* 页面元素进入 */
--duration-slower: 600ms;  /* 大块区域动画 */
--duration-lazy:   1000ms; /* 背景动画、循环动画 */
```

### 7.2 缓动函数

```css
--ease-out:      cubic-bezier(0.0, 0.0, 0.2, 1);   /* 元素进入 */
--ease-in:       cubic-bezier(0.4, 0.0, 1, 1);      /* 元素离开 */
--ease-in-out:   cubic-bezier(0.4, 0.0, 0.2, 1);    /* 状态切换 */
--ease-spring:   cubic-bezier(0.34, 1.56, 0.64, 1); /* 弹性效果 */
--ease-smooth:   cubic-bezier(0.25, 0.46, 0.45, 0.94); /* 丝滑滚动 */
```

### 7.3 各主题专属动效

#### Mystic — 星空粒子 & 光晕
```
- 背景：细小白色粒子缓慢漂浮（opacity 0.1~0.3，每颗粒子独立随机轨迹）
- 卡片悬浮：紫色光晕边框渐显（box-shadow glow，250ms ease-out）
- 按钮点击：金色涟漪扩散（ripple effect，400ms）
- 珠子选中：金色外发光闪烁（keyframe pulse，1s infinite）
- 主题切换：深空淡入（全屏 fade，600ms）
```

#### Nature — 呼吸 & 漂浮
```
- 背景：极轻微的纹理浮动（SVG noise filter，非常缓慢）
- 卡片悬浮：轻微上浮 translateY(-4px)，柔和阴影加深（250ms ease-out）
- 按钮：颜色顺滑过渡（250ms），无生硬闪烁
- 珠子添加：从右侧列表飞入首饰盘（trajectory animation，400ms ease-spring）
- 加载状态：绿色呼吸环（scale 1→1.1→1，2s infinite）
```

#### Zen — 水墨 & 留白
```
- 背景：极淡水墨渐晕（radial gradient，非常克制）
- 元素进入：从下方淡入 translateY(12px)→0，opacity 0→1（400ms ease-out）
- 按钮：无波纹，仅颜色与边框过渡（150ms，保持安静）
- 分割线：水墨扩展动画（width 0→100%，600ms ease-smooth）
- 页面切换：纸张翻页感（横向 slide，400ms）
```

---

## 8. 组件规范

### 8.1 按钮（Button）

```
Primary Button:
  - Padding: 12px 24px（space-3 space-6）
  - Border Radius: radius-full（胶囊形）
  - Font: font-body, text-sm, font-medium
  - Transition: duration-normal, ease-out

Secondary Button:
  - 同上尺寸，但 background: transparent
  - Border: 1px solid color-accent-primary
  - Hover: background color-accent-primary/10

Ghost Button:
  - 无背景无边框，仅文字色变化
  - 用于次要操作（取消、关闭等）

Icon Button:
  - Size: 40x40px（space-10）
  - Border Radius: radius-full
  - 用于购物车图标、心愿单等
```

### 8.2 商品卡片（Product Card）

```
尺寸：
  - 桌面：宽 280px，图片区高 280px（1:1）
  - 移动端：全宽，图片区 16:9

结构（从上到下）：
  1. 图片区（含角标：「新品」「热卖」「低库存」）
  2. 内边距区 padding: space-4
     - 商品名称：text-base, font-medium
     - 功效标签：text-xs, badge 样式
     - 材质说明：text-sm, color-text-secondary
     - 价格行：font-mono, text-lg, color-accent-gold(mystic) 或 accent-primary

悬浮态：
  - 图片轻微缩放 scale(1.03)
  - 卡片上浮 translateY(-4px)
  - 「加入购物车」按钮从底部滑出
```

### 8.3 珠子卡片（Bead Card）

```
尺寸：
  - 列表模式：120x160px
  - 定制器模式（右侧列表）：80x100px

结构：
  1. 珠子图片（圆形裁切，展示球体光泽）
  2. 珠子名称：text-xs, font-medium
  3. 直径选择：小尺寸 chip 标签（6mm / 8mm / 10mm）
  4. 单价：text-xs, font-mono

交互：
  - 点击：添加到定制器，珠子「飞入」首饰盘动画
  - 已选中：边框高亮 + 角标显示已选数量
  - 禁用（尺寸缺货）：灰度滤镜 + 禁用态
```

### 8.4 首饰盘（Bracelet Builder Canvas）

```
布局：
  - 左/中：圆形首饰盘，占页面 60% 宽度
  - 右侧：珠子选择面板，占 40% 宽度
  - 移动端：上下布局（盘在上，列表在下）

首饰盘视觉：
  - 外圆：深色绒布质感背景（Mystic：深紫绒；Nature：亚麻米色；Zen：宣纸色）
  - 珠子环绕排列，圆形路径分布
  - 珠子间的穿绳：细线连接，颜色随主题变化
  - 中心区域：显示总颗数、预估总价
  - 选中的珠子：外发光高亮

拖拽交互：
  - 拖拽珠子时：该珠子 scale(1.2)，其他珠子轻微让位
  - 放下时：弹性回位动画（ease-spring，300ms）
  - 删除：拖出圆环范围即删除，显示红色删除区

底部信息栏：
  - 腕围输入（number input，单位 mm）
  - 珠子总数 / 建议总数
  - 实时总价
  - 「完成定制」主按钮
  - 「保存方案」次要按钮
```

### 8.5 AI 运势卡片（Fortune Card）

```
简洁版（默认）：
  - 尺寸：max-width 480px，居中展示
  - 顶部：星座符号大图标（64px）+ 星座名称
  - 一句话运势摘要（text-xl, font-display, italic）
  - 分割线
  - 推荐商品：2-3 张横向滚动的商品卡片（缩略版）
  - 「查看完整星盘分析 →」链接按钮

完整版（展开）：
  - 从简洁版向下展开（slide-down animation，400ms）
  - 星盘轮盘图（SVG，可视化三个主要星位）
  - 四项运势评分（财运/感情/健康/事业，圆形进度条）
  - 每项推荐商品的详细功效说明

加载状态：
  - 星座符号旋转动画（Mystic：金色光晕；Nature：绿色呼吸；Zen：水墨扩散）
  - 骨架屏占位
```

---

## 9. 响应式断点

```css
--breakpoint-sm:  640px;   /* 手机横屏 */
--breakpoint-md:  768px;   /* 平板竖屏 */
--breakpoint-lg:  1024px;  /* 平板横屏/小桌面 */
--breakpoint-xl:  1280px;  /* 桌面 */
--breakpoint-2xl: 1536px;  /* 大桌面 */
```

**布局策略：**
- 移动优先设计（Mobile First）
- 商品网格：1列（手机）→ 2列（平板）→ 3列（桌面）→ 4列（大桌面）
- 定制器：上下布局（手机）→ 左右布局（平板+）

---

## 10. 图标系统

使用 **Lucide React** 作为基础图标库，保持线条风格统一。

```
导航类：ShoppingCart, Heart, User, Search, Menu, X
商品类：Package, Tag, Layers, Gem
定制类：Sliders, Palette, RotateCcw, Save, Share2
运势类：Star, Moon, Sun, Sparkles, Zap
订单类：Truck, CheckCircle, Clock, MapPin
```

尺寸规范：
- 导航图标：20px
- 内容图标：16px
- 大展示图标：48px（如星座符号）

---

## 11. Tailwind 配置映射

`tailwind.config.ts` 中需扩展的主要配置：

```typescript
extend: {
  colors: {
    // 通过 CSS var 映射，自动响应主题切换
    'bg-primary':     'var(--color-bg-primary)',
    'bg-secondary':   'var(--color-bg-secondary)',
    'accent':         'var(--color-accent-primary)',
    'accent-gold':    'var(--color-accent-gold)',
    'text-primary':   'var(--color-text-primary)',
    'text-secondary': 'var(--color-text-secondary)',
  },
  fontFamily: {
    display: 'var(--font-display)',
    body:    'var(--font-body)',
    mono:    'var(--font-mono)',
  },
  borderRadius: {
    'sm': 'var(--radius-sm)',
    'md': 'var(--radius-md)',
    'lg': 'var(--radius-lg)',
    'xl': 'var(--radius-xl)',
  },
  animation: {
    'pulse-glow':   'pulseGlow 2s ease-in-out infinite',
    'float':        'float 6s ease-in-out infinite',
    'ink-spread':   'inkSpread 0.6s ease-out forwards',
    'bead-fly-in':  'beadFlyIn 0.4s cubic-bezier(0.34,1.56,0.64,1) forwards',
  }
}
```

---

## 12. 待确认问题

> Iris → Max (Team Lead) 汇报：以下问题需与用户确认后，方可最终锁定设计规范。

- [ ] **Q1：网站是否有品牌名称/Logo？** Iris 需要设计 Logo 占位或接收真实 Logo 文件。
- [ ] **Q2：三套主题是否支持用户自行切换？** 还是根据某种逻辑自动分配（如 AI 推荐后自动切换对应主题）？
- [ ] **Q3：首页是否有全屏 Hero Banner？** 如有，三套主题各需要一套 Hero 背景风格描述或素材。
- [ ] **Q4：珠子的产品图是实物摄影还是 3D 渲染球体？** 影响定制器的渲染方案选择（WEAVER 需要知道）。

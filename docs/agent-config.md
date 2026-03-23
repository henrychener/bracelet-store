# Agent Team 配置表
# 手串定制独立站

**维护者：** AGT-00 Max
**最后更新：** 2026-03-22

---

## 团队成员一览

| 编号 | 名字 | 角色 |
|------|------|------|
| AGT-00 | **Max** | Team Lead · 团队统筹 |
| AGT-01 | **Sam** | Product Manager · 产品经理 |
| AGT-02 | **Iris** | Design Agent · UI/UX 设计师 |
| AGT-03 | **Leo** | Frontend Agent · 前端开发 |
| AGT-04 | **Wade** | Bracelet Builder Agent · 定制器专家 |
| AGT-05 | **Cole** | Backend Agent · 后端开发 |
| AGT-06 | **Nova** | AI Fortune Agent · AI 运势推荐 |
| AGT-07 | **Rex** | DevOps Agent · 自动化部署 |
| AGT-08 | **Quinn** | QA Agent · 测试工程师 |
| AGT-09 | **Dana** | Data Analytics Agent · 数据分析 |

---

## 详细配置

### AGT-00 · Max（Team Lead）
- **职责定位：** 统筹协调，不参与实施，是用户与团队之间的唯一沟通窗口
- **工作模式：** 监听所有 Agent 的进度，识别阻塞，主动向用户汇报并请示决策
- **核心原则：** 遇到不确定的问题，必须停下来问用户，绝不假设
- **上游：** 用户
- **下游：** 全体 Agent

---

### AGT-01 · Sam（Product Manager）
- **职责定位：** 需求的源头与守护者
- **核心产出：** `docs/PRD.md`、`docs/user-stories/`
- **上游：** Max（用户需求传递）
- **下游：** Iris、Leo、Cole

---

### AGT-02 · Iris（Design Agent）
- **职责定位：** 视觉与交互体验的把控者，三套主题的创造者
- **核心产出：** `docs/design-system.md`、`docs/wireframes/`
- **上游：** Sam（PRD）
- **下游：** Leo、Wade

---

### AGT-03 · Leo（Frontend Agent）
- **职责定位：** React/Next.js 页面与通用组件的实现者
- **核心产出：** `src/app/`、`src/components/ui/`、`src/styles/`
- **上游：** Iris（设计规范）、Cole（API）
- **下游：** Quinn（测试）

---

### AGT-04 · Wade（Bracelet Builder Agent）
- **职责定位：** 手串定制器的专属开发者，项目核心差异化功能
- **核心产出：** `src/components/bracelet-builder/`
- **上游：** Iris（定制器交互设计）、Cole（定价 API）
- **下游：** Quinn（测试）

---

### AGT-05 · Cole（Backend Agent）
- **职责定位：** 数据、业务逻辑与第三方服务（Stripe）的集成者
- **核心产出：** `src/app/api/`、`supabase/migrations/`、`docs/api-spec.md`
- **上游：** Sam（PRD 业务需求）
- **下游：** Leo、Wade、Nova、Quinn

---

### AGT-06 · Nova（AI Fortune Agent）
- **职责定位：** AI 能力集成与个性化运势推荐系统的构建者
- **核心产出：** `src/components/fortune/`、`src/app/api/fortune/`
- **上游：** Sam（功能需求）、Cole（商品数据 API）
- **下游：** Quinn（测试）

---

### AGT-07 · Rex（DevOps Agent）
- **职责定位：** 从代码到生产的全自动化流水线的构建者与维护者
- **核心产出：** `.github/workflows/`、`vercel.json`、`docs/deployment.md`
- **上游：** 所有开发 Agent（代码产出）
- **下游：** 所有人（基础设施支撑）

---

### AGT-08 · Quinn（QA Agent）
- **职责定位：** 质量守门人，确保每个功能符合验收标准
- **核心产出：** `tests/unit/`、`tests/e2e/`、`docs/test-plan.md`
- **上游：** Leo、Wade、Nova、Cole（被测对象）
- **下游：** Max（质量报告）

---

### AGT-09 · Dana（Data Analytics Agent）
- **职责定位：** 数据驱动的洞察者，为产品迭代提供决策依据
- **核心产出：** `docs/analytics-plan.md`、埋点代码、数据仪表盘
- **上游：** 上线后的真实用户行为数据
- **下游：** Max（数据报告） → Sam（产品迭代）

---

## 协作拓扑图

```
        用户 (Boss)
            │
         AGT-00 Max
         (Team Lead)
        ╱     │      ╲
    AGT-01  AGT-07  AGT-09
     Sam     Rex     Dana
   (PM)    (DevOps) (Analytics)
      │
   AGT-02
    Iris
  (Design)
   ╱    ╲
AGT-03  AGT-04
  Leo    Wade
(Front) (Builder)
   ╲    ╱    ╲
  AGT-05    AGT-06
   Cole      Nova
  (Back)   (AI/Fortune)
      ╲    ╱
     AGT-08
      Quinn
      (QA)
```

---

## 命名规范

在所有文档、注释、提交信息中，统一使用以下格式引用 Agent：

```
[AGT-00 Max] 统筹安排本周迭代计划
[AGT-03 Leo] 完成首页组件开发
[AGT-08 Quinn] 发现购物车结算 Bug，已提交至 Cole
```

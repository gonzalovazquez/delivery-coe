# Delivery CoE — Site Plan
*Last updated: April 9, 2026*

---

## Current State Audit

Six pages have been built as standalone designs in `/stitch/`. None are linked together yet, and three are not reflected in the navigation.

| Folder | Page Title | In Nav? | Notes |
|---|---|---|---|
| `hero_overview_desktop_updated` | Overview | ✅ Yes | Homepage, sparse — needs metric cards + links |
| `team_velocity_desktop` | Team Velocity | ✅ Yes | Most complete page; used as design reference |
| `toolkits_hub_desktop_updated` | Toolkits Hub | ✅ Yes | Shows CI/CD, Microservices, Observability kits |
| `live_insights_desktop_updated` | Live Insights Dashboard | ❌ No | Sprint Burndown, Velocity Trends, Team Happiness |
| `self_assessment_desktop_updated` | Self-Assessment | ❌ No | Maturity tiers (Reactive → Scheduled → CI) |
| `ai_atelier_desktop` | AI Atelier | ❌ No | AI agents + SKILL.md content; needs nav entry |

**Nav items with no page yet:** Delivery Metrics, Strategy, Governance

---

## Proposed Navigation (7 pages)

The sidebar nav grows from 6 to 7 items by promoting AI Atelier and mapping orphaned pages to existing nav slots.

```
Sidebar Nav
├── Overview           → hero_overview_desktop_updated  ✅ exists
├── Strategy           → NEW PAGE                       ❌ needs building
├── Delivery Metrics   → live_insights_desktop_updated  ✅ exists (remap)
├── Team Velocity      → team_velocity_desktop          ✅ exists
├── AI Atelier         → ai_atelier_desktop             ✅ exists (add to nav)
├── Governance         → self_assessment_desktop_updated ✅ exists (expand)
└── Toolkits           → toolkits_hub_desktop_updated   ✅ exists
```

---

## Page-by-Page Breakdown

### 1. Overview
**Status:** Exists — needs content enrichment  
**File:** `hero_overview_desktop_updated/code.html`  
**Purpose:** The entry point. Communicates the CoE's mission at a glance and routes users to the right section.

**What it should contain:**
- Hero headline: "Stop Starting. Start Finishing." with 1–2 sentence CoE mission statement
- 4 org-wide flow metric cards: Avg Cycle Time, Avg WIP per Team, Flow Metrics Coverage %, Throughput trend
- 3-pillar summary cards (Lean Ways of Working, Delivery Orchestration, Tooling & Automation) — each linking to Strategy
- Recent activity feed (team graduations, WIP alerts, new toolkits published)
- Quick-access links to all 7 pages

**Current gaps:** Metric cards are too sparse; no pillar summary; no activity feed; no cross-links.

---

### 2. Strategy ❌ NEW PAGE
**Status:** Nav item exists but no page has been built  
**Purpose:** The "why and how" of the CoE. Makes the case for flow over utilization and introduces the operating model.

**What it should contain:**
- **Hero section:** "Sequence Yet Agile" — the central philosophy with the Stop Starting / Start Finishing principle explained concisely
- **The Problem:** Utilization vs. Flow — the highway analogy, context switching cost (20–40% capacity lost)
- **3 Pillars cards:**
  - Pillar 1: Lean Ways of Working (PDCA, value stream mapping, coaching model)
  - Pillar 2: Delivery Orchestration (release trains, 4 flow metrics, bidirectional SLAs)
  - Pillar 3: Tooling & Automation (Phase 1 deterministic + Phase 2 AI-augmented)
- **Operating Model:** Engagement lifecycle timeline (Assess → Embed → Verify → Graduate, Weeks 1–11)
- **Team Composition:** 5-person CoE + AI agents as the scaling engine
- **Projected Outcomes table:** Cycle Time 18 days → 5–7 days, WIP 5–8 → 1–3, etc.

---

### 3. Delivery Metrics
**Status:** Exists as Live Insights — needs nav connection + content alignment  
**File:** `live_insights_desktop_updated/code.html`  
**Purpose:** Real-time org-wide flow health dashboard.

**What it currently has:** Sprint Burndown, Velocity Trends, Team Happiness, Resource Focus

**What it should also contain:**
- 4 flow metric summary cards at top: WIP (org-wide), Avg Cycle Time, Throughput (last 30 days), Work Item Age alerts
- Work Item Age heatmap — which items are aging past team average (early warning system)
- Cross-team dependency status (how many blocked items at release train boundaries)
- Automated Delivery Intelligence Agent summary (Phase 2 label)

**Current gaps:** Velocity Trends are present but the 4 canonical flow metrics (WIP, Cycle Time, Throughput, Work Item Age) are not front and center. No dependency view.

---

### 4. Team Velocity
**Status:** Most complete page — reference design  
**File:** `team_velocity_desktop/code.html`  
**Purpose:** Squad-level velocity and capacity tracking.

**What it has:** Velocity Trend Analysis, Work Distribution (Features / Tech Debt / Maintenance), Squad Performance Grid with health status

**Minor enhancements to consider:**
- Link squad rows to individual squad drill-down (future state)
- Add "WIP Limit" column to Squad Performance Grid alongside Active Capacity
- Surface Work Item Age per squad as a leading indicator

---

### 5. AI Atelier
**Status:** Exists but orphaned — needs nav entry + content alignment to CoE context  
**File:** `ai_atelier_desktop/code.html`  
**Purpose:** Showcases the four AI agents and the SKILL.md / Phase 1–2 framework.

**What it currently has:** Featured AI Agents section, SKILL.md Repository, How to Implement SKILL.md

**Content to align with CoE context:**
- Lead with the **4 named agent types** and their audiences:
  - Flow Health Agent → Engineering Teams
  - Requirements Agent → Product Teams
  - Delivery Intelligence Agent → Engineering Leadership
  - Coaching Skills Agent → Scrum Masters & Delivery Leads
- Phase 1 / Phase 2 governance framing (deterministic vs. LLM-based, why the split exists)
- "How Agents Relate to the Graduation Model" — Tier 1 (guardrails) → Tier 2 (collaborators) → Tier 3 (invisible infrastructure)
- Agent governance note (InfoSec / model risk track for Phase 2)

---

### 6. Governance
**Status:** Self-Assessment page exists but needs to be expanded into full Governance page  
**File:** `self_assessment_desktop_updated/code.html`  
**Purpose:** The accountability and maturity framework — where teams see where they stand and what they need to achieve.

**What it currently has:** Project Maturity Focus with tiers (Reactive Maintenance, Scheduled Refactoring, Continuous Integration)

**What it should contain:**
- **Graduation Model** — 3 tiers with quantitative gates:
  - Tier 1 Standardized: WIP never > 2x capacity for 4 consecutive sprints (mandatory)
  - Tier 2 Managed: Cycle time variance < 20% over 8 sprints, zero unresolved dependencies, Product SLA > 90%
  - Tier 3 Optimized: Flow efficiency > 40% sustained over a quarter
- **Bidirectional Accountability table:** Engineering Commits / Product Commits side by side
- **Disruption Cost Principle:** How the CoE makes priority change costs visible
- **Self-Assessment tool** (already exists — keep and connect)
- Team status board: which squads are at which tier, graduation timeline

---

### 7. Toolkits
**Status:** Exists — content needs alignment with Phase 1/2 framing  
**File:** `toolkits_hub_desktop_updated/code.html`  
**Purpose:** The CoE's library of paved roads, templates, and automation tools.

**What it currently has:** CI/CD Mastery, Microservices Design Patterns, Full-Stack Observability Kit, Standard Resources

**What it should also contain:**
- **Phase 1 tooling section** (no governance needed, deploy now):
  - JQL-based Jira flow dashboards
  - Webhook-driven WIP breach alerts (Slack/Teams)
  - Dependency locking via Jira advanced issue linking
  - Templated release note generation → Confluence
  - PRD templates with mandatory NFR sections
  - CI/CD runbooks and cloud deployment templates
- **Phase 2 tooling section** (requires InfoSec + model risk approval):
  - AI-powered Jira ticket completeness analysis
  - LLM-based PRD review vs. architecture docs
  - Intelligent dependency mapping
- Phase status indicator (badge: "Available Now" vs. "Governance In Progress")

---

## Build Priority

| Priority | Page | Effort | Rationale |
|---|---|---|---|
| 🔴 High | Strategy | High (new build) | Only page with no existing design; most conceptually important |
| 🟡 Medium | Governance | Medium (expand existing) | Self-Assessment exists; needs graduation model + accountability content |
| 🟡 Medium | AI Atelier | Low (nav + content realign) | Page exists; add to nav, realign content to 4 named agents |
| 🟢 Low | Overview | Low (enrich existing) | Exists; add metric cards and cross-links |
| 🟢 Low | Delivery Metrics | Low (nav + minor additions) | Live Insights exists; connect to nav, add 4 flow metric cards |
| 🟢 Low | Toolkits | Low (content addition) | Exists; add Phase 1/2 framing and specific tool listings |
| ✅ Done | Team Velocity | — | Reference-quality page, no changes needed |

---

## Navigation Consistency Checklist

All 7 pages need the following applied uniformly before the site is "done":

- [ ] Sidebar nav updated to 7 items (add AI Atelier, map Live Insights → Delivery Metrics, Self-Assessment → Governance)
- [ ] Active state (filled icon + `bg-emerald-50` highlight) set correctly per page
- [ ] Cross-page `href` links wired between all pages
- [ ] Top nav "Global Report" button consistent across all pages
- [ ] Page titles follow convention: `{Page Name} | UsMakesTwo Delivery CoE`

---

## Content & Voice Reminders

Per the CoE context document:

- **Use:** WIP, cycle time, throughput, flow efficiency, value stream, release train, paved road, PDCA
- **Avoid:** "agile transformation," "digital transformation," "paradigm shift," "synergy," "best-in-class"
- **Tone:** Engineering-first, practical, confident — not consultant-speak
- **Key message to reinforce everywhere:** AI agents are not a future aspiration; they are how the CoE scales from day one without growing headcount

# UsMakesTwo Delivery Center of Excellence

A high-fidelity internal web application for the **UsMakesTwo Cloud Delivery Center of Excellence (CoE)** — built on the **Sylvan Ethos** design system. The site transforms engineering delivery data into a tactile, editorial experience that communicates flow metrics, team maturity, and strategic intent.

## Pages

| Page | File | Description |
|------|------|-------------|
| Overview | `overview.html` | Org-wide flow snapshot — hero KPIs, pillars quicklinks, CTA |
| Strategy | `strategy.html` | CoE philosophy, Three Pillars, Engagement Lifecycle, Projected Outcomes |
| Governance | `governance.html` | Graduation Model (Tier 1–3), Bidirectional Accountability, Squad Status |
| Delivery Metrics | `delivery-metrics.html` | WIP, Cycle Time, Throughput, Work Item Age, Sprint Burndown |
| Team Velocity | `team-velocity.html` | Velocity trends, Work Distribution, Squad Performance Grid |
| AI Atelier | `ai-atelier.html` | 4 CoE AI Agents, Phase 1/2 governance, Graduation tier integration |
| Toolkits | `toolkits.html` | Delivery Automation Stack — Phase 1 tools, Phase 2 roadmap, resources |

## Design System: Sylvan Ethos

**Creative North Star:** The Digital Atelier — warm, humanistic, crafted rather than generated.

- **Palette:** Sage (`#4A6658`) + Sand (`#F7F5F2`) + Terracotta accent (`#E07A5F`)
- **Typography:** Plus Jakarta Sans — 32px hero, 24px stats, 15px body
- **Glassmorphism:** `backdrop-filter: blur(12px)` with `rgba(255,255,255,0.6)` surfaces
- **Shadows:** Ambient `0 8px 32px rgba(43,45,44,0.08)` — no hard borders
- **Radii:** 16px minimum on all interactive elements

## Running Locally

### With Docker (recommended)

```bash
docker build -t delivery-coe .
docker run -p 8080:80 delivery-coe
```

Open [http://localhost:8080](http://localhost:8080)

### Without Docker

Any static file server works:

```bash
# Python
python3 -m http.server 8080

# Node
npx serve .
```

## Project Structure

```
delivery-coe/
├── overview.html          # Landing page
├── strategy.html          # CoE strategy & philosophy
├── governance.html        # Maturity model & accountability
├── delivery-metrics.html  # Flow metrics dashboard
├── team-velocity.html     # Sprint velocity & squad performance
├── ai-atelier.html        # AI agents & governance
├── toolkits.html          # Automation stack & resources
├── SITE_PLAN.md           # Full site architecture & content plan
├── Dockerfile             # Nginx-based container
└── README.md
```

## CoE Framework

### Three Pillars
1. **Stop Starting. Start Finishing.** — WIP limits as the primary lever for flow improvement
2. **Sequence Yet Agile** — Predictable delivery windows without sacrificing responsiveness
3. **Bidirectional SLAs** — Mutual accountability between Engineering and Product

### Graduation Tiers
| Tier | Name | Key Gate |
|------|------|----------|
| 1 | Standardized | WIP ≤ 2× capacity for 4 consecutive sprints |
| 2 | Managed | Cycle time variance < 20% over 8 sprints; zero open cross-team deps at release train |
| 3 | Optimized | Flow efficiency > 40% sustained over one quarter |

### AI Agents
| Agent | Audience | Phase |
|-------|----------|-------|
| Flow Health Agent | Engineering Teams | Phase 1 |
| Coaching Skills Agent | Scrum Masters & Leads | Phase 1 |
| Requirements Agent | Product Teams | Phase 2 |
| Delivery Intelligence Agent | Engineering Leadership | Phase 2 |

---

Built with [Tailwind CSS](https://tailwindcss.com) · [Material Symbols](https://fonts.google.com/icons) · [Plus Jakarta Sans](https://fonts.google.com/specimen/Plus+Jakarta+Sans)

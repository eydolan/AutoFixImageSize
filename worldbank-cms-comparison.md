# CMS Platform Comparison: World Bank Project
**Prepared for internal review — Webflow vs MODX vs Craft CMS**

---

## Executive Summary

This document compares three CMS platforms relevant to the World Bank project: **Webflow** (client suggestion), **MODX** (agency preference), and **Craft CMS** (recommended third option). Each is assessed on strengths, weaknesses, and fit for a high-profile, content-heavy, internationally-facing institutional site.

---

## Platform Overviews

### 1. Webflow

A SaaS visual web design and CMS tool that allows designers to build production-ready sites without writing code. Hosting is bundled. Code is generated automatically from a visual editor.

**Type:** SaaS / Hosted Visual Builder + CMS  
**Best known for:** Design-led marketing sites, landing pages, portfolio sites, agency output

---

### 2. MODX

An open-source PHP CMS/CMF (Content Management Framework) that gives developers full control over markup, templating, and data structure. Self-hosted with no enforced conventions.

**Type:** Open-source, self-hosted CMS/CMF  
**Best known for:** Developer-controlled, bespoke builds, complex data structures, long-term institutional sites

---

### 3. Craft CMS *(Recommended Third Option)*

A commercial-but-affordable PHP CMS built on Yii2. Developer-first, highly flexible, with an excellent editorial experience. Widely trusted by agencies and institutions for complex, long-lived sites.

**Type:** Commercial, self-hosted CMS  
**Best known for:** Institutional and editorial sites, multilingual content, robust APIs, excellent UX for editors

---

## Comparison Table

| Criteria | Webflow | MODX | Craft CMS |
|---|---|---|---|
| **Hosting** | SaaS (bundled, no choice) | Self-hosted (full control) | Self-hosted (full control) |
| **Ownership of code/data** | Locked to Webflow platform | Full ownership | Full ownership |
| **Developer freedom** | Low — constrained by visual tool | Very high | Very high |
| **Editor/CMS experience** | Good for simple content | Moderate (can be complex) | Excellent |
| **Multilingual support** | Limited (add-on, not native) | Possible via plugins | Native, robust |
| **Scalability** | Limited by Webflow plan tiers | Scales with server | Scales with server |
| **API / Headless** | REST API (paid plan only) | Available, manual setup | GraphQL + REST, first-class |
| **Security & compliance** | Managed by Webflow (limited control) | Full control | Full control |
| **Long-term cost** | Ongoing SaaS subscription (escalates) | Server + dev costs | License + server + dev costs |
| **Custom functionality** | Very limited | Unlimited | Extensive via plugins + custom |
| **Open source** | No | Yes | No (source-available) |
| **Community / ecosystem** | Growing but shallow | Established, niche | Strong, active |
| **Accessibility tooling** | Basic | Fully custom | Fully custom |
| **Vendor lock-in risk** | High | None | Low |

---

## Detailed Breakdown

---

### WEBFLOW

#### Positives
- **Fast time-to-publish** — Designers can produce visually polished results quickly without a developer.
- **No-code for editors** — Non-technical staff can manage layout and content with minimal training.
- **Hosting included** — No server management overhead for the client's IT team.
- **Built-in responsive design tools** — Breakpoints handled visually.
- **Good for marketing/campaign sites** — Excellent for one-off landing pages or microsites with a defined shelf life.
- **CMS Collections** — Straightforward for blogs, news feeds, team listings.

#### Negatives / Where it fails
- **Platform lock-in** — The site lives on Webflow's infrastructure. Migrating away is painful and expensive. This is a significant risk for a long-term institutional client like World Bank.
- **Limited multilingual support** — Webflow has no built-in localisation. Third-party add-ons (Weglot, Localize) add cost and complexity and do not match native solutions.
- **Weak for complex data models** — Once content structures go beyond blogs and team pages, Webflow becomes awkward. Deep taxonomies, relational content, custom data types are all constrained.
- **No server-side logic** — Cannot run custom backend processes, complex form workflows, or integrations without third-party services.
- **Compliance and data residency** — For an institution like World Bank with data governance requirements, handing hosting to a third-party SaaS with limited control is a governance risk.
- **Scaling costs** — Enterprise-level plans (needed for large traffic or CMS item counts) are expensive and increase over time.
- **Limited extensibility** — Plugins and custom code are restricted. Anything non-standard requires workarounds.
- **Not built for development teams** — Version control integration, CI/CD pipelines, staging environments are limited compared to self-hosted solutions.

**Best suited for:** Small business marketing sites, designer-run projects, campaign microsites, short-to-medium lifespan projects.  
**Poor fit for:** Institutional, government, NGO, or enterprise sites requiring long-term ownership, compliance, multilingual content, or complex data.

---

### MODX

#### Positives
- **Complete developer control** — No enforced templates, no conventions. The output is exactly what you write.
- **Excellent for bespoke builds** — Complex data relationships, custom resource types, and unique information architectures are all achievable.
- **Open source, no vendor dependency** — The client owns everything. The site can be moved, modified, or handed to any competent developer.
- **Mature platform** — MODX has been in production since 2005. It is stable and battle-tested.
- **Granular user permissions** — MODX has one of the most detailed permission systems available, suitable for large organisations with multiple content roles.
- **Performance** — Lightweight core, no bloat. Can be heavily optimised.
- **No recurring licence costs** — Free to use. Cost is infrastructure and development.
- **FURL and URL control** — Full URL structure control, important for large sites and SEO.
- **Good for long-term institutional ownership** — No platform risk. The site remains yours indefinitely.

#### Negatives / Where it fails
- **Steep learning curve for editors** — The Manager (back-end interface) can be confusing for non-technical content editors without significant customisation and training.
- **Smaller community than alternatives** — The ecosystem is smaller. Finding MODX developers is harder than finding WordPress or Craft developers.
- **Plugin/extras ecosystem is aging** — Some Extras (plugins) are outdated or unmaintained. Modern tooling often requires custom development.
- **No built-in visual page builder** — Content editors cannot rearrange layouts without developer involvement, unless a page builder is custom-built.
- **Documentation gaps** — MODX's documentation has historically been inconsistent. Some advanced features require forum research or source-reading.
- **Headless/API capabilities require custom work** — Not a first-class headless CMS out of the box.
- **Initial setup time** — Bespoke builds take longer to scaffold than convention-based systems.

**Best suited for:** Bespoke agency builds, complex data-driven sites, institutional sites where developer control and long-term ownership matter, clients with technical in-house teams or long-term agency relationships.  
**Poor fit for:** Clients who need rapid no-code content management, design-heavy marketing sites where editors change layouts frequently.

---

### CRAFT CMS *(Recommended Third Option)*

#### Positives
- **Best-in-class editorial experience** — The control panel is widely regarded as the most intuitive CMS back-end for content editors. Non-technical staff can manage complex content easily.
- **Flexible content modelling** — Matrix fields, relational fields, custom field types, and nested content blocks give editorial teams power without developer involvement each time.
- **Native multilingual / localisation** — Craft's multi-site and translation features are first-class. Critical for an international organisation like World Bank.
- **Developer-first but editor-friendly** — Twig templating gives developers full control while keeping editors shielded from complexity.
- **GraphQL and REST API built-in** — First-class headless CMS support. Can power front-ends, apps, or third-party data consumers.
- **Self-hosted, data ownership** — Like MODX, the client owns the code, data, and hosting environment.
- **Excellent plugin ecosystem** — Large, active community with well-maintained commercial and free plugins.
- **Strong version control and deployment story** — Works natively with Git, Composer, and modern DevOps workflows.
- **Accessible to a wider developer pool** — More Craft developers available globally than MODX developers.
- **Proven at institutional and NGO scale** — Used by universities, publishers, government bodies, and international organisations.
- **Robust image transforms** — Built-in image handling and transforms without third-party plugins.

#### Negatives / Where it fails
- **Not free** — The Pro licence is required for multi-user sites (approx. $299 one-time per project, or $59/year after the first year). This is minor at institutional scale but worth noting.
- **Not open source** — Source is available, but the licence is proprietary. Slightly more vendor dependency than MODX (though far less than Webflow).
- **PHP/Yii2 stack** — Developers need to be comfortable with this stack. Not a constraint for most agencies but worth confirming.
- **Not a visual builder** — Like MODX, editors cannot drag-and-drop layouts without developer-built components.
- **Larger initial setup than Webflow** — Requires server setup, Composer, proper environment configuration.

**Best suited for:** Editorial sites, news/report publishing platforms, multilingual institutional sites, NGO and government organisations, sites that need to last 5–10+ years with changing content teams.  
**Poor fit for:** Quick-turnaround no-code marketing sites where a designer needs to control layout without developer support.

---

## Fit Assessment for World Bank

World Bank is an international institution. Their site characteristics almost certainly include:

- **Multiple languages** — Global remit requires strong localisation
- **Complex content types** — Reports, data, publications, projects, news, people, countries
- **Governance and compliance** — Data residency, accessibility (WCAG), security requirements
- **Multiple content editors across teams** — Needs a clear, manageable editorial interface
- **Long site lifespan** — Institutional sites are 5–10+ year investments; lock-in is a major risk
- **API or data integrations** — World Bank publishes open data; likely needs API connectivity
- **Accessibility** — WCAG 2.1/2.2 AA compliance is standard for international organisations
- **High traffic resilience** — Public-facing at scale

| Criterion | Webflow | MODX | Craft CMS |
|---|---|---|---|
| Multilingual | ⚠️ Weak | ✅ Possible | ✅ Excellent |
| Complex content modelling | ⚠️ Limited | ✅ Strong | ✅ Excellent |
| Editorial usability | ✅ Good | ⚠️ Moderate | ✅ Excellent |
| Compliance / data ownership | ❌ Risk | ✅ Full control | ✅ Full control |
| Long-term platform risk | ❌ High (SaaS lock-in) | ✅ None | ✅ Very low |
| API / headless capability | ⚠️ Limited | ⚠️ Manual | ✅ First-class |
| Developer ecosystem | ✅ Large | ⚠️ Niche | ✅ Large |
| WCAG accessibility control | ⚠️ Limited | ✅ Full | ✅ Full |
| Cost at scale (5+ years) | ❌ Escalating SaaS | ✅ Low | ✅ Low |

**Legend:** ✅ Strong fit &nbsp;|&nbsp; ⚠️ Partial / with caveats &nbsp;|&nbsp; ❌ Significant concern

---

## Recommendation Summary

| Platform | Verdict |
|---|---|
| **Webflow** | Not recommended for this project. Suitable for short-lifespan marketing sites, not institutional builds requiring data ownership, compliance, multilingual content, and long-term maintainability. |
| **MODX** | Viable — particularly if your agency has strong MODX expertise and a long-term relationship with the client. Excellent developer control, no lock-in. The main trade-off is the editorial experience and smaller developer pool, which matters for handover or staff changes. |
| **Craft CMS** | Strongest overall fit for World Bank as a project type. Combines the developer control and self-hosted ownership of MODX with a significantly better editorial experience and stronger multilingual and API capabilities. Lower risk for a long-term institutional engagement. |

**If MODX is the agency's core competency and the team is committed to delivering a great editorial experience through customisation, MODX remains a strong, defensible choice.** Craft CMS is the recommendation if the brief prioritises editorial independence, multilingual content, and minimal onboarding friction for a large organisation's content team.

---

*Document prepared for internal agency use. May be adapted for client presentation.*

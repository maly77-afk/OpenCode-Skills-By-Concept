<div dir="rtl" align="right">

# ECC Curated — مهارات مختارة لـ OpenCode

مجموعة مفلترة من مهارات مشروع [ECC](https://github.com/affaan-m/ECC) بعدد **٣٧ مهارة** و**٦ وكلاء فرعيين**، مختارة لتعمل بجانب إضافة `Superpowers` **دون أي تعارض**: لا خطافات (hooks)، لا حقن تعليمات، لا تعديل على `opencode.jsonc`، ولا أي شيء يحتاج اشتراكًا مدفوعًا.

الغرض: طبقة معرفة عملية (برمجة، بيانات، أمان، واجهات، محتوى، تسويق، شبكات) تُحمَّل عند الحاجة فقط.

## المحتويات

| المجموعة | العدد | المهارات |
|---|---|---|
| برمجة | ١٠ | `api-design` · `typescript-patterns` · `react-patterns` · `frontend-patterns` · `backend-patterns` · `python-patterns` · `fastapi-patterns` · `error-handling` · `codebase-onboarding` · `mcp-server-patterns` |
| بيانات وحاويات | ٣ | `postgres-patterns` · `database-migrations` · `docker-patterns` |
| أمان وجودة | ٣ | `security-review` · `e2e-testing` · `accessibility` |
| واجهات | ٢ | `frontend-design-direction` · `make-interfaces-feel-better` |
| محتوى | ٧ | `article-writing` · `content-engine` · `brand-voice` · `seo` · `frontend-slides` · `ui-demo` · `manim-video` |
| تسويق | ٥ | `market-research` · `competitive-platform-analysis` · `marketing-campaign` · `brand-discovery` · `growth-log` |
| شبكات | ٧ | `network-config-validation` · `network-interface-health` · `homelab-network-setup` · `homelab-vlan-segmentation` · `homelab-wireguard-vpn` · `homelab-pihole-dns` · `netmiko-ssh-automation` |

### الوكلاء الفرعيون

`code-reviewer` · `security-reviewer` · `architect` · `build-error-resolver` · `database-reviewer` · `e2e-runner`

## التثبيت

```powershell
git clone https://github.com/maly77-afk/OpenCode-Skills-By-Concept.git
cd OpenCode-Skills-By-Concept
powershell -ExecutionPolicy Bypass -File .\install.ps1 -DryRun   # معاينة فقط
powershell -ExecutionPolicy Bypass -File .\install.ps1           # تثبيت فعلي
```

ينسخ الأمر المهارات إلى `%USERPROFILE%\.config\opencode\skills\` والوكلاء إلى `%USERPROFILE%\.config\opencode\agents\`، ويُعيد تسمية أي ملف موجود مسبقًا إلى `<name>.bak-<timestamp>` قبل الاستبدال.

`OpenCode` يكتشف هذين المسارين تلقائيًا، فلا حاجة لأي تعديل على `opencode.jsonc`.

### التحقق

1. افتح جلسة جديدة في `OpenCode`.
2. اطلب: `use skill tool to list skills` — يجب أن تظهر المهارات الـ ٣٧ بجانب مهارات `Superpowers`.
3. الوكلاء الفرعيون يظهرون ضمن قائمة الوكلاء باسم `code-reviewer` وأخواته.

### إلغاء التثبيت

```powershell
Remove-Item "$env:USERPROFILE\.config\opencode\skills\<skill-name>" -Recurse
Remove-Item "$env:USERPROFILE\.config\opencode\agents\<agent-name>.md"
```

## ما استُبعد ولماذا

- **طبقة التشغيل الكاملة لـ ECC** (الخطافات، الأدوات، حقن التعليمات، `default_agent`، الـ ٧٢ وكيلًا): تُعدّل سلوك الأدوات وتتجاوز الأذونات وتزاحم وضع `Plan`.
- **كل مهارة تعارض منهجية `Superpowers`** (`tdd-workflow`, `verification-loop`, `git-workflow`, `plan-*`, `orch-*`, `continuous-learning*`…).
- **كل مهارة تحتاج مفتاحًا مدفوعًا** (`exa-search`, `x-api`, `fal-ai-media`, `videodb`, `social-publisher`, `security-scan`, `nutrient-document-processing`…).
- **`ECC Pro`** منتج مستضاف منفصل، ليس داخل المستودع أصلًا.

التفاصيل الكاملة في [NOTICE.md](NOTICE.md).

## الترخيص

المحتوى مأخوذ من `ECC` تحت رخصة `MIT` — `Copyright (c) 2026 Affaan Mustafa`. النص الكامل في [LICENSE](LICENSE)، وقائمة ما أُخذ وما عُدِّل وما حُذف في [NOTICE.md](NOTICE.md).

هذا المستودع نسخة غير رسمية، وغير مرتبط رسميًا بمشرفي `ECC`.

## إخلاء مسؤولية

يُقدَّم المحتوى «كما هو» دون أي ضمان، وفق نص رخصة `MIT`.

</div>

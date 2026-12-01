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

## اهتمامات التطوير (خارطة الطريق)

هذا المستودع ليس مجموعة جامدة. الهدف أن يصبح أساسًا لمهارات `OpenCode` تخدم **البرمجة** و**النمذجة المعمارية والهندسية** معًا، بمنهجية واحدة: نصوص دقيقة، قابلة للاختبار، تعمل بأدوات مجانية، ولا تتعارض مع `Superpowers`.

### البرمجة

تعميق المهارات الحالية (`typescript-patterns`، `python-patterns`، `api-design`، `database-migrations`، `security-review`، `e2e-testing`) وتحويلها إلى إجراءات عملية ذات مدخلات ومخرجات واضحة: تصميم عقود `OpenAPI`، ترحيلات قابلة للرجوع، مراجعة أمان قبل الدمج، واختبارات `Playwright` مستقرة. إضافة مهارات `MCP`وقواعد تحقق آلية بدل إرشادات عامة.

### `BIM` و `IFC`

الهدف مهارات تفهم نماذج المبanies فعليًا لا مجرد وصف نصي:

- قراءة وتحليل `IFC` عبر `IfcOpenShell`: التحقق من أصناف العناصر، مجموعات الخصائص `PropertySets`، الوحدات، التسلسل المكاني، معرّفات `GUID`، وعلاقات `IfcRel*`، وإنتاج تقارير فحص قابلة للمراجعة.
- العمل في `Revit` عبر `pyRevit` / `Dynamo` / `Revit API` (`.NET`): تدقيق العناصر والبارامترات المشتركة، إعدادات المشروع والوحدات والإحداثيات، جداول الكميات، فحص التعارضات `Clash Detection`، وصيانة الـ `Families`.
- ربط `Revit` ↔ `IFC` بفحص فقدان البيانات أثناء التصدير/الاستيراد، لا مجرد إخراج ملف.

### النمذجة ثلاثية الأبعاد

- `Rhino`: أتمتة الهندسة عبر `RhinoCommon` و`RhinoScriptSyntax` و`Grasshopper` (تعريفات بارامترية، تدقيق الطبقات، استخراج بيانات، تصدير مضبوط)، مع جسر تبادل إلى `Revit`/`IFC` عند الحاجة.
- `Blender`: سكربتات `bpy` لفحص الـ `meshes`، الـ `rigs`، أوضاع الجسم `poses`، تماس القدم مع الأرض، اتجاه المواجهة، ومطابقة الحركة للنموذج، مع تصدير `glTF` / `FBX`.
- `3ds Max`: `MaxScript` / `Python` لتدقيق المشاهد، دقة الأبعاد، الخامات، وإعداد دفعات التصدير.
- `SolidWorks` (افترضتُ أن المقصود بـ `SOLED`): واجهة `API` للأجزاء والتجميعات والرسومات الهندسية، وفحص القيود والأبعاد والعلاقات.

### قواعد القبول لأي إضافة جديدة

1. لا مفتاح `API` مدفوع ولا خدمة اشتراك.
2. لا `hooks` ولا حقن تعليمات ولا تعديل على `opencode.jsonc`.
3. رخصة `MIT` مع إسناد واضح في `NOTICE.md` عند أخذ أي محتوى خارجي.
4. كل مهارة تُرفق بأمثلة أو سكربتات قابلة للتشغيل والتحقق، وتُجرَّب في جلسة `OpenCode` جديدة.

> **تنبيه صادق:** الإصدار الحالي يحتوي على ٣٧ مهارة للبرمجة والمحتوى والشبكات، **ولا يحتوي بعد على أي مهارة `Revit` أو `IFC`**. ما سبق هو ما نخطط لبنائه هنا.

## الترخيص

المحتوى مأخوذ من `ECC` تحت رخصة `MIT` — `Copyright (c) 2026 Affaan Mustafa`. النص الكامل في [LICENSE](LICENSE)، وقائمة ما أُخذ وما عُدِّل وما حُذف في [NOTICE.md](NOTICE.md).

هذا المستودع نسخة غير رسمية، وغير مرتبط رسميًا بمشرفي `ECC`.

## إخلاء مسؤولية

يُقدَّم المحتوى «كما هو» دون أي ضمان، وفق نص رخصة `MIT`.

</div>

<div dir="rtl" align="right">

# ECC Curated — مهارات مختارة لـ OpenCode

> **معايير قابلة للتحقق.** لا نضيف مهارة ولا ندّعي قدرة إلا بدليل قابل للتشغيل أو مصدر موثّق.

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

## اهتمامات التطوير (خارطة طريق مدققة)

هذا المستودع ليس مجموعة جامدة. الهدف أساس مهارات `OpenCode` يخدم **البرمجة** و**`BIM` / `IFC`** و**النمذجة ثلاثية الأبعاد** معًا: نصوص قابلة للاختبار، تعمل بأدوات مجانية قدر الإمكان، ولا تتعارض مع `Superpowers`.

> **منهجية التدقيق (Due Diligence):** قبل إضافة أي برنامج كهدف، نقيّمه بأربعة معايير: (١) قوة واجهة الأتمتة/الـ `API`، (٢) دعم `IFC`/`openBIM` والتشغيل البيني، (٣) اعتماده في سوق `AEC`، (٤) إمكانية التحقق منه بأمثلة قابلة للتشغيل. المصادر الموثَّقة في هذا التحديث: `buildingSMART IFC` (`ISO 16739-1:2024`)، صفحة `Rhino.Inside.Revit` الرسمية، `BonsaiBIM/IfcOpenShell`, و`Speckle`. أداة البحث الحي في هذه الجلسة أعادت خطأ `402`، لذلك هذه مصفوفة تدقيق أولية قابلة للمراجعة والتحديث لا ترتيب تسويقي نهائي.

### مصفوفة البرمجيات (الأقوى حسب الدور)

| الدور | البرامج الأقوى/المرجعية | لماذا تُختار | واجهة الأتمتة | أولوية المهارة |
|---|---|---|---|---|
| تأليف `BIM` معماري/إنشائي/MEP | `Autodesk Revit` · `Graphisoft Archicad` · `Bentley OpenBuildings` · `Tekla Structures` (إنشائي) | `Revit` واسع الاعتماد ووثيق مع التوثيق؛ `Archicad` قوي في سير عمل `openBIM`; `Tekla` مرجع للتفاصيل الإنشائية والتصنيع | `Revit API/.NET`، `pyRevit`، `Dynamo`؛ `Archicad API`; `Tekla Open API` | عالية |
| نمذجة بارامترية وجسر تصميم↔BIM | `Rhino` + `Grasshopper` + `Rhino.Inside.Revit` | يربط الهندسة الحرة بالنمذجة البارامترية ثم بعناصر `Revit` الأصلية بدل إعادة النمذجة | `RhinoCommon`، `RhinoScriptSyntax`، `Grasshopper`، مكوّنات `Rhino.Inside.Revit` | عالية |
| `IFC` مفتوح/تدقيق | `BonsaiBIM` + `IfcOpenShell` · `buildingSMART IDS/BCF/bSDD` | `Bonsai` تأليف `IFC` أصلي ومفتوح المصدر؛ `IfcOpenShell` للتحليل البرمجي؛ `IDS/BCF/bSDD` لضبط التبادل | `Python/IfcOpenShell`، `Blender/bpy` عبر `Bonsai` | عالية جدًا |
| تنسيق/تعارضات/تجميع نماذج | `Autodesk Navisworks` · `Solibri` · `BIMcollab` | فحص تعارضات، قواعد جودة، وتتبع قضايا `BCF` | `Navisworks API`، قواعد `Solibri`، `BCF` | متوسطة-عالية |
| تبادل بيانات وإصدار نماذج | `Speckle` | يربط `Revit/Rhino/Grasshopper/IFC/Archicad/Navisworks/SketchUp/...` ويتيح لوحات ومقارنات وإصدارات | موصلات رسمية + `API/SDK` | متوسطة-عالية |
| تصور/رسوم متحركة/أصول 3D | `Blender` · `Autodesk 3ds Max` | `Blender` مجاني وقابل للأتمتة؛ `3ds Max` قوي في خطوط الإنتاج البصري | `bpy`؛ `MaxScript/Python` | متوسطة |
| تصميم ميكانيكي/تصنيع | `SolidWorks` · `Autodesk Inventor` · `Fusion` | للقطع والتجميعات والرسومات؛ مختلف عن `BIM` لكنه مهم للتصنيع والتنسيق | `SolidWorks API`، `Inventor/Fusion API` | حسب الحاجة |

### مسارات المهارات المقترحة

**أولًا: `BIM/IFC` (الأولوية الأعلى)**  
- `ifc-qc-ifcopenshell`: فحص `IFC` (الأصناف، `PropertySets`، الوحدات، التسلسل المكاني، `GUID`، علاقات `IfcRel*`)، وإخراج تقرير `JSON/Markdown`.
- `revit-automation-pyrevit`: تدقيق بارامترات، إحداثيات، وحدات، جداول كميات، وتصدير `IFC` مضبوط.
- `rhino-inside-revit-bridge`: نقل هندسة `Grasshopper` إلى عناصر `Revit` مع قواعد تسمية/بارامترات.

**ثانيًا: النمذجة والتصور**  
- `blender-bpy-qc`: فحص `mesh/rig/pose/ground contact` وتصدير `glTF/FBX`.
- `3dsmax-scene-audit`: تدقيق المشهد والمواد والدفعات عبر `MaxScript/Python`.
- `solidworks-cad-audit`: فحص القيود والأبعاد والتجميعات عبر `API` (عند توفر ترخيص/بيئة).

**ثالثًا: البرمجة والبنية التحتية**  
تعميق `typescript-patterns`، `python-patterns`، `api-design`، `database-migrations`، `security-review`، `e2e-testing`، وإضافة مهارات `MCP`، عقود `OpenAPI`، وترحيلات قابلة للرجوع.

### قواعد القبول لأي إضافة

1. لا مفتاح `API` مدفوع ولا خدمة اشتراك.
2. لا `hooks` ولا حقن تعليمات ولا تعديل على `opencode.jsonc`.
3. رخصة `MIT` مع إسناد واضح في `NOTICE.md` عند أخذ أي محتوى خارجي.
4. كل مهارة تُرفق بمثال أو سكربت قابل للتشغيل والتحقق، وتُجرَّب في جلسة `OpenCode` جديدة.
5. كل ادعاء عن أداة/إصدار يُوثَّق بمصدر رسمي أو يُوسَم «افتراض/يحتاج تحقق».

> **تنبيه صادق:** الإصدار الحالي يحتوي ٣٧ مهارة برمجة/محتوى/شبكات و٦ وكلاء، **ولا يحتوي بعد أي مهارة `Revit` أو `IFC` أو `Rhino` أو `Blender` إنتاجية**. هذه خارطة طريق مدققة، ليست قدرات مثبتة.

## الترخيص

المحتوى مأخوذ من `ECC` تحت رخصة `MIT` — `Copyright (c) 2026 Affaan Mustafa`. النص الكامل في [LICENSE](LICENSE)، وقائمة ما أُخذ وما عُدِّل وما حُذف في [NOTICE.md](NOTICE.md).

هذا المستودع نسخة غير رسمية، وغير مرتبط رسميًا بمشرفي `ECC`.

## إخلاء مسؤولية

يُقدَّم المحتوى «كما هو» دون أي ضمان، وفق نص رخصة `MIT`.

</div>
